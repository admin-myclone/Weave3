import 'package:flutter/material.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:pulse/pulse.dart';
import 'package:weave3/lifecycle/app_lifecycle.dart';
import 'package:weave3/screens/splash_screen.dart';

/// Manages application lifecycle events to properly clean up resources.
class AppLifecycleManager extends StatefulWidget {
  /// The child widget.
  final Widget child;

  /// Creates a new app lifecycle manager.
  const AppLifecycleManager({super.key, required this.child});

  @override
  State<AppLifecycleManager> createState() => _AppLifecycleManagerState();
}

class _AppLifecycleManagerState extends State<AppLifecycleManager>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Add listener to AppLifecycle for state changes (like post-auth init)
    AppLifecycle.instance.addListener(_onAppLifecycleStateChanged);

    // If core initialization hasn't finished yet, start it.
    if (!AppLifecycle.instance.isCoreInitialized) {
      AppLifecycle.instance.initialize();
    }
  }

  /// Listener for changes in AppLifecycle state (e.g., post-auth init start/end)
  void _onAppLifecycleStateChanged() {
    if (mounted) {
      setState(() {}); // Rebuild when AppLifecycle state changes
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AppLifecycle.instance.removeListener(_onAppLifecycleStateChanged);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    log.info('AppLifecycleManager: Lifecycle state changed to ${state.name}');

    // Update Pulse background mode based on app state
    switch (state) {
      case AppLifecycleState.resumed:
        // App is visible and running in foreground
        log.info('AppLifecycleManager: App Resumed (Foreground)');
        Pulse.instance.setBgMode(false);
        break;

      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
        // App is not visible or in background
        log.info('AppLifecycleManager: App Paused (Background)');
        Pulse.instance.setBgMode(true);
        break;

      case AppLifecycleState.hidden:
        // App is hidden (e.g., on multitasking switcher)
        log.info('AppLifecycleManager: App Hidden (Background)');
        Pulse.instance.setBgMode(true);
        break;

      case AppLifecycleState.detached:
        // App is being terminated
        log.info('AppLifecycleManager: App Detached');
        _disposeResources();
        break;
    }
  }

  /// Disposes of any resources that need to be cleaned up when the app is shutting down.
  void _disposeResources() {
    log.info('AppLifecycleManager: Disposing resources');

    // Dispose all other services through AppLifecycle
    AppLifecycle.instance.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show splash screen until core initialization is complete
    // OR while post-authentication initialization is in progress
    if (!AppLifecycle.instance.isCoreInitialized ||
        AppLifecycle.instance.isPostAuthInitializing) {
      return const MaterialApp(home: SplashScreen());
    }

    // Show the actual app content once all necessary initialization is done
    return widget.child;
  }
}
