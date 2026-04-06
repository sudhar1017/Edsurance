import 'package:another_flushbar/flushbar.dart';
import 'package:edsurance_app/service_class/help_center_service.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/validators.dart';
import '../../theme_colors/colors.dart';

class HelpCenter extends StatefulWidget {
  const HelpCenter({super.key});

  @override
  State<HelpCenter> createState() => _HelpCenterState();
}

class _HelpCenterState extends State<HelpCenter> {
  late TextEditingController nameController;
  late TextEditingController emailController;

  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? _selectedOption;
  late bool status;
  bool _isSubmitting = false;
  bool _submitted = false;
  final List<String> _dropdownOptions = [
    'Technical Problem',
    'Course Related issue',
    'Others',
  ];

  @override
  void initState() {
    nameController = TextEditingController(text: UserPreferences.name);
    emailController = TextEditingController(text: UserPreferences.email);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    // final name = context.watch<InformationController>().name;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => context.pop()),
          title: const Text("Help Center"),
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
                        hintText: "Enter your Email",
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
                    child: DropdownButtonFormField<String>(
                      dropdownColor: Colors.white,
                      // controller: subjectController, // Dropdown doesn't use a controller directly in the same way as TextFormField. The value is managed by _selectedOption.
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            // 👈 reduce this to make the border thinner
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(),
                      ),
                      hint: const Text(
                        'Select an option',
                        style: TextStyle(color: Themes.borderColor),
                      ),

                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '*Select a Subject';
                        }
                        return null;
                      },
                      value: _selectedOption,
                      items:
                          _dropdownOptions.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedOption = newValue;
                        });
                      },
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
                        hintText: "Enter a description of your issue",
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
                          context.push('/ticket/${emailController.text}');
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

                  SizedBox(height: height * 0.0375),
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
                                    null,
                                    _selectedOption ??
                                        "", // Use the selected dropdown value for subject
                                    descriptionController.text,
                                    'help',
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

                                  descriptionController.clear();
                                  await Future.delayed(Duration(seconds: 1));
                                  setState(() {
                                    _selectedOption = null;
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
