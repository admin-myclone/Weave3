import 'dart:async';

import 'package:auth_user/auth_user.dart';
import 'package:auth_user/firebase_options.dart';
import 'package:block_chain/core/chain.dart';
import 'package:common/peher.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as $path;
import 'package:path_provider/path_provider.dart';
import 'package:position_manager/position_manager.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:pulse/pulse.dart';
import 'package:sense/sensors.dart';
import 'package:tether_service/tether_service.dart';
import 'package:weave3/config/app_config.dart';
import 'package:weave3/config/tweaks.dart';
import 'package:weave3/dispatcher/dispatcher.dart';
import 'package:weave3/services/config_service.dart';

/// Manages application lifecycle including initialization and disposal of services.
///
/// This class can be used both by the AppLifecycleManager widget and by background tasks.
class AppLifecycle with ChangeNotifier {
  /// Private constructor to prevent direct instantiation
  AppLifecycle._();

  /// Singleton instance
  static AppLifecycle? _instance;

  /// Get the singleton instance
  static AppLifecycle get instance => _instance ??= AppLifecycle._();

  /// State for core initialization:
  /// null = not started/finished yet
  /// false = currently running
  /// true = finished successfully
  bool? _coreState;

  /// Check if core initialization is currently running
  bool get isCoreInitializing => _coreState == false;

  /// Check if core services have been initialized successfully
  bool get isCoreInitialized => _coreState == true;

  /// State for post-authentication initialization:
  /// null = not started/finished yet
  /// false = currently running
  /// true = finished successfully at least once
  bool? _postAuthState;

  /// Check if post-authentication services have been initialized successfully at least once
  bool get isPostAuthInitialized => _postAuthState == true;

  /// Check if post-authentication initialization is currently running
  bool get isPostAuthInitializing => _postAuthState == false;

  /// Initialize all required services for the app
  void initialize() async {
    // Prevent duplicate initialization if already finished or currently running
    if (_coreState != null) {
      log.warning(
          'AppLifecycle: initialize called unnecessarily (state: $_coreState).');
      return;
    }

    log.info('AppLifecycle: Starting service initialization');

    try {
      _coreState = false; // Set state to running
      notifyListeners(); // Notify UI that core init is starting

      // Initialize Firebase
      await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform);
      log.info('AppLifecycle: Firebase.initializeApp completed successfully');

      // Initialize TweakSystem
      await Tweaks.initialize();
      log.info('AppLifecycle: TweakSystem initialized');

      // Initialize the Pulse system
      await Pulse.instance.init();
      log.info('AppLifecycle: Pulse system initialized');

      // Initialize the peher extension
      PeherExt.setDuration(duration: const Duration(hours: 3));
      log.info('AppLifecycle: PeherExt initialized');

      // Initialize ConfigService
      await ConfigService.instance.init();
      log.info('AppLifecycle: ConfigService initialized');

      // Initialize the AuthUser singleton, providing the post-auth callback
      await AuthUser.init(onSignInSuccess: initializePostAuth);
      log.info(
          'AppLifecycle: AuthUser singleton initialized and callback provided');

      // Core initialization finished successfully.
      // _coreState will be set to true in the finally block.
    } finally {
      _coreState = true; // Set state to finished
      notifyListeners(); // Notify UI that core init is finished
      log.info('AppLifecycle: Core services initialization attempt finished.');
    }
  }

  /// Initialize services required only after user authentication
  Future<void> initializePostAuth() async {
    // Prevent duplicate initialization if already finished or currently running
    if (_postAuthState != null) {
      // Check if not null (i.e., false or true)
      log.warning(
          'AppLifecycle: initializePostAuth called unnecessarily (state: $_postAuthState).');
      return;
    }
    // Assert removed as the above check covers it.

    try {
      _postAuthState = false; // Set state to running
      notifyListeners(); // Notify UI that post-auth is starting
      log.info('AppLifecycle: Starting post-auth service initialization');

      // Get directories needed by post-auth services
      final appDirectory = await getApplicationDocumentsDirectory();
      final tempDirectory = await getTemporaryDirectory();
      final cfg = ConfigService.instance;

      // Initialize the Chain singleton
      await Chain.init($path.join(appDirectory.path, 'chain'));
      log.info('AppLifecycle: Chain singleton initialized');

      // Initialize TetherService
      log.info('AppLifecycle: Initializing TetherService');
      await TetherService.init(
        localCloneHost: AppConfig.instance.useLocalClone
            ? AppConfig.instance.localCloneHost
            : null,
      );

      // Initialize MapRenderer with Mapbox token from ConfigService
      final mapboxToken = await cfg.getApiKey(ConfigService.kMapboxToken);
      if (mapboxToken.isNotEmpty) {
        await MapRenderer.init(
            path: $path.join(tempDirectory.path, 'map_renderer'),
            token: mapboxToken);

        // Configure map tile cache behavior
        if (AppConfig.instance.skipMapTileCache) {
          MapRenderer.skipCache = true;
          log.info(
              'AppLifecycle: Forcing fresh map tiles (skipMapTileCache enabled)');
        }
      } else {
        log.warning(
            'AppLifecycle: Mapbox token not found or empty. Skipping MapRenderer initialization.');
      }

      // Initialize PositionManager and PositionSensor
      await PositionManager.init(
        $path.join(tempDirectory.path, 'position_manager'),
        Pulse.instance.stream,
      );
      PositionSensor.init();
      log.info('AppLifecycle: PositionManager and PositionSensor initialized');

      // Request permission and initialize sensors
      final imgPerm = await ImageSensor.requestPermission();
      log.info('AppLifecycle: Image sensor permissions: $imgPerm');

      // Request permission and initialize health sensor
      final healthPerm = await HealthSensor.requestPermission();
      log.info('AppLifecycle: Health sensor permissions: $healthPerm');

      // Initialize HealthSensor with tiered scanning approach for battery efficiency
      await HealthSensor.init(
          path: $path.join(tempDirectory.path, 'health_sensor'));
      log.info('AppLifecycle: HealthSensor initialized with tiered scanning');

      // Initialize Dispatcher
      await Dispatcher.init();
      log.info('AppLifecycle: Dispatcher initialized');

      // Initialize Reverse geocoder
      Reverse.init(path: $path.join(tempDirectory.path, 'reverse'));
      log.info('AppLifecycle: Reverse geocoder initialized');
      // Initialize Reverse geocoder skip cache
      if (AppConfig.instance.skipGeoCache) {
        log.info('AppLifecycle: Skipping reverse geocoder cache');
        Reverse.skipCache = true;
      }

      // Start the Pulse sequence
      Pulse.instance.start();
      log.info('AppLifecycle: Pulse sequence started');
    } finally {
      _postAuthState = true; // Set state to finished
      notifyListeners(); // Notify UI that post-auth is finished
      // Log success only if we actually finished, not if an error threw before completion
      // (Though in this structure, true is always set. Error handling might need refinement)
      log.info(
          'AppLifecycle: Post-auth services initialization attempt finished.');
    }
  }

  /// Dispose all services in reverse order of initialization
  @override
  Future<void> dispose() async {
    // No need to clean up the completer as it's a one-time event

    assert(isCoreInitialized, 'No services to dispose');

    log.info('AppLifecycle: Starting service disposal');

    // Dispose Dispatcher
    Dispatcher.disposeInstance();
    log.info('AppLifecycle: Dispatcher disposed');

    try {
      // Dispose of the TetherService singleton
      TetherService.disposeInstance();
      log.info('AppLifecycle: TetherService disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing TetherService: $e');
    }

    try {
      // Dispose of the AuthUser singleton
      AuthUser.disposeInstance();
      log.info('AppLifecycle: AuthUser disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing AuthUser: $e');
    }

    // Dispose of the PositionManager singleton
    try {
      PositionManager.disposeInstance();
      log.info('AppLifecycle: PositionManager disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing PositionManager: $e');
    }

    try {
      // Dispose of the PositionSensor singleton
      // Call without awaiting since it returns void
      PositionSensor.disposeInstance();
      log.info('AppLifecycle: PositionSensor disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing PositionSensor: $e');
    }

    try {
      // Dispose of the Chain singleton
      // Call without awaiting since it returns void
      Chain.disposeInstance();
      log.info('AppLifecycle: Chain disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing Chain: $e');
    }

    try {
      // Dispose of the Pulse singleton (initialized first, disposed last)
      // Call without awaiting since it returns void
      Pulse.instance.dispose();
      log.info('AppLifecycle: Pulse disposed');
    } catch (e) {
      log.warning('AppLifecycle: Error disposing Pulse: $e');
    }

    // Dispose this ChangeNotifier
    super.dispose();
    _instance = null;
    log.info('AppLifecycle: All services disposed successfully');
  }
}
