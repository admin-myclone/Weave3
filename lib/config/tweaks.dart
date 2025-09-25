import 'dart:async';
import 'dart:convert';

import 'package:leveled_logger/leveled_logger.dart';
import 'package:sense/sensors.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tweaks manages runtime settings that can be persisted between app restarts
/// This includes logger levels, map settings, and other runtime configuration
class Tweaks {
  static const String _prefKey = 'weave_tweaks';
  static final log = Logger('Tweaks');

  // Singleton instance
  static Tweaks? _instance;
  static Tweaks get instance => _instance!;

  // Stream controller for notifying listeners of changes
  final _streamController = StreamController<String>.broadcast();

  /// Stream of tweak changes that can be listened to
  Stream<String> get changes => _streamController.stream;

  /// Shared preferences instance for persistence
  late final SharedPreferences _prefs;

  // Private constructor
  Tweaks._(this._prefs);

  /// Initialize the tweaks system
  static Future<void> initialize() async {
    if (_instance != null) return;

    final prefs = await SharedPreferences.getInstance();
    _instance = Tweaks._(prefs);

    // Apply settings from storage to system
    await _instance!._loadAllSettings();

    log.info('Tweak system initialized');
  }

  /// Load all settings from storage and apply to the system
  Future<void> _loadAllSettings() async {
    final jsonStr = _prefs.getString(_prefKey);
    if (jsonStr == null) return;

    try {
      final values = jsonDecode(jsonStr) as Map<String, dynamic>;

      // Apply map settings
      if (values.containsKey('skipMapTileCache')) {
        final value = values['skipMapTileCache'] as bool;
        MapRenderer.skipCache = value;
        log.info('Applied skipMapTileCache: $value');
      }

      // Apply reverse geocode settings
      if (values.containsKey('skipReverseCache')) {
        final value = values['skipReverseCache'] as bool;
        Reverse.skipCache = value;
        log.info('Applied skipReverseCache: $value');
      }

      // Apply logger settings
      _applyLoggerSettings(values);

      log.info('Applied all settings from storage');
    } catch (e) {
      log.warn('Error loading settings: $e');
    }
  }

  /// Apply logger settings from storage values
  void _applyLoggerSettings(Map<String, dynamic> values) {
    final logManager = LogManager.instance;

    try {
      // Helper for converting index to LogLevel
      LogLevel logLevelFromIndex(dynamic levelIndex) {
        if (levelIndex == null) {
          log.warn('Null log level index, defaulting to fatal');
          return LogLevel.fatal;
        }

        // Handle int directly
        if (levelIndex is int) {
          if (levelIndex >= 0 && levelIndex < LogLevel.values.length) {
            return LogLevel.values[levelIndex];
          } else {
            log.warn(
                'Invalid log level index: $levelIndex, defaulting to fatal');
            return LogLevel.fatal;
          }
        }

        // Handle string or any other type by parsing
        try {
          final index = int.parse(levelIndex.toString());
          if (index >= 0 && index < LogLevel.values.length) {
            return LogLevel.values[index];
          } else {
            log.warn('Invalid log level index: $index, defaulting to fatal');
            return LogLevel.fatal;
          }
        } catch (e) {
          log.warn(
              'Failed to parse log level index: "$levelIndex", defaulting to fatal');
          return LogLevel.fatal;
        }
      }

      // Handle Default logger and all other custom loggers

      // Set custom logger levels
      if (values.containsKey('logLevels')) {
        log.info('Applying custom log levels');
        final levels = values['logLevels'] as Map<String, dynamic>;
        log.info('Applying custom log levels: $levels');
        for (final entry in levels.entries) {
          final logger = entry.key;
          final level = logLevelFromIndex(entry.value);

          // Apply level directly to the logger
          logManager.setLevel(logger, level);
        }
        log.info('Applied ${levels.length} custom log levels');
      }

      // Set silenced loggers
      if (values.containsKey('silencedLoggers')) {
        final silenced = values['silencedLoggers'] as List<dynamic>;
        for (final logger in silenced) {
          logManager.silence(logger.toString());
        }
        log.info('Applied ${silenced.length} silenced loggers');
      }
    } catch (e) {
      log.warn('Error applying logger settings: $e');
    }
  }

  /// Save value to storage and notify listeners
  Future<void> _saveValue(String key, dynamic value) async {
    try {
      // Read current values
      final jsonStr = _prefs.getString(_prefKey);
      final values = jsonStr != null
          ? jsonDecode(jsonStr) as Map<String, dynamic>
          : <String, dynamic>{};

      // Update value
      values[key] = value;

      // Save to preferences
      await _prefs.setString(_prefKey, jsonEncode(values));

      // Notify listeners
      _streamController.add(key);

      log.info('Saved setting: $key = $value');
    } catch (e) {
      log.warn('Error saving setting $key: $e');
    }
  }

  //
  // MAP SETTINGS
  //

  /// Get skipMapTileCache setting - reads directly from MapRenderer
  bool get skipMapTileCache => MapRenderer.skipCache;

  /// Set skipMapTileCache setting - applies directly to MapRenderer first
  Future<void> setSkipMapTileCache(bool value) async {
    // Apply to system
    MapRenderer.skipCache = value;
    log.info('Applied skipMapTileCache: $value');

    // Save to storage
    await _saveValue('skipMapTileCache', value);
  }

  /// Get skipReverseCache setting - reads directly from Reverse
  bool get skipReverseCache => Reverse.skipCache;

  /// Set skipReverseCache setting - applies directly to Reverse first
  Future<void> setSkipReverseCache(bool value) async {
    // Apply to system
    Reverse.skipCache = value;
    log.info('Applied skipReverseCache: $value');

    // Save to storage
    await _saveValue('skipReverseCache', value);
  }

  //
  // LOGGER SETTINGS
  //

  /// Get all current logger levels - reads directly from LogManager
  Map<String, LogLevel> getLoggerLevels() {
    final result = <String, LogLevel>{};
    final logManager = LogManager.instance;

    // Get all loggers with their current levels
    for (final logger in logManager.loggers) {
      final level = logManager.levelFor(logger);
      result[logger] = level;
    }

    return result;
  }

  /// Get level for a specific logger - reads directly from LogManager
  LogLevel getLoggerLevel(String logger) =>
      LogManager.instance.levelFor(logger);

  /// Get all available loggers - reads directly from LogManager
  Set<String> get availableLoggers => LogManager.instance.loggers;

  /// Set level for a specific logger - applies directly to LogManager first
  Future<void> setLoggerLevel(String logger, LogLevel level) async {
    // Apply to system
    LogManager.instance.setLevel(logger, level);
    log.info('Set logger level: $logger to ${level.name}');

    // Save all custom levels to storage - using indices
    final levels = <String, int>{};
    for (final entry in getLoggerLevels().entries) {
      levels[entry.key] = entry.value.index;
    }

    // Save to storage
    log.info('Saving logger levels to storage: $levels');
    await _saveValue('logLevels', levels);
  }

  /// Get silenced loggers - reads directly from LogManager
  Set<String> get silencedLoggers => LogManager.instance.silencedLoggers;

  /// Check if a specific logger is silenced
  bool isLoggerSilenced(String logger) =>
      LogManager.instance.isSilenced(logger);

  /// Set silenced state for a logger - applies directly to LogManager first
  Future<void> setSilenced(String logger, bool silenced) async {
    // Apply to system
    LogManager.instance.silence(logger, silenced);
    log.info('${silenced ? "Silenced" : "Unsilenced"} logger: $logger');

    // Save to storage
    await _saveValue('silencedLoggers', silencedLoggers.toList());
  }

  /// Reset all tweaks by clearing storage
  /// Note: Tweaks are applied at app startup, so changes will take effect after app restart
  Future<void> resetAll() async {
    try {
      // Simply clear all stored tweaks
      await _prefs.setString(_prefKey, '{}');

      // Notify listeners that settings were reset
      _streamController.add('reset');

      log.info('Cleared all tweaks settings');
    } catch (e) {
      log.warn('Error clearing tweaks settings: $e');
    }
  }

  /// Clean up resources
  void dispose() {
    _streamController.close();
  }
}
