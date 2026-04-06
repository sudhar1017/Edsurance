import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../theme_colors/colors.dart';

class PasswordSuccessful extends StatefulWidget {
  final String message;
  const PasswordSuccessful({super.key, required this.message});

  @override
  State<PasswordSuccessful> createState() => _PasswordSuccessfulState();
}

class _PasswordSuccessfulState extends State<PasswordSuccessful>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                'assets/animation/animation.json',
                controller: _controller,
                onLoaded: (composition) {
                  _controller
                    ..duration = composition.duration
                    ..forward();
                },
                height: height * 0.6,
                width: width * 0.9,
              ),
              Padding(
                padding: EdgeInsets.only(
                  top: height * 0.001,
                  bottom: height * 0.03,
                ),
                child: Text(
                  'Password Changed\nSuccessfully! ',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(
                height: height * 0.06, // Increased height
                width: width * 0.6, // Increased width
                child: ElevatedButton(
                  onPressed: () {
                    context.push('/signIn');
                  },
                  child: Text(
                    'Sign in',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Themes.themeColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
