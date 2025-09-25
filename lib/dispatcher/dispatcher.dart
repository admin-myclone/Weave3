import 'dart:async';
import 'dart:collection';

import 'package:auth_user/auth_user.dart';
import 'package:block_chain/core/chain.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:mutex/mutex.dart';
import 'package:pulse/pulse.dart';
import 'package:sense/sensors.dart';
import 'package:tether_service/tether_service.dart';
import 'package:weave_proto/tether/v1/schema.pb.dart';
import 'package:weave_proto/tether/v1/service.pb.dart';

/// Dispatcher for the portal that tracks senses not yet updated by the clone.
class Dispatcher {
  /// Logger for the Dispatcher class
  static final log = Logger('Dispatcher');

  /// Singleton instance of the dispatcher
  static Dispatcher? _instance;

  /// Get the singleton instance of the dispatcher
  static Dispatcher get instance {
    assert(_instance != null,
        'Dispatcher not initialized. Call Dispatcher.init() first.');
    return _instance!;
  }

  /// Initialize the singleton instance of the dispatcher
  static Future<void> init() async {
    // Check if the dispatcher is already initialized
    assert(_instance == null, 'Already initialized');
    log.info('Initializing singleton instance');

    final dispatcher = Dispatcher._();
    await dispatcher._initialize();

    // Set up event listeners
    dispatcher._setupEventListeners();

    _instance = dispatcher;
  }

  /// Disposes the singleton instance
  static void disposeInstance() {
    assert(_instance != null, 'Not initialized');
    _instance!._dispose();
    _instance = null;
    log.info('Singleton instance disposed');
  }

  /// Tracks failure counts for paths
  /// Key: sense path, Value: number of consecutive failures
  final Map<String, int> _failureCountMap = HashMap<String, int>();

  /// Mutex to prevent concurrent dispatches
  final _mutex = Mutex();

  /// Shorthand for accessing the Chain singleton
  Chain get chain => Chain.instance;

  /// Subscriptions to various event streams
  StreamSubscription<PulseEvent>? _heavySubscription;
  StreamSubscription<PulseEvent>? _lightSubscription;
  StreamSubscription<PulseEvent>? _checkSubscription;

  /// Creates a new portal dispatcher.
  Dispatcher._();

  /// Initializes the dispatcher by setting up listeners.
  Future<void> _initialize() async {
    log.info('Init');

    // HealthSensor is now initialized in AppLifecycle

    // Dispatch any senses that need echo initially
    await dispatch(runErrorEchoPaths: true);

    // Set up async loop for block written events
    _processBlockWrittenEvents();
  }

  /// Dispatches all senses that need echo from the indexer's noEcho list.
  /// Uses a mutex to prevent concurrent dispatches.
  Future<void> dispatch({bool runErrorEchoPaths = false}) async {
    // Use mutex to protect the dispatch operation
    await _mutex.protect(() async {
      log.debug('Acquired mutex for dispatch');
      await _dispatch(runErrorEchoPaths: runErrorEchoPaths);
    });
  }

  /// Internal implementation of dispatch without mutex protection.
  /// This should only be called from dispatch() which provides the mutex protection.
  Future<void> _dispatch({bool runErrorEchoPaths = false}) async {
    // --- Auth Guard ---
    if (AuthUser.instance.currentUser == null) {
      log.warn('Dispatch skipped, user not authenticated.');
      return;
    }
    // --- End Auth Guard ---

    // Get paths that need echo from the indexer
    final paths = chain.indexer.noEchoPaths.toList();
    if (runErrorEchoPaths) {
      // Include paths with error echo status
      log.info('Including paths with error echo status');
      paths.addAll(chain.indexer.errorEchoPaths);
    }
    if (paths.isEmpty) {
      log.debug('No paths need echo');
      return;
    }
    log.info('Found ${paths.length} paths needing echo');

    // Lists to collect senses for dispatching
    final imageSenses = <Sense>[];
    final positionSenses = <Sense>[];
    final batchSenses = <Sense>[];

    // Process each path to get the actual sense
    for (final path in paths) {
      try {
        // Get the block and sense index for this path
        final (block, senseIndex) = chain.indexer.getRawSense(path);

        // Get the full sense with data
        final blob = chain.getBlob(block.peher);
        final senseExt = blob.senses[senseIndex];
        final sense = await chain.fs.unwrap(senseExt);

        // Sort by type
        if (sense.type == Sense_Type.TYPE_IMAGE) {
          imageSenses.add(sense);
        } else if (sense.type == Sense_Type.TYPE_POSITIONS) {
          positionSenses.add(sense);
        } else if (sense.type == Sense_Type.TYPE_HEALTH) {
          // Don't add health senses to the batch
        } else {
          batchSenses.add(sense);
        }
      } catch (e) {
        log.error('Error processing path $path: $e');
      }
    }

    // Lists to collect processed senses
    final sensesToAdd = <Sense>[];

    // Process images in parallel
    if (imageSenses.isNotEmpty) {
      log.info('Dispatching ${imageSenses.length} images in parallel');
      final futures = <Future<List<Sense>>>[];

      for (final sense in imageSenses) {
        log.info('Queuing img ${sense.path}');
        futures
            .add(TetherService.instance.echo(senses: [sense]).then((response) {
          return _processResponse(response, [sense]);
        }).catchError((e) {
          log.error('Error dispatching image ${sense.path}: $e');
          return <Sense>[];
        }));
      }

      final results = await Future.wait(futures);
      for (final senses in results) {
        sensesToAdd.addAll(senses);
      }
    }

    // Process positions in parallel
    if (positionSenses.isNotEmpty) {
      log.info('Dispatching ${positionSenses.length} positions in parallel');
      final futures = <Future<List<Sense>>>[];

      for (final sense in positionSenses) {
        log.info('Queuing pos ${sense.path}');
        futures
            .add(TetherService.instance.echo(senses: [sense]).then((response) {
          return _processResponse(response, [sense]);
        }).catchError((e) {
          log.error('Error dispatching position ${sense.path}: $e');
          return <Sense>[];
        }));
      }

      final results = await Future.wait(futures);
      for (final senses in results) {
        sensesToAdd.addAll(senses);
      }
    }

    // Dispatch non-image senses in a single batch
    if (batchSenses.isNotEmpty) {
      log.info('Dispatch batch ${batchSenses.length}');
      try {
        final response = await TetherService.instance.echo(senses: batchSenses);
        final processedSenses = _processResponse(response, batchSenses);
        sensesToAdd.addAll(processedSenses);
      } catch (e) {
        log.error('Error dispatching batch: $e');
      }
    }

    // Add all processed senses to the chain
    if (sensesToAdd.isNotEmpty) {
      await chain.addSenses(sensesToAdd);
      log.info('Chain +${sensesToAdd.length}');
    }
  }

  /// Processes block written events one by one in order.
  void _processBlockWrittenEvents() async {
    await for (final _ in chain.blockWritten) {
      await dispatch();
    }
  }

  /// Process image senses for the given time period
  Future<void> _processImageSenses(DateTime end) async {
    // Get the start time from the last block with image senses or default to one day ago
    final start = await _getLastUpdateTime(Sense_Type.TYPE_IMAGE) ??
        end.subtract(const Duration(days: 1));

    log.info('Image Start: $start, End: $end');
    final senses = await ImageSensor.instance.readings(start: start, end: end);

    if (senses.isNotEmpty) {
      log.info('Adding ${senses.length} image senses');
      // Add origin to each sense
      await chain.addSenses(
        senses.map((s) => s..origin = Sense_Origin.ORIGIN_SYSTEM).toList(),
      );
    }
  }

  /// Process position senses for the given time period
  Future<void> _processPositionSenses(DateTime end) async {
    // Get the start time from the last block with position senses or default to one day ago
    final start = await _getLastUpdateTime(Sense_Type.TYPE_POSITIONS) ??
        end.subtract(const Duration(days: 1));

    log.debug('Position Start: $start, End: $end');
    final senses =
        await PositionSensor.instance.readings(start: start, end: end);

    if (senses.isNotEmpty) {
      log.info('Adding ${senses.length} position senses');
      // Add origin to each sense
      await chain.addSenses(
        senses.map((s) => s..origin = Sense_Origin.ORIGIN_SYSTEM).toList(),
      );
    }
  }

  /// Process health senses for the given time period
  Future<void> _processHealthSenses(DateTime end) async {
    // Get the start time from the last block with health senses or default to one day ago
    final start = await _getLastUpdateTime(Sense_Type.TYPE_HEALTH) ??
        end.subtract(const Duration(days: 1));

    log.info('Health Start: $start, End: $end');
    final senses = await HealthSensor.instance.readings(start: start, end: end);

    if (senses.isNotEmpty) {
      log.info('Adding ${senses.length} health senses');
      // Add origin to each sense
      await chain.addSenses(
        senses.map((s) => s..origin = Sense_Origin.ORIGIN_SYSTEM).toList(),
      );
    }
  }

  /// Sets up event listeners for pulse events
  void _setupEventListeners() {
    log.info('Setting up event listeners');

    // Listen for inhale events to collect sensor readings
    _heavySubscription =
        Pulse.instance.heavyStream.listen((PulseEvent event) async {
      final end = event.timestamp;

      // Process image senses
      await _processImageSenses(end);

      // Process position senses
      await _processPositionSenses(end);

      // Process health senses
      await _processHealthSenses(end);
    });

    // Listen for exhale events to trigger dispatch
    _lightSubscription =
        Pulse.instance.lightStream.listen((PulseEvent event) async {
      final end = event.timestamp;
      log.debug('Exhale dispatch triggered at $end');
      // Process position senses
      await _processPositionSenses(end);
      await dispatch();
    });

    // Listen for hold events to trigger dispatch
    _checkSubscription =
        Pulse.instance.checkStream.listen((PulseEvent event) async {
      final end = event.timestamp;
      log.debug('Hold dispatch triggered at $end');
      await dispatch();
    });
  }

  /// Process the response from the echo function.
  /// Processes senses in the response and handles nested requests.
  ///
  /// @param response The response to process
  /// @param senses The original senses that were sent to the echo function
  /// @return List of senses that should be added to the chain
  List<Sense> _processResponse(EchoResponse response, List<Sense> senses) {
    // Assert that the response senses and original senses have the same length
    assert(response.senses.length == senses.length,
        'Response senses length mismatch: ${response.senses.length} != ${senses.length}');

    // Process senses and collect those to add to chain
    final sensesToAdd = <Sense>[];

    for (var i = 0; i < response.senses.length; i++) {
      final sense = response.senses[i];
      final originalPath = senses[i].path;
      // Copy data from original sense
      sense.data = senses[i].data;
      final path = sense.path;

      if (path != originalPath) {
        log.warn('Path mismatch! Original: $originalPath, Response: $path');
      }

      // Assert that the echo status is not unspecified
      assert(sense.echoStatus != Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED,
          'Sense $path has unspecified echo status');

      if (sense.echoStatus == Sense_EchoStatus.ECHO_STATUS_FAILURE) {
        // Increment failure count for this path
        final currentFailures = (_failureCountMap[path] ?? 0) + 1;
        _failureCountMap[path] = currentFailures;

        log.warn('Echo fail $path, failures: $currentFailures');

        // Only add to chain if we've reached 3 failures
        if (currentFailures < 3) {
          continue;
        }

        log.error('Max failures reached for $path, writing error to chain');
      } else if (sense.echoStatus == Sense_EchoStatus.ECHO_STATUS_SUCCESS) {
        // Reset failure count on success
        _failureCountMap.remove(path);
      }

      // Add to return list (either success or failure with 3+ failures)
      sensesToAdd.add(sense);
    }

    return sensesToAdd;
  }

  /// Gets the last update time for a given sense type based on the latest system sense.
  /// Returns the timestamp of the sense if found, null otherwise.
  /// This is useful for determining when a particular type of sense was last updated.
  Future<DateTime?> _getLastUpdateTime(Sense_Type type) async {
    // Check if we have a block with system senses of this type
    final block = chain.indexer.lastSystemSenseBlock(type);
    if (block == null) {
      return null;
    }

    // Get the blob directly from the stored block
    final blob = chain.getBlob(block.peher);
    DateTime? latestTime;

    // Scan all senses in the block
    for (var i = 0; i < block.numSenses; i++) {
      final blockHash = block.senseAt(i);

      // Only consider system senses of the requested type with unspecified echo status
      if (blockHash.origin == Sense_Origin.ORIGIN_SYSTEM &&
          blockHash.type == type &&
          blockHash.echoStatus == Sense_EchoStatus.ECHO_STATUS_UNSPECIFIED) {
        // Get the timestamp directly from SenseExt
        final senseExt = blob.senses[i];

        // Update latest time if this sense is more recent
        if (latestTime == null || senseExt.updatedAt.isAfter(latestTime)) {
          latestTime = senseExt.updatedAt;
        }
      }
    }

    return latestTime;
  }

  /// Disposes resources used by the dispatcher
  void _dispose() {
    log.info('Disposing resources');
    _heavySubscription?.cancel();
    _lightSubscription?.cancel();
    _checkSubscription?.cancel();
  }
}
