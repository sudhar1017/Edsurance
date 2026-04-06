import 'package:edsurance_app/service_class/sign_serevice.dart';
import 'package:edsurance_app/theme_colors/colors.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../auth/firebase_googlesignin.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../service_class/google_signin_service.dart';
import '../../shared_preference/shared_preference.dart';

import '../../widgets/textfield_custom.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  final key = GlobalKey<FormState>();
  bool obscureText = true;
  bool isVerify = false;
  bool isLoading = false;
  bool _isGoogle = false;
  bool _submitted = false;
  String? _isGoogleSignIn;
  String? _error;
  String? _passwordError;
  Future<void> signInApi(String email, String password) async {
    setState(() {
      isLoading = true;
    });
    try {
      isVerify = await SignService.signIn(email, password);
    } catch (e) {
      if (e.toString().contains('not')) {
        _error = e.toString();
      } else {
        _passwordError = e.toString();
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    emailController.addListener(() {
      if (_error != null) {
        setState(() {
          _error = null;
        });
      }
    });
    passwordController.addListener(() {
      if (_error != null) {
        setState(() {
          _error = null;
        });
      }
    });
    super.initState();
  }

  Future<void> googleSignIn(String name, String email) async {
    setState(() {
      _isGoogle = true;
    });
    try {
      _isGoogleSignIn = await GoogleSignInApi.signIn(name, email);
      print('$_isGoogleSignIn       ...............googlesignin');
      await UserPreferences.saveUserName(userName: name, userEmail: email);
      final firstName = name.split(' ');
      await UserPreferences.saveUserName(
        userName: firstName[0],
        userEmail: email,
      );
      StudentProfile.fetchName(name: firstName[0], last: firstName[1]);
    } catch (e) {
      if (kDebugMode) {
        print("otp failed........${e.toString()}");
      }
    } finally {
      setState(() {
        _isGoogle = false;
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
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
          child: Padding(
            padding: EdgeInsets.only(
              left: width * 0.08,
              right: width * 0.08,
              top: height * 0.06,
            ),
            child: Form(
              key: key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Email ',
                        style: TextStyle(fontSize: 15, color: Colors.black),
                        children: [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: Colors.red, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: TextFieldCustom(
                      text: 'Email ',
                      controller: emailController,
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: (value) {
                        return Validators.validateEmail(
                          value: value,
                          error: _error,
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Password ',
                        style: TextStyle(fontSize: 15, color: Colors.black),
                        children: [
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: Colors.red, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: TextFieldCustom(
                      text: 'Password',
                      controller: passwordController,
                      obscureText: obscureText,
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                      validator: (value) {
                        return Validators.validatePassword(
                          value,
                          error: _passwordError,
                        );
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          context.push('/forgetPassword');
                        },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child:
                        isLoading
                            ? Center(
                              child: SizedBox(
                                height: 15,
                                width: 15,
                                child: CircularProgressIndicator(),
                              ),
                            )
                            : ElevatedButton(
                              onPressed: () async {
                                setState(() {
                                  _submitted = true;
                                  _error = null;
                                  _passwordError = null;
                                });
                                if (key.currentState!.validate()) {
                                  await signInApi(
                                    emailController.text.trim(),
                                    passwordController.text.trim(),
                                  );
                                  // Check if widget is still in the tree
                                  if (!context.mounted) return;
                                  if (isVerify) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${emailController.text} successfully logged in',
                                        ),
                                        backgroundColor: Themes.themeColor,
                                      ),
                                    );
                                    isVerify = false;
                                    await UserPreferences.saveLoginState();
                                    await UserPreferences.saveBasicState();
                                    context.go('/bottomNavigate');
                                  } else if (_error != null) {
                                    key.currentState!.validate();
                                  }
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                minimumSize: Size(width, height * 0.05),
                                backgroundColor: Colors.purple[900],
                              ),
                              child: Text(
                                'Sign In',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                ),
                              ),
                            ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      children: [
                        Container(
                          height: 1, // thickness
                          color: Colors.black, // line color
                          width: width * 0.38, // full width
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5.0),
                          child: Text('Or'),
                        ),
                        Container(
                          height: 1, // thickness
                          color: Colors.black, // line color
                          width: width * 0.38, // full width
                        ),
                      ],
                    ),
                  ),
                  _isGoogle
                      ? Padding(
                        padding: const EdgeInsets.only(top: 15.0),
                        child: Center(
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      )
                      : Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: GestureDetector(
                          onTap: () async {
                            final user =
                                await GoogleSignInProvider.signInWithGoogle();
                            if (user != null) {
                              print('signin..............');
                              await googleSignIn(
                                user.displayName!,
                                user.email!,
                              );
                            }

                            // // Check if widget is still in the tree
                            // if (!context.mounted) return;
                            if (_isGoogleSignIn!.isEmpty) {
                              await UserPreferences.saveLoginState();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${user!.email} successfully logIn',
                                  ),
                                  backgroundColor: Themes.themeColor,
                                ),
                              );
                              context.push('/basic?email=${user.email}');
                            } else if (_isGoogleSignIn!.isNotEmpty) {
                              await UserPreferences.saveLoginState();
                              await UserPreferences.saveBasicState();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${user!.email} successfully logIn',
                                  ),
                                  backgroundColor: Themes.themeColor,
                                ),
                              );
                              context.go('/bottomNavigate');
                            }
                          },
                          child: Container(
                            height: height * 0.045,
                            width: width,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(left: width * 0.05),
                                  child: Image.asset(
                                    'assets/images/google.jpeg',
                                    height: height * 0.025,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: width * 0.1),
                                  child: Text(
                                    'Sign In with Google',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 15.0),
                      child: Row(
                        mainAxisSize:
                            MainAxisSize
                                .min, // ensures row doesn't take full width
                        children: [
                          Text('Don\'t have an account?'),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              context.push('/signup');
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
