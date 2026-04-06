import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/validators.dart';
import '../../service_class/sign_serevice.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/textfield_custom.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  late TextEditingController emailController;
  bool _message = false;
  String? _error;
  bool isLoading = false;
  final _key = GlobalKey<FormState>();
  Future<void> signInApi(String email) async {
    setState(() {
      isLoading = true;
    });
    try {
      _message = await SignService.forgetPassword(email);
    } catch (e) {
      _error = e.toString();
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    emailController = TextEditingController();
    emailController.addListener(() {
      if (_error != null) {
        setState(() {
          _error = null;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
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
                  padding: EdgeInsets.only(top: height * 0.020),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: width * 0.08,
                    right: width * 0.08,
                    top: height * 0.06,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Text('Email', style: TextStyle(fontSize: 15)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: TextFieldCustom(
                          text: 'Email',
                          controller: emailController,
                          validator: (value) {
                            return Validators.validateEmail(
                              value: value,
                              error: _error,
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: height * 0.05),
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
                                    if (_key.currentState!.validate()) {
                                      await signInApi(emailController.text);

                                      if (!context.mounted) return;
                                      if (_message) {
                                        context.push(
                                          '/email/${emailController.text}/forget',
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
                                    'Done',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20.0,
                                    ),
                                  ),
                                ),
                      ),
                    ],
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
