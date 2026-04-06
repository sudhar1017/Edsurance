import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared_preference/shared_preference.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _checkLoginStatusAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2)); // splash delay
    final isLoggedIn = await UserPreferences.checkLoginStatus();
    final isBasic = await UserPreferences.checkBasicStatus();

    if (isLoggedIn) {
      if (isBasic) {
        context.go('/bottomNavigate');
      } else {
        context.go('/basic');
      }
    } else {
      context.go('/signIn');
    }
  }

  @override
  void initState() {
    _checkLoginStatusAndNavigate();
    super.initState();
  }

  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Image.asset(
        'assets/images/splash.png',
        height: height,
        width: width,
      ),
    );
  }
}
