import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInAuth {
  static late String name;
  static late String email;
  static final GoogleSignIn googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  static Future<void> handleSignIn(BuildContext context) async {
    try {
      // Force sign out to show the popup every time
      await googleSignIn.signOut();

      final account = await googleSignIn.signIn();
      if (account == null) {
        // 👇 This handles real-device silent cancellation
        print('⚠️ Google Sign-In cancelled or silently failed');
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Google Sign-In was cancelled')));
        return;
      } else {
        if (kDebugMode) {
          print('Name: ${account.displayName}');
          name = account.displayName!;
        }
        if (kDebugMode) {
          print('Email: ${account.email}');
          email = account.email;
        }
        if (kDebugMode) {
          print('Photo URL: ${account.photoUrl}');
        }
        if (kDebugMode) {
          print('ID: ${account.id}');
        }
        if (kDebugMode) {
          print('User cancelled the sign-in');
        }
      }
    } catch (error) {
      if (kDebugMode) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Google Sign-In error: $error')));
      }
    }
  }
}
