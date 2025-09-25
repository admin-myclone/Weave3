import 'dart:async';

import 'package:auth_user/auth_user.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/screens/main_page/main_page.dart' as portal;
import 'package:weave3/config/app_config.dart';
import 'package:weave3/lifecycle/app_lifecycle_manager.dart';
import 'package:weave3/screens/login_screen.dart';
import 'package:weave3/screens/telemetry_screen.dart';

/// The entry point of the application.
///
/// Initializes necessary services and runs the main app widget.
Future<void> main() async {
  // Ensure Flutter is bound to the widgets layer.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the logger with appropriate level based on flavor
  final appConfig = AppConfig.instance;
  PrettyLogger.instance.level =
      appConfig.enableLogging ? Level.info : Level.warning;

  // Initialize leveled_logger
  LeveledLogger.init();

  // Create console sink for terminal output (auto-registers with LogManager)
  ConsoleSink();

  // Set specific loggers to debug level
  // Or set from the UI

  log.info('Starting Weave3 with flavor: ${appConfig.flavor}');
  log.info('App config: $appConfig');

  // Services will be initialized by AppLifecycleManager
  log.info('Main: App initialization delegated to AppLifecycleManager');

  // Run the app.
  runApp(const ProviderScope(child: AppLifecycleManager(child: Weave3())));
}

/// The main app widget.
///
/// Uses Riverpod for state management and handles user authentication state.
class Weave3 extends ConsumerWidget {
  const Weave3({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      // Define the app's theme.
      title: AppConfig.instance.appName,
      theme: ThemeData(
        useMaterial3: true,
        dividerColor: Colors.transparent,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: _buildAuthenticatedContent(),
      // Define named routes for navigation
      routes: {
        TelemetryScreen.routeName: (context) => const TelemetryScreen(),
      },
    );
  }

  Widget _buildAuthenticatedContent() {
    return StreamBuilder<firebase_auth.User?>(
      stream: AuthUser.instance.userStream,
      initialData: AuthUser.instance.currentUser,
      builder: (context, snapshot) {
        // Log the current state for debugging
        log.info('Main: SB state - State: ${snapshot.connectionState}');
        log.info('Main: SB state - HasData: ${snapshot.hasData}');

        // Handle error state
        if (snapshot.hasError) {
          log.warning('Main: Auth stream error: ${snapshot.error}');
          return ErrorWidget(snapshot.error!);
        }

        final user = snapshot.data;
        log.info(
            'Main: Auth state determined - ${user != null ? 'User authenticated' : 'No user'}');

        // Show login screen or home screen based on authentication state
        return (user == null)
            ? LoginScreen(googleSignIn: AuthUser.instance.googleSignIn)
            : const portal.MainPage();
      },
    );
  }
}
