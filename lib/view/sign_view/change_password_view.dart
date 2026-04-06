import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/change_password_controller.dart';
import '../../core/utils/validators.dart';
import '../../model_class/change_password_model.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/textfield_custom.dart';

class ChangePasswordView extends StatefulWidget {
  final String email;
  const ChangePasswordView({super.key, required this.email});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  bool _obscureText1 = true;
  bool _obscureText2 = true;
  final _key = GlobalKey<FormState>();

  @override
  void initState() {
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final changeController = context.watch<ChangePasswordController>();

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
          child: Padding(
            padding: EdgeInsets.only(left: width * 0.08, right: width * 0.08),
            child: Form(
              key: _key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.020),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Change Password',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Text('New Password', style: TextStyle(fontSize: 15)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: TextFieldCustom(
                      text: 'Password',
                      controller: _passwordController,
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
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 25.0),
                    child: Text(
                      'Confirm Password',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: TextFieldCustom(
                      text: 'Confirm Password',
                      controller: _confirmPasswordController,
                      obscureText: _obscureText2,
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
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.05),
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_key.currentState!.validate()) {
                          ChangePasswordModel changePasswordModel =
                              ChangePasswordModel(
                                email: widget.email,
                                newPassword: _passwordController.text,
                                confirmPassword:
                                    _confirmPasswordController.text,
                              );
                          await context
                              .read<ChangePasswordController>()
                              .changePassword(changePasswordModel);

                          if (changeController.message != null) {
                            context.push(
                              '/passwordSuccess/${changeController.message}',
                            );
                          } else if (changeController.error != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${changeController.error}'),
                                backgroundColor: Themes.themeColor,
                              ),
                            );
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
                        style: TextStyle(color: Colors.white, fontSize: 20.0),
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
