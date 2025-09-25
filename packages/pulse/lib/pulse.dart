import 'dart:async';

import 'package:flutter_background_geolocation/flutter_background_geolocation.dart'
    as bg;
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave_proto/google/protobuf/timestamp.pb.dart';
import 'package:weave_proto/tether/v1/geo.pb.dart';
import 'package:weave_proto/tether/v1/positions.pb.dart';

/// The phase of square breathing.
enum SquarePhase { heavy, light, check, skip }

/// A class that represents a pulse event.
class PulseEvent {
  final Position? position;
  final SquarePhase phase;
  final DateTime timestamp;

  PulseEvent({
    this.position,
    required this.phase,
    required this.timestamp,
  });
}

/// A class that manages the breathing pulse stream.
class Pulse {
  /// Logger
  static final log = Logger('Pulse');

  /// Singleton instance
  static final Pulse _instance = Pulse._();

  /// Get the singleton instance
  static Pulse get instance => _instance;

  /// Private constructor
  Pulse._();

  // ---------------------------------------------------------------------------
  // Static tick constants – placed before instance fields per style guidelines
  // ---------------------------------------------------------------------------
  static const int _tickSeconds = 8;
  static const int _heavyIntervalBgTicks = (16 * 60) ~/ _tickSeconds;
  static const int _lightIntervalFgTicks = 24 ~/ _tickSeconds;
  static const int _lightIntervalBgTicks = 64 ~/ _tickSeconds;
  static const int _checkIntervalFgTicks = 8 ~/ _tickSeconds;
  static const int _checkIntervalBgTicks = 32 ~/ _tickSeconds;

  /// Controller for the main pulse stream
  final _controller = StreamController<PulseEvent>.broadcast();

  /// Output stream controllers
  final _heavyController = StreamController<PulseEvent>.broadcast();
  final _lightController = StreamController<PulseEvent>.broadcast();
  final _checkController = StreamController<PulseEvent>.broadcast();

  /// Timer for the pulse sequence
  Timer? _pulseTimer;

  /// Interval for the pulse sequence timer
  final Duration _pulseInterval = const Duration(seconds: 8);

  bool _isInitialized = false;
  bool _bgModeEnabled = false;
  StreamSubscription? _streamSub;

  /// Stream of all pulse events
  Stream<PulseEvent> get allStream => _controller.stream;

  /// Stream for inhale events (Mapped to 'heavy')
  Stream<PulseEvent> get heavyStream => _heavyController.stream;

  /// Stream for exhale events (Mapped to 'light')
  Stream<PulseEvent> get lightStream => _lightController.stream;

  /// Stream for hold events (Mapped to 'check')
  Stream<PulseEvent> get checkStream => _checkController.stream;

  /// Stream of all pulse events except 'skip' events
  Stream<PulseEvent> get stream =>
      _controller.stream.where((event) => event.phase != SquarePhase.skip);

  /// Initialize the pulse system
  Future<void> init() async {
    if (_isInitialized) return;
    _isInitialized = true;
    log.info('Initialized. Ready to start.');

    // Set up listener to pipe main stream to specific streams
    _setupStreamListener();

    ////
    // 2.  Configure the plugin
    //
    final state = await bg.BackgroundGeolocation.ready(bg.Config(
      desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
      distanceFilter: 10.0,
      stopOnTerminate: false,
      startOnBoot: true,
      logLevel: bg.Config.LOG_LEVEL_VERBOSE,
      debug: true,
    ));

    log.info('BackgroundGeolocation state: $state');
    if (!state.enabled) {
      ////
      // 3.  Start the plugin.
      //
      await bg.BackgroundGeolocation.start();
    }

    // Fired whenever a location is recorded
    bg.BackgroundGeolocation.onLocation((bg.Location location) {
      // Ignore samples
      if (location.sample) return;

      log.debug('Location received', {
        "uuid": location.uuid,
        "odometer": location.odometer,
        "battery": '${location.battery.isCharging}, ${location.battery.level}',
        "coords": location.coords,
        "isMoving": location.isMoving,
        "age": location.age,
        "activity":
            '${location.activity.type}, ${location.activity.confidence}',
      });
      _lastPosition = _locToPos(location);
      _pendingCheck = true;
    });

    // Fired whenever the plugin changes motion-state (stationary->moving and vice-versa)
    bg.BackgroundGeolocation.onMotionChange((bg.Location location) {
      log.debug('Motion changed', {
        "uuid": location.uuid,
        "odometer": location.odometer,
        "battery": '${location.battery.isCharging}, ${location.battery.level}',
        "coords": location.coords,
        "isMoving": location.isMoving,
        "age": location.age,
        "activity":
            '${location.activity.type}, ${location.activity.confidence}',
      });
      _pendingCheck = true;
    });

    // Fired whenever the state of location-services changes.  Always fired at boot
    bg.BackgroundGeolocation.onProviderChange((bg.ProviderChangeEvent event) {
      log.info('[providerchange] - $event');
    });

    // Request the current position immediately so we have a starting value.
    // This will emit through the onLocation listener above as well.
    await bg.BackgroundGeolocation.getCurrentPosition(
      desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
    ).then<void>((location) {}, onError: (error) {
      log.warn('Initial getCurrentPosition failed: $error');
    });
    log.info('BackgroundGeolocation initialized');
  }

  Position _locToPos(bg.Location location) {
    return Position()
      ..latlng = LatLng(
        latitude: location.coords.latitude,
        longitude: location.coords.longitude,
      )
      ..accuracy = location.coords.accuracy
      ..altitude = location.coords.altitude
      ..altitudeAccuracy = location.coords.altitudeAccuracy
      ..heading = location.coords.heading
      ..headingAccuracy = location.coords.headingAccuracy
      ..speed = location.coords.speed
      ..speedAccuracy = location.coords.speedAccuracy
      ..timestamp = Timestamp.fromDateTime(
        DateTime.parse(location.timestamp).subtract(
          Duration(milliseconds: location.age),
        ),
      );
  }

  /// Starts the pulse sequence.
  /// Emits the first 'heavy' pulse and starts the timer.
  void start() {
    if (!_isInitialized) {
      log.warn('Cannot start, not initialized.');
      return;
    }
    if (_pulseTimer?.isActive == true) {
      log.warn('Already started.');
      return;
    }

    // Reset sequence counter
    _tickCount = 0;

    // Start the single timer
    // Wait for 5 seconds before starting the timer
    Future.delayed(const Duration(seconds: 4), () {
      _pulseTimer = Timer.periodic(_pulseInterval, _onPulseTimerTick);
      _onPulseTimerTick(_pulseTimer!);
    });

    log.info('Started sequence. Timer running.');
  }

  /// Set background mode
  void setBgMode(bool enabled) {
    if (!_isInitialized || _bgModeEnabled == enabled) {
      // Prevent changes if not initialized or mode is already set
      return;
    }
    log.info('Setting background mode to $enabled');
    if (!enabled) {
      _pendingCheck = true; // schedule immediate check after coming to fg
      _tickCount = 0;
      log.info('Switching to foreground mode');
    }
    // Update background mode
    _bgModeEnabled = enabled;
  }

  /// Called by the periodic timer to emit the next pulse in the sequence.
  void _onPulseTimerTick(Timer timer) {
    if (!_isInitialized) return;

    // Determine interval thresholds based on mode
    final lightInterval =
        _bgModeEnabled ? _lightIntervalBgTicks : _lightIntervalFgTicks;
    final checkInterval =
        _bgModeEnabled ? _checkIntervalBgTicks : _checkIntervalFgTicks;

    // Emit a HEAVY pulse on the very first tick or when the usual bg-condition matches.
    final heavyReady = (_tickCount == 0) ||
        (_bgModeEnabled &&
            (_tickCount - _lastHeavyTick >= _heavyIntervalBgTicks));
    final lightReady = (_tickCount - _lastLightTick >= lightInterval);
    final checkReady = (_tickCount - _lastCheckTick >= checkInterval);

    var phase = SquarePhase.skip;
    if (heavyReady) {
      phase = SquarePhase.heavy;
      _lastHeavyTick = _tickCount;
      // Reset light counter so we get 2 checks before next light in FG.
      _lastLightTick = _tickCount;
    } else if (lightReady) {
      phase = SquarePhase.light;
      _lastLightTick = _tickCount;
    } else if (checkReady) {
      phase = SquarePhase.check;
      _lastCheckTick = _tickCount;
    }

    // If no phase selected (skip) but pendingCheck is set, override with CHECK
    if (phase == SquarePhase.skip && _pendingCheck) {
      phase = SquarePhase.check;
      _lastCheckTick = _tickCount;
      _pendingCheck = false;
    }

    _emitPulse(phase);

    // Tick counter
    _tickCount++;
  }

  /// Emits a pulse of the specified phase.
  void _emitPulse(SquarePhase phase) {
    assert(_isInitialized);
    final event = PulseEvent(
      position: _lastPosition,
      phase: phase,
      timestamp: DateTime.now(),
    );
    _controller.add(event);
  }

  /// Dispose the pulse system
  void dispose() {
    log.info('Disposing...');
    _pulseTimer?.cancel();
    _controller.close();
    _streamSub?.cancel(); // Cancel the listener subscription
    _heavyController.close();
    _lightController.close();
    _checkController.close();
  }

  /// Setup the distribution of pulse events to phase controllers
  void _setupStreamListener() {
    _streamSub = _controller.stream.listen((event) {
      switch (event.phase) {
        case SquarePhase.heavy:
          _heavyController.add(event);
          break;
        case SquarePhase.light:
          _lightController.add(event);
          break;
        case SquarePhase.check:
          _checkController.add(event);
          break;
        case SquarePhase.skip:
          break;
      }
    });
  }

  int _tickCount = 0;
  int _lastHeavyTick = -_heavyIntervalBgTicks;
  int _lastLightTick = -_lightIntervalFgTicks;
  int _lastCheckTick = -_checkIntervalFgTicks;

  // Last known position
  Position? _lastPosition;

  // Pending check flag – after any non-skip pulse emit a single CHECK instead of SKIP
  bool _pendingCheck = false;
}
