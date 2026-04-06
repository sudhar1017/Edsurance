import 'package:another_flushbar/flushbar.dart';
import 'package:edsurance_app/service_class/help_center_service.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/validators.dart';
import '../../theme_colors/colors.dart';

class MentorSupport extends StatefulWidget {
  const MentorSupport({super.key});

  @override
  State<MentorSupport> createState() => _MentorSupportState();
}

class _MentorSupportState extends State<MentorSupport> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController numberController;
  late TextEditingController subjectController;

  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  //String? _selectedOption;
  late bool status;
  bool _isSubmitting = false;
  bool _submitted = false;

  @override
  void initState() {
    nameController = TextEditingController(text: UserPreferences.name);
    emailController = TextEditingController(text: UserPreferences.email);
    numberController = TextEditingController();
    subjectController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => context.pop()),
          title: const Text("Dedicated Mentor Support"),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.only(top: height * 0.02),
              child: Column(
                children: [
                  Center(
                    child: Text(
                      "How can we assist you?",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.025),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: const Text(
                        "Name",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      controller: nameController,
                      readOnly: true,
                      maxLines: 1,
                      decoration: InputDecoration(
                        hintText: "Enter your Name",
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.0125),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: RichText(
                        text: TextSpan(
                          text: 'Email ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: TextFormField(
                      autofillHints: const [AutofillHints.email],
                      controller: emailController,
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: (value) {
                        return Validators.validateEmail(value: value);
                      },
                      decoration: InputDecoration(
                        hintText: "Enter Your Email",
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.0125),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: RichText(
                        text: TextSpan(
                          text: 'Mobile Number ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: TextFormField(
                      autofillHints: const [AutofillHints.email],
                      controller: numberController,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      keyboardType: TextInputType.number,
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: Validators.validateNumber,
                      decoration: InputDecoration(
                        hintText: "Enter Your Number",
                        hintStyle: TextStyle(color: Themes.borderColor),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.0125),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: RichText(
                        text: TextSpan(
                          text: 'Subject ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: TextFormField(
                      controller: subjectController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '*Please Enter a Subject';
                        }
                        return null;
                      },
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,

                      inputFormatters: [
                        LengthLimitingTextInputFormatter(50),
                      ], // Dropdown doesn't use a controller directly in the same way as TextFormField. The value is managed by _selectedOption.
                      decoration: InputDecoration(
                        hintText: 'Enter a Subject',
                        hintStyle: TextStyle(color: Themes.borderColor),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.0125),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: RichText(
                        text: TextSpan(
                          text: 'Description ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: '*',
                              style: TextStyle(color: Colors.red, fontSize: 15),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: TextFormField(
                      controller: descriptionController,
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      inputFormatters: [LengthLimitingTextInputFormatter(250)],
                      maxLines: 5,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '*Description is Required';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Enter a Description Of Your Issue",
                        hintStyle: TextStyle(color: Themes.borderColor),
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10.0,
                      horizontal: 10.0,
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          context.push(
                            '/supportTicket/${emailController.text}',
                          );
                        },
                        child: Text(
                          'Track Ticket',
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.blue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.02),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: ElevatedButton(
                      onPressed:
                          _isSubmitting
                              ? null
                              : () async {
                                setState(() {
                                  _submitted = true;
                                });
                                if (_formKey.currentState!.validate()) {
                                  setState(() {
                                    _submitted = false;
                                    _isSubmitting = true;
                                  });

                                  status = await HelpCentreService.postTickets(
                                    nameController.text,
                                    emailController.text,
                                    numberController.text,
                                    subjectController
                                        .text, // Use the selected dropdown value for subject
                                    descriptionController.text,
                                    'support',
                                  );
                                  if (status) {
                                    Flushbar(
                                      icon: Icon(
                                        Icons.check_circle_outline,
                                        color: Colors.white,
                                        size: 32,
                                      ),
                                      title: "Success",
                                      message: "Ticket Raised Sucessfully",
                                      backgroundColor: Themes.themeColor,
                                      duration: const Duration(seconds: 2),
                                      flushbarPosition: FlushbarPosition.TOP,
                                      margin: const EdgeInsets.all(8),
                                      borderRadius: BorderRadius.circular(10),
                                    ).show(context);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Please Fill The Profile Information And Submit',
                                        ),
                                        backgroundColor: Themes.themeColor,
                                      ),
                                    );
                                  }
                                  subjectController.clear();
                                  descriptionController.clear();
                                  await Future.delayed(Duration(seconds: 1));
                                  setState(() {
                                    _isSubmitting = false;
                                  });
                                }
                              },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(
                          double.infinity,
                          50,
                        ), // Make button width match parent
                        backgroundColor: Themes.themeColor, // Set button color
                      ),
                      child: const Text(
                        "Submit",
                        style: TextStyle(fontSize: 18, color: Colors.white),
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
