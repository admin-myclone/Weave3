import 'package:flutter/material.dart';

/// Controller for the QuakeConsole that manages animations and state
class QuakeConsoleController with ChangeNotifier {
  /// The animation controller for the console
  AnimationController? _controller;

  /// The animation for the console
  Animation<double>? _animation;

  /// Whether the controller has been initialized
  bool _isInitialized = false;

  /// Initialize the animation controller
  void init(TickerProvider vsync) {
    _controller = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 200), // Faster like Quake
      value: 0.0,
    );

    _animation = CurvedAnimation(
      parent: _controller!,
      // Use more Quake-like curves - fast open, fast close
      curve: Curves.easeOutQuad,
      reverseCurve: Curves.easeInQuad,
    );

    var lastOpen = isOpen;

    // Listen for animation progress; only propagate when open/closed state
    // actually flips to avoid rebuilding the whole UI every animation tick.
    _controller?.addListener(() {
      final currentOpen = isOpen;
      if (currentOpen != lastOpen) {
        lastOpen = currentOpen;
        notifyListeners();
      }
    });

    _isInitialized = true;
  }

  /// Whether the console is currently open (any position > 0)
  bool get isOpen {
    if (!_isInitialized) return false;
    final v = _controller?.value ?? 0.0;
    return v > 0.0;
  }

  /// The current animation value between 0.0 and 1.0
  double get value {
    if (!_isInitialized) return 0.0;
    return _controller?.value ?? 0.0;
  }

  /// Get the animation for building widgets
  Animation<double> get animation {
    // Return a dummy animation if not initialized
    if (!_isInitialized || _animation == null) {
      return const AlwaysStoppedAnimation(0.0);
    }
    return _animation!;
  }

  /// Toggle the console open/closed
  void toggle() {
    assert(_isInitialized, 'Controller not initialized');

    final wasOpen = isOpen;
    // Force animation to start/end values to ensure it runs
    if (wasOpen) {
      _controller?.value = 1.0; // Ensure we're at the end before reversing
      _controller?.reverse();
    } else {
      _controller?.value = 0.0; // Ensure we're at the start before forwarding
      _controller?.forward();
    }
  }

  /// Stop any running animation
  void stopAnimation() {
    assert(_isInitialized, 'Controller not initialized');
    _controller?.stop();
  }

  /// Update the position directly (for drag operations)
  void updatePosition(double newValue) {
    assert(_isInitialized, 'Controller not initialized');
    _controller?.value = newValue.clamp(0.0, 1.0);
  }

  /// Animate to a specific position (0.0 = closed, 0.5 = half, 1.0 = open)
  void animateTo(double position) {
    assert(_isInitialized, 'Controller not initialized');
    _controller?.animateTo(position);
  }

  @override
  void dispose() {
    assert(_isInitialized, 'Controller not initialized');
    _controller?.dispose();
    super.dispose();
  }
}
