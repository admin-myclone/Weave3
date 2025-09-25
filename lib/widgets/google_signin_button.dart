import 'package:auth_user/auth_user.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pretty_logger/pretty_logger.dart';

class GoogleSignInButton extends StatefulWidget {
  final GoogleSignIn googleSignIn;

  const GoogleSignInButton({super.key, required this.googleSignIn});

  @override
  State<GoogleSignInButton> createState() => _GoogleSignInButtonState();
}

class _GoogleSignInButtonState extends State<GoogleSignInButton> {
  bool _isSigningIn = false;

  @override
  void initState() {
    super.initState();
    widget.googleSignIn.onCurrentUserChanged
        .listen((GoogleSignInAccount? account) {
      log.info('Google sign in account changed: $account');
    });
    widget.googleSignIn.signInSilently();
  }

  Future<void> _handleSignIn() async {
    if (_isSigningIn) return;
    setState(() {
      _isSigningIn = true;
    });
    try {
      final user = await AuthUser.instance.signInWithGoogle();
      if (user == null) {
        log.warning('Google sign-in returned null user');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Sign in failed')),
          );
        }
      }
    } catch (error) {
      log.severe('Sign in failed: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Sign in error: $error')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSigningIn = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isSigningIn
        ? const CircularProgressIndicator()
        : ElevatedButton(
            onPressed: _handleSignIn,
            child: const Text('Sign In with Google'),
          );
  }
}
