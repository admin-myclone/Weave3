import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:common/file_utils.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:path/path.dart' as $path;
import 'package:position_manager/src/position_group.dart';
import 'package:position_manager/src/position_grouper.dart';
import 'package:pulse/pulse.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart' as tether;

/// PositionManager is responsible for tracking and storing location data.
class PositionManager {
  static final log = Logger('PositionManager');

  /// Manages position updates and tracking
  static PositionManager? _instance;

  /// Stream for pulse hold events
  final Stream<PulseEvent> _pulseStream;

  /// Position grouper for clustering positions
  final PositionGrouper _positionGrouper = PositionGrouper();

  /// Directory for positions data
  final Directory _positionsDir;

  /// List of position groups sorted by start time
  final List<PositionsExt> _groups = [];

  /// Helper method to get a file path in the positions directory
  String _getFilePath(String filename) =>
      $path.join(_positionsDir.path, filename);

  /// Get the singleton instance of the PositionManager
  static PositionManager get instance {
    assert(_instance != null, 'PosMan not initialized');
    return _instance!;
  }

  /// Initialize the singleton instance of the PositionManager
  static Future<void> init(String path, Stream<PulseEvent> pulseStream) async {
    assert(_instance == null, 'PosMan: Already initialized');
    _instance = PositionManager._(path, pulseStream);
    try {
      await _instance!._initialize();
      log.info('Init success');
    } catch (e) {
      log.warn('Init error: $e');
    }
  }

  /// Initialize the position tracking and listeners
  Future<void> _initialize() async {
    // Setup grouper and its stream listener
    await _setupGrouper();

    // Setup pulse listener separately
    await _setupPulseListener();
  }

  /// Disposes the singleton instance.
  static void disposeInstance() {
    if (_instance != null) {
      _instance!._dispose();
      _instance = null;
      log.trace('Singleton instance disposed');
    }
  }

  /// Get the current position group (may be incomplete)
  tether.Positions get positions =>
      tether.Positions(positions: _positionGrouper.currentGroup.positions);

  /// Get position groups within a specific time range
  /// Returns groups whose start time is within the given time range (exclusive)
  List<tether.Positions> getGroupsInTimeRange(DateTime start, DateTime end) {
    return _groups
        .where((group) =>
            group.startTime != null &&
            group.startTime!.isAfter(start) &&
            group.startTime!.isBefore(end))
        .map((group) => tether.Positions(positions: group.positions))
        .toList();
  }

  /// Subscription to pulse events
  StreamSubscription<PulseEvent>? _pulseSubscription;

  /// Stream subscription for group stream
  StreamSubscription<PositionsExt>? _groupStreamSubscription;

  /// Private constructor to initialize directories
  PositionManager._(String path, this._pulseStream)
      : _positionsDir = Directory($path.join(path, 'positions')) {
    // Create directories synchronously
    if (!_positionsDir.existsSync()) _positionsDir.createSync(recursive: true);
    log.info('Initialized at ${_positionsDir.path}');
  }

  /// Setup a listener for pulse events to check if we need to force a position update
  /// This ensures we get updates even when the distance filter isn't met
  Future<void> _setupPulseListener() async {
    _pulseSubscription = _pulseStream.listen((event) {
      // Skip if no position
      if (event.position == null) return;
      _positionGrouper.currentGroup.add(event.position!);
    });
  }

  // Flag to prevent concurrent save operations
  bool _isSaving = false;

  /// Save the current group to disk
  Future<void> _saveCurrentGroup() async {
    // Skip if a save operation is already in progress
    if (_isSaving) {
      log.debug('Save already in progress, skipping');
      return;
    }

    try {
      _isSaving = true;
      final currentGroup = _positionGrouper.currentGroup;
      assert(currentGroup.startTime != null, 'Current group has no start time');
      await _saveGroupToFile(currentGroup);
    } finally {
      _isSaving = false;
    }
  }

  /// Setup the position grouper and its stream listener
  Future<void> _setupGrouper() async {
    // Load existing groups from storage
    await _loadExistingGroups();

    // Listen for completed groups from the grouper
    _groupStreamSubscription = _positionGrouper.groupStream.listen((group) {
      // Assert that the group has a start time
      assert(group.startTime != null, 'Group from stream has no start time');

      // Save the completed group to a file
      unawaited(_saveGroupToFile(group).then((_) => _addGroup(group)));
    });
  }

  /// Save a position group to a file
  Future<void> _saveGroupToFile(PositionsExt group) async {
    // Assert that the group has a start time
    assert(group.startTime != null, 'PosMan: Group has no start time');
    // Ensure we have a valid timestamp for the filename
    final timestamp = group.startTime!.millisecondsSinceEpoch;
    assert(timestamp > 0, 'Invalid timestamp for filename');
    final filename = '$timestamp.json';
    try {
      final filePath = _getFilePath(filename);
      final groupJson = group.toJson();
      await FileUtils.writeFileAtomic(filePath, utf8.encode(groupJson));
      log.info('Saved $group');
    } catch (e) {
      log.error('Error saving group to file: $e');
    }
  }

  /// Add a group to the list (groups come in chronological order)
  void _addGroup(PositionsExt group) {
    // Assert group has a start time
    assert(group.startTime != null, 'PosMan: Group has no start time');

    // Assert that the group is newer than the last group (if any)
    if (_groups.isNotEmpty) {
      final lastGroup = _groups.last;
      assert(
          lastGroup.startTime != null, 'PosMan: Last group has no start time');
      assert(!group.startTime!.isBefore(lastGroup.startTime!),
          'PosMan: New group is older than last group');
    }

    // Simply append the group
    _groups.add(group);
    log.debug('Added to list (${_groups.length} total)');
  }

  /// Load existing groups from storage and clean up old files
  Future<void> _loadExistingGroups() async {
    final filesToDelete = <File>[];
    try {
      final dir = Directory(_positionsDir.path);
      if (!await dir.exists()) return;

      // Get all files in the directory
      final fileEntities =
          await dir.list().where((entity) => entity is File).toList();

      // Calculate cutoff date for old files
      final cutoffDate = DateTime.now().subtract(const Duration(days: 2));

      // Process files and extract timestamps
      final processedFiles = await Future.wait(fileEntities.map((entity) async {
        final file = entity as File;
        final filename = $path.basename(file.path);

        // Extract timestamp from filename (<timestamp>.json)
        final timestampStr = filename.split('.').first;
        final timestamp = int.tryParse(timestampStr);
        if (timestamp == null) {
          log.warn('Skipping file with invalid timestamp: $filename');
          filesToDelete.add(file);
          return null;
        }

        final fileDate = DateTime.fromMillisecondsSinceEpoch(timestamp);
        return MapEntry(file, fileDate);
      }));

      // Filter out null entries and separate files into keep and delete lists
      final files = <File>[];
      for (final entry
          in processedFiles.whereType<MapEntry<File, DateTime>>()) {
        if (entry.value.isBefore(cutoffDate)) {
          filesToDelete.add(entry.key);
        } else {
          files.add(entry.key);
        }
      }

      // Delete old files in parallel
      if (filesToDelete.isNotEmpty) {
        final deleteFutures = filesToDelete.map((file) => file.delete());
        await Future.wait(deleteFutures);
        log.info('PosMan: Deleted ${filesToDelete.length} old files');
      }

      // Sort remaining files by filename (timestamps are part of filenames)
      files.sort(
          (a, b) => $path.basename(a.path).compareTo($path.basename(b.path)));

      // Load all files in parallel and collect groups
      final groupFutures = files.map((file) => _loadGroupFromFile(file));
      final loadedGroups = await Future.wait(groupFutures);

      // Add all groups except the last one to the list
      final validGroups = loadedGroups.whereType<PositionsExt>().toList();
      if (validGroups.isNotEmpty) {
        // Add all except the last one
        _groups.addAll(validGroups.sublist(0, validGroups.length - 1));
        // The last group will be used to initialize the grouper
        _positionGrouper.addAll(validGroups.last);
        log.info('Initialized grouper: ${validGroups.last}');
      } else {
        // No groups found
        log.info('No valid groups found');
      }
      log.info('Loaded ${validGroups.length} groups from disk');
    } catch (e) {
      log.fatal('Error loading existing groups: $e');
    }
  }

  /// Load a group from a file and return it
  Future<PositionsExt?> _loadGroupFromFile(File file) async {
    try {
      final content = await file.readAsString();
      if (content.isEmpty) {
        log.warn('Empty file ${$path.basename(file.path)}');
        await file.delete();
        return null;
      }

      final group = PositionsExt.fromJson(content);
      assert(group.startTime != null, 'Group has no start time');
      log.debug('Loaded group: $group');

      return group;
    } catch (e) {
      log.error('Error reading ${$path.basename(file.path)}: $e');
      await file.delete();
      return null;
    }
  }

  Future<void> _dispose() async {
    // Save current group before disposing
    await _saveCurrentGroup();
    // Cancel pulse subscription, and group stream subscription
    await _pulseSubscription?.cancel();
    await _groupStreamSubscription?.cancel();

    // Dispose position grouper
    _positionGrouper.dispose();
    log.trace('Stopped and cleaned up');
  }
}
