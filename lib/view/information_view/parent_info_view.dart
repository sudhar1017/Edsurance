import 'package:edsurance_app/model_class/information_model_class.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../controller/information_preserve_controller.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../service_class/information_service.dart';
import '../../shared_preference/shared_preference.dart';
import '../../theme_colors/colors.dart';

class ParentInfoView extends StatefulWidget {
  const ParentInfoView({super.key});

  @override
  State<ParentInfoView> createState() => _ParentInfoViewState();
}

class _ParentInfoViewState extends State<ParentInfoView> {
  late TextEditingController fFirstNameController;
  late TextEditingController fLastNameController;
  late TextEditingController mFirstNameController;
  late TextEditingController mLastNameController;
  late TextEditingController fMobileController;
  late TextEditingController mMobileController;
  late TextEditingController siblingController;
  bool isInfo = false;
  bool _submitted = false;
  final _key = GlobalKey<FormState>();

  Future<void> infoApi() async {
    try {
      if (StudentProfile.isProfileLoaded) {
        isInfo = await InformationService.updateInformation();
      } else {
        isInfo = await InformationService.information();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  @override
  void initState() {
    if (StudentProfile.isProfileLoaded) {
      fFirstNameController = TextEditingController(
        text: StudentProfile.studentProfile!.fatherFirstName,
      );
      fLastNameController = TextEditingController(
        text: StudentProfile.studentProfile!.fatherLastName,
      );
      mFirstNameController = TextEditingController(
        text: StudentProfile.studentProfile!.motherFirstName,
      );
      mLastNameController = TextEditingController(
        text: StudentProfile.studentProfile!.motherLastName,
      );
      fMobileController = TextEditingController(
        text: StudentProfile.studentProfile!.fatherMobileNumber,
      );
      mMobileController = TextEditingController(
        text: StudentProfile.studentProfile!.motherPhoneNumber,
      );
      siblingController = TextEditingController(
        text: StudentProfile.studentProfile!.numberOfSiblings,
      );
    } else {
      fFirstNameController = TextEditingController();
      fLastNameController = TextEditingController();
      mFirstNameController = TextEditingController();
      mLastNameController = TextEditingController();
      fMobileController = TextEditingController();
      mMobileController = TextEditingController();
      siblingController = TextEditingController(text: '0');
    }
    if (InfoPreserveController.isParent) {
      fFirstNameController = TextEditingController(
        text: InfoPreserveController.fatherFirstName,
      );
      fLastNameController = TextEditingController(
        text: InfoPreserveController.fatherLastName,
      );
      mFirstNameController = TextEditingController(
        text: InfoPreserveController.motherFirstName,
      );
      mLastNameController = TextEditingController(
        text: InfoPreserveController.motherLastName,
      );
      fMobileController = TextEditingController(
        text: InfoPreserveController.fatherMobileNumber,
      );
      mMobileController = TextEditingController(
        text: InfoPreserveController.motherPhoneNumber,
      );
      siblingController = TextEditingController(
        text: InfoPreserveController.numberOfSibilings,
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Form(
              key: _key,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () {
                          context.pop();
                        },
                        icon: Icon(Icons.arrow_back_rounded),
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            Container(height: 4, color: Colors.grey[300]),
                            Container(
                              height: 4,
                              width: width * 0.55, // adjust based on progress
                              color: Themes.themeColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Parent Information',
                      style: TextStyle(
                        color: Themes.themeColor,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // First Name Column
                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Father First Name ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '*',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: fFirstNameController,
                                keyboardType: TextInputType.name,
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: (values) {
                                  if (values == null || values.trim().isEmpty) {
                                    return '*First Name is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z ]+$',
                                  ).hasMatch(values.trim())) {
                                    return '*Name Contain Only Letters';
                                  }
                                  return null;
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'),
                                  ),
                                  LengthLimitingTextInputFormatter(50),
                                ],
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Last Name Column
                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Father Last Name ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '*',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: fLastNameController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'),
                                  ),
                                  LengthLimitingTextInputFormatter(15),
                                ],
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: (values) {
                                  if (values == null || values.trim().isEmpty) {
                                    return '*Last Name Is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z ]+$',
                                  ).hasMatch(values.trim())) {
                                    return '*Name Contain Only Letters';
                                  }
                                  return null;
                                },

                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Father Mobile Number ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: TextFormField(
                      keyboardType: TextInputType.phone,
                      controller: fMobileController,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: Validators.validateParentNumber,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // First Name Column
                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Mother First Name ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '*',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: mFirstNameController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'),
                                  ),
                                  LengthLimitingTextInputFormatter(50),
                                ],
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: (values) {
                                  if (values == null || values.trim().isEmpty) {
                                    return '*First Name Is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z ]+$',
                                  ).hasMatch(values.trim())) {
                                    return '*Name Contain Only Letters';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Last Name Column
                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Mother Last Name ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '*',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: mLastNameController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'),
                                  ),
                                  LengthLimitingTextInputFormatter(15),
                                ],
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: (values) {
                                  if (values == null || values.trim().isEmpty) {
                                    return '*Last Name Is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z ]+$',
                                  ).hasMatch(values.trim())) {
                                    return '*Name Contain Only Letters';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: Themes.borderColor,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Mother Mobile Number ',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: TextFormField(
                      keyboardType: TextInputType.phone,
                      controller: mMobileController,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: Validators.validateParentNumber,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: RichText(
                      text: TextSpan(
                        text: 'Number of Siblings',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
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
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: TextFormField(
                      controller: siblingController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(1),
                      ],
                      autovalidateMode:
                          _submitted
                              ? AutovalidateMode.onUserInteraction
                              : AutovalidateMode.disabled,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '*Siblings is Required';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Themes.borderColor),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.only(
                      top: height * 0.02,
                      bottom: width * 0.03,
                    ),
                    child: ElevatedButton(
                      onPressed: () async {
                        setState(() {
                          _submitted = true;
                        });
                        if (_key.currentState!.validate()) {
                          InformationModel.toJson(
                            fatherFirstName: fFirstNameController.text,
                            fatherLastName: fLastNameController.text,
                            motherFirstName: mFirstNameController.text,
                            motherLastName: mLastNameController.text,
                            fatherMobileNumber: fMobileController.text,
                            motherPhoneNumber: mMobileController.text,
                            numberOfSibilings: siblingController.text,
                            classType: 'parent',
                          );
                          print(InformationModel.data);
                          InfoPreserveController.saveParent(
                            firstName: fFirstNameController.text,
                            lastName: fLastNameController.text,
                            fatherNumber: fMobileController.text,
                            motherFirstnam: mFirstNameController.text,
                            motherLastNam: mLastNameController.text,
                            motherNumber: mMobileController.text,
                            Sibilings: siblingController.text,
                          );
                          await infoApi();
                          if (!context.mounted) return;
                          InfoPreserveController.isInstitute = false;
                          InfoPreserveController.isParent = false;
                          await UserPreferences.saveBasicState();
                          if (isInfo) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  StudentProfile.isProfileLoaded
                                      ? 'Profile updated successfully'
                                      : 'successfully registered',
                                ),
                                backgroundColor: Themes.themeColor,
                              ),
                            );
                            if (StudentProfile.isProfileLoaded) {
                              context.go('/bottomNavigate?pageNo=${3}');
                            } else {
                              context.go('/subscriptionPlan');
                              //context.go('/bottomNavigate');
                            }
                          }
                        }
                      },
                      child: Text(
                        'Continue',
                        style: TextStyle(color: Colors.white, fontSize: 20.0),
                      ),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        minimumSize: Size(width, height * 0.06),
                        backgroundColor: Themes.themeColor,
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
