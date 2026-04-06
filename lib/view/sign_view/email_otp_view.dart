import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

import '../../core/utils/validators.dart';
import '../../service_class/otp_service.dart';
import '../../shared_preference/shared_preference.dart';
import '../../theme_colors/colors.dart';

class EmailOtpView extends StatefulWidget {
  final String email;
  final String page;
  const EmailOtpView({super.key, required this.email, required this.page});

  @override
  State<EmailOtpView> createState() => _EmailOtpViewState();
}

class _EmailOtpViewState extends State<EmailOtpView> {
  String? _message;
  String? _error;
  int _secondsRemaining = 120;
  Timer? timer;
  bool _isSend = false;

  void startTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();

        print("Time's up!");
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  late TextEditingController otpController;
  final _key = GlobalKey<FormState>();

  Future<void> otpApi(String otp) async {
    try {
      _message = await OtpService.otp(otp);
    } catch (e) {
      _error = e.toString();
    }
  }

  final defaultPinTheme = PinTheme(
    width: 60,
    height: 50,
    textStyle: TextStyle(fontSize: 20, color: Colors.black),
    decoration: BoxDecoration(
      border: Border.all(color: Themes.borderColor),
      borderRadius: BorderRadius.circular(8),
    ),
  );

  @override
  void initState() {
    startTimer();
    otpController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final minutes = _secondsRemaining ~/ 60;
    final seconds = _secondsRemaining % 60;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
            ),
          ),
          title: Center(child: Image.asset('assets/images/edsurance.png')),
          toolbarHeight: height * 0.15,
          backgroundColor: Colors.white,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              color: Themes.themeColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.0),
                bottomRight: Radius.circular(50.0),
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: height * 0.050),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Enter a Code',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                    children: [
                      TextSpan(
                        text:
                            'We sent a verification code to\n your email id (',
                      ),
                      TextSpan(
                        text: widget.email,
                        style: TextStyle(
                          color: Themes.themeColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ), // Change color here
                      TextSpan(text: ')'),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: height * 0.05,
                    left: width * 0.07,
                    right: width * 0.07,
                  ),
                  child: SizedBox(
                    height: 90,
                    width: width,
                    child: Pinput(
                      controller: otpController,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      length: 4,
                      defaultPinTheme: defaultPinTheme,
                      errorPinTheme: defaultPinTheme.copyWith(
                        decoration: defaultPinTheme.decoration!.copyWith(
                          border: Border.all(color: Colors.red),
                        ),
                      ),
                      validator: (value) {
                        return Validators.emailOtp(value, _error);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: width * 0.07,
                    right: width * 0.07,
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_key.currentState!.validate()) {
                        await otpApi(otpController.text);
                        // Check if widget is still in the tree
                        if (!context.mounted) return;
                        if (_message != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$_message'),
                              backgroundColor: Themes.themeColor,
                            ),
                          );
                          if (widget.page == 'signup') {
                            await UserPreferences.saveLoginState();
                            context.push('/basic');
                          } else {
                            context.push('/changePassword/${widget.email}');
                          }
                        } else if (_error != null) {
                          _key.currentState!.validate();
                          _error = null;
                        }
                      }
                    },
                    child: Text(
                      'Verify',
                      style: TextStyle(color: Colors.white, fontSize: 20.0),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      minimumSize: Size(width, height * 0.05),
                      backgroundColor: Colors.purple[900],
                    ),
                  ),
                ),
                _secondsRemaining == 0
                    ? GestureDetector(
                      onTap: () async {
                        setState(() {
                          _secondsRemaining = 1;
                          _isSend = true;
                        });
                        final message = await OtpService.ResendOtp(
                          widget.email,
                        );

                        setState(() {
                          _secondsRemaining = 120;
                          _isSend = false;
                        });
                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(message),
                            backgroundColor: Themes.themeColor,
                          ),
                        );
                        startTimer();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: height * 0.015),
                        child: Text(
                          'Resend Code',
                          style: TextStyle(
                            color: Themes.themeColor,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                            decorationThickness: 1.5, // underline thickness
                            height: 1.6,
                          ),
                        ),
                      ),
                    )
                    : _secondsRemaining == 0 || _isSend
                    ? Padding(
                      padding: EdgeInsets.only(top: height * 0.015),
                      child: Center(
                        child: SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    )
                    : Padding(
                      padding: EdgeInsets.only(top: height * 0.015),
                      child: Text(
                        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
