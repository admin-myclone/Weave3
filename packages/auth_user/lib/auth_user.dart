import 'dart:async';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pretty_logger/pretty_logger.dart';

/// A class that manages authentication state and provides methods for sign-in/out
class AuthUser {
  /// Singleton instance of the auth user service
  static AuthUser? _instance;

  /// Get the singleton instance of the auth user service
  static AuthUser get instance {
    assert(_instance != null,
        'AuthUser not initialized. Call AuthUser.init() first.');
    return _instance!;
  }

  /// Initialize the singleton instance of the auth user service
  ///
  /// [onSignInSuccess]: Callback executed once when the user
  /// first becomes authenticated after initialization.
  static Future<void> init({required VoidCallback onSignInSuccess}) async {
    // Check if the service is already initialized
    assert(_instance == null, 'AuthUser: Already initialized');
    log.info('AuthUser: Initializing singleton instance');

    _instance = AuthUser._(onSignInSuccess: onSignInSuccess);
    await _instance!._initialize();

    log.info('AuthUser: Singleton instance initialized');
  }

  /// Disposes the singleton instance
  static void disposeInstance() {
    assert(_instance != null, 'AuthUser: Not initialized');
    _instance!._dispose();
    _instance = null;
    log.info('AuthUser: Singleton instance disposed');
  }

  late final GoogleSignIn _googleSignIn;
  late final FirebaseAuth _auth;
  late final StreamController<User?> _userStreamController;
  StreamSubscription? _authStateSubscription;
  StreamSubscription? _googleSignInSubscription;
  final VoidCallback _onSignInSuccessCallback;
  bool _signInSuccessCallbackCalled = false;

  /// Stream of user authentication state changes
  Stream<User?> get userStream =>
      _userStreamController.stream.asBroadcastStream();

  /// The current user, or null if not signed in
  User? get currentUser => _auth.currentUser;

  /// Get the GoogleSignIn instance
  GoogleSignIn get googleSignIn => _googleSignIn;

  /// Private constructor
  AuthUser._({required VoidCallback onSignInSuccess})
      : _onSignInSuccessCallback = onSignInSuccess;

  /// Initialize the auth user service
  Future<void> _initialize() async {
    log.info('AuthUser: Initializing');

    _googleSignIn = GoogleSignIn();
    _auth = FirebaseAuth.instance;
    _userStreamController = StreamController<User?>.broadcast();

    // Listen to Firebase auth state changes
    _authStateSubscription = _auth.authStateChanges().listen((User? user) {
      log.info(
          'AuthUser: Auth state changed: ${user != null ? 'User authenticated' : 'No user'}');
      _userStreamController.add(user);

      // Trigger the success callback *once* when the user first signs in
      if (user != null && !_signInSuccessCallbackCalled) {
        log.info(
            'AuthUser: First sign-in detected, invoking onSignInSuccess callback.');
        _signInSuccessCallbackCalled = true;
        _onSignInSuccessCallback();
      }
      // Reset flag if user signs out, allowing callback on next sign-in
      if (user == null) {
        _signInSuccessCallbackCalled = false;
      }
    });

    // Emit initial auth state immediately
    final currentUser = _auth.currentUser;
    _userStreamController.add(currentUser);
    log.info(
        'AuthUser: Initial auth state: ${currentUser != null ? 'User authenticated' : 'No user'}');

    // Listen to Google sign-in changes
    _googleSignInSubscription = _googleSignIn.onCurrentUserChanged
        .listen((GoogleSignInAccount? account) async {
      if (account != null) {
        await _signInWithGoogleAccount(account);
      }
    });

    // Try silent sign-in on initialization
    await _initSilentSignIn();
  }

  Future<void> _initSilentSignIn() async {
    try {
      log.info('AuthUser: Attempting silent sign-in');
      final account = await _googleSignIn.signInSilently();
      if (account != null) {
        log.info(
            'AuthUser: Silent sign-in successful with account: ${account.email}');
        await _signInWithGoogleAccount(account);
      } else {
        log.info('AuthUser: Silent sign-in returned no account');
      }
    } catch (e) {
      log.warning('AuthUser: Silent sign-in failed: $e');
    }
  }

  /// Sign in with Google
  Future<User?> signInWithGoogle() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) return null;

      return await _signInWithGoogleAccount(account);
    } catch (e) {
      log.severe('AuthUser: Google sign-in error: $e');
      return null;
    }
  }

  Future<User?> _signInWithGoogleAccount(GoogleSignInAccount account) async {
    try {
      final googleAuth = await account.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credentials
      final userCredential = await _auth.signInWithCredential(credential);
      return userCredential.user;
    } catch (e) {
      log.severe('AuthUser: Error signing in with Google account: $e');
      return null;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Get the current user's ID token
  Future<String?> getUserIdToken() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      return await user.getIdToken();
    } catch (e) {
      log.severe('AuthUser: Error getting ID token: $e');
      return null;
    }
  }

  /// Dispose of resources
  void _dispose() {
    log.info('AuthUser: Disposing');

    // Cancel all subscriptions
    _authStateSubscription?.cancel();
    _googleSignInSubscription?.cancel();

    // Close the stream controller
    _userStreamController.close();
  }
}
