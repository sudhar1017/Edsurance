import 'package:edsurance_app/service_class/sign_serevice.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/theme_colors/colors.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../auth/firebase_googlesignin.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../model_class/signup_model.dart';
import '../../service_class/google_signin_service.dart';

import '../../widgets/textfield_custom.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _numberController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  final _key = GlobalKey<FormState>();
  String? _message;
  String? _error;
  bool _obscureText1 = true;
  bool isLoading = false;
  bool _obscureText2 = true;
  bool _isCheck = false;
  String? _isGoogleSignIn;
  bool _isGoogle = false;
  bool _submitted = false;

  @override
  void initState() {
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _numberController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _emailController.addListener(() {
      if (_error != null) {
        setState(() {
          _error = null;
        });
      }
    });

    super.initState();
  }

  Future<void> signUpApi(SignUpModel signUpModel) async {
    setState(() {
      isLoading = true;
    });
    try {
      _message = await SignService.signUp(signUpModel);
    } catch (e) {
      _error = e.toString();
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> googleSignIn(String name, String email) async {
    setState(() {
      _isGoogle = true;
    });
    try {
      _isGoogleSignIn = await GoogleSignInApi.signIn(name, email);
      print('$_isGoogleSignIn       ...............googlesignin');
      final firstName = name.split(' ');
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
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _numberController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
              top: 2,
            ),
            child: Form(
              key: _key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'First Name ',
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
                  TextFieldCustom(
                    text: 'Enter Your First Name',
                    controller: _firstNameController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                      LengthLimitingTextInputFormatter(50),
                    ],
                    autovalidateMode:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                    validator: (value) {
                      return Validators.validateFirstName(value);
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: Text('Last Name', style: TextStyle(fontSize: 15)),
                  ),
                  TextFieldCustom(
                    text: 'Enter Your Last Name ',
                    controller: _lastNameController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                      LengthLimitingTextInputFormatter(15),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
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
                  TextFieldCustom(
                    text: 'Enter Your Email',
                    controller: _emailController,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'WhatsApp Number ',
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
                  TextFieldCustom(
                    text: 'Enter Your WhatsApp Number ',
                    type: TextInputType.number,
                    controller: _numberController,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    autovalidateMode:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                    validator: (value) {
                      return Validators.validatePhoneNumber(value);
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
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
                  TextFieldCustom(
                    text: 'Create Password',
                    controller: _passwordController,
                    autovalidateMode:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                    obscureText: _obscureText1,
                    onPressed: () {
                      setState(() {
                        _obscureText1 = !_obscureText1;
                      });
                    },

                    validator: (value) {
                      return Validators.validatePassword(value);
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Confirm Password ',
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
                  TextFieldCustom(
                    text: 'Confirm Password',
                    controller: _confirmPasswordController,
                    obscureText: _obscureText2,
                    autovalidateMode:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                    onPressed: () {
                      setState(() {
                        _obscureText2 = !_obscureText2;
                      });
                    },

                    validator: (value) {
                      return Validators.validateConfirmPassword(
                        value,
                        _passwordController.text,
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Checkbox(
                          value: _isCheck,
                          side: BorderSide(
                            color:
                                (!_isCheck && _submitted)
                                    ? Colors.red
                                    : Colors.grey,
                            width: 2,
                          ),
                          onChanged: (value) {
                            setState(() {
                              _isCheck = value!;
                            });
                          },
                        ),
                        Flexible(
                          child: Text.rich(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            TextSpan(
                              text: 'I have read & agree to the ',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Terms & conditions',
                                  style: TextStyle(
                                    color: Colors.blue, // Blue text
                                    decoration:
                                        TextDecoration.underline, // Underline
                                    decorationColor:
                                        Colors
                                            .blue, // Ensure underline is also blue
                                  ),
                                  recognizer:
                                      TapGestureRecognizer()
                                        ..onTap = () async {
                                          final url =
                                              'https://edsurance.in/termscondition.html';
                                          if (kDebugMode) {
                                            print(
                                              await canLaunchUrlString(url),
                                            );
                                          }
                                          if (await canLaunchUrlString(url)) {
                                            bool launched =
                                                await launchUrlString(
                                                  url,
                                                  mode:
                                                      LaunchMode
                                                          .externalApplication,
                                                );
                                            if (!launched) {
                                              await launchUrlString(
                                                url,
                                                mode: LaunchMode.inAppWebView,
                                              );
                                            }
                                          } else {
                                            if (!context.mounted) return;
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Could not open the link',
                                                ),
                                              ),
                                            );
                                          }
                                        },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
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
                                });

                                if (_key.currentState!.validate() && _isCheck) {
                                  StudentProfile.fetchNumber(
                                    number: _numberController.text,
                                  );
                                  SignUpModel signUpModel = SignUpModel(
                                    firstName: _firstNameController.text.trim(),
                                    lastName: _lastNameController.text.trim(),
                                    email: _emailController.text.trim(),
                                    number: _numberController.text.trim(),
                                    password: _passwordController.text.trim(),
                                    confirmPassword:
                                        _confirmPasswordController.text.trim(),
                                    disclaimer: _isCheck,
                                  );

                                  await signUpApi(signUpModel);
                                  StudentProfile.fetchName(
                                    name: _firstNameController.text.trim(),
                                    last: _lastNameController.text.trim(),
                                  );

                                  if (!context.mounted) return;
                                  if (_message != null) {
                                    await UserPreferences.saveUserName(
                                      userName:
                                          _firstNameController.text.trim(),
                                      userEmail: _emailController.text.trim(),
                                    );
                                    await UserPreferences.phoneNumber(
                                      _numberController.text,
                                    );
                                    context.push(
                                      '/email/${_emailController.text}/signup',
                                    );
                                  } else if (_error != null) {
                                    _key.currentState!.validate();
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
                                'Sign Up',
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
                                    'Sign in with Google successful',
                                  ),
                                  backgroundColor: Themes.themeColor,
                                ),
                              );
                              context.push(
                                '/basic?email=${user!.email}&from=google',
                              );
                            } else if (_isGoogleSignIn!.isNotEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(_isGoogleSignIn!),
                                  backgroundColor: Themes.themeColor,
                                ),
                              );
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
                      padding: EdgeInsets.only(
                        top: 10.0,
                        bottom: height * 0.01,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Already have an account?'),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: GestureDetector(
                              onTap: () {
                                context.push('/signIn');
                              },
                              child: Text(
                                'Sign In',
                                style: TextStyle(color: Colors.blue),
                              ),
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
