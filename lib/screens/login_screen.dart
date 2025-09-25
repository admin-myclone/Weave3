import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:leveled_logger/leveled_logger.dart';
import 'package:weave3/widgets/google_signin_button.dart';

class LoginScreen extends StatelessWidget {
  static final log = Logger('LoginScreen');
  final GoogleSignIn googleSignIn;

  const LoginScreen({super.key, required this.googleSignIn});

  @override
  Widget build(BuildContext context) {
    log.info('Login screen');
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Expanded(
            child: Center(
              child: Text(
                'weave',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(64.0),
            child: GoogleSignInButton(googleSignIn: googleSignIn),
          ),
        ],
      ),
    );
  }
}
