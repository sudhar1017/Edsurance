import 'package:edsurance_app/model_class/information_model_class.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/information_controller.dart';
import '../../controller/information_preserve_controller.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../service_class/information_service.dart';
import '../../theme_colors/colors.dart';

import '../../widgets/dropdown_dynamic_custom.dart';
import '../settings_view/razorpay.dart';

class SiblingInfoView extends StatefulWidget {
  const SiblingInfoView({super.key});

  @override
  State<SiblingInfoView> createState() => _SiblingInfoViewState();
}

class _SiblingInfoViewState extends State<SiblingInfoView> {
  late TextEditingController _dobController;
  late TextEditingController _ageController;
  late TextEditingController _nameController;

  String? boardValues;
  String? institutionName;
  String? classValues;
  String? sectionValues;
  String? genderValue;

  bool isInfo = false;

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

  Future<void> _pickDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.deepPurple, // header, selected date
              onPrimary: Colors.white, // text on selected date
              onSurface: Colors.black, // default text
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.deepPurple, // button text color
              ),
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: Colors.deepPurple[50],
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
        _ageController.text =
            picked.year == DateTime.now().year
                ? "0"
                : (DateTime.now().year - picked.year).toString();
      });
    }
  }

  @override
  void initState() {
    if (StudentProfile.isProfileLoaded) {
      _dobController = TextEditingController(
        text: StudentProfile.studentProfile!.siblingDateOfBirth,
      );
      _ageController = TextEditingController(
        text: StudentProfile.studentProfile!.siblingAge,
      );
      _nameController = TextEditingController(
        text: StudentProfile.studentProfile!.siblingFirstName,
      );
      classValues = StudentProfile.studentProfile!.siblingClass;
      sectionValues = StudentProfile.studentProfile!.siblingSection;
      boardValues = StudentProfile.studentProfile!.siblingBoardOfEducation;
      genderValue = StudentProfile.studentProfile!.siblingGender;
      institutionName = StudentProfile.studentProfile!.siblingInstitutionName;
    } else {
      _dobController = TextEditingController();
      _ageController = TextEditingController();
      _nameController = TextEditingController();
    }
    if (InfoPreserveController.isSibling) {
      _dobController = TextEditingController(
        text: InfoPreserveController.sibilingDateOfBirth,
      );
      _ageController = TextEditingController(
        text: InfoPreserveController.sibilingAge,
      );
      _nameController = TextEditingController(
        text: InfoPreserveController.sibilingFirstName,
      );
      classValues = InfoPreserveController.sibilingClass;
      sectionValues = InfoPreserveController.sibilingSection;
      boardValues = InfoPreserveController.sibilingBoardOfEducation;
      genderValue = InfoPreserveController.sibilingGender;
      institutionName = InfoPreserveController.sibilingInstitutionName;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final infoData = context.watch<InformationController>();
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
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
                            width: width * 0.9, // adjust based on progress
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
                    'Siblings Information',
                    style: TextStyle(
                      color: Themes.themeColor,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                    "Full Name",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                TextFormField(
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                  ],

                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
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
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // First Name Column
                      SizedBox(
                        width: width * 0.4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Date of Birth",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 4),
                            TextFormField(
                              controller: _dobController,

                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                  onPressed: _pickDateOfBirth,
                                  icon: Icon(Icons.calendar_month),
                                ),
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
                        width: width * 0.4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Age",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 4),
                            TextFormField(
                              controller: _ageController,
                              readOnly: true,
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
                  child: Text(
                    "Gender",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: DropdownButtonFormField<String>(
                    dropdownColor: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    value: genderValue,

                    items:
                        ['Male', 'Female', 'Others'].map((item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(item),
                          );
                        }).toList(),
                    onChanged: (value) {
                      setState(() {
                        genderValue = value;
                      });
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      hintText: "Select Gender",
                      hintStyle: TextStyle(color: Themes.borderColor),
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
                    icon: Icon(
                      Icons.arrow_drop_down,
                      color: Themes.borderColor,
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
                        width: width * 0.4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Class",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 8),
                            DropdownDynamicCustom(
                              item: infoData.classList,
                              selectedItem: classValues,
                              onchange: (value) {
                                setState(() {
                                  classValues = value;
                                });
                              },
                              hintText: 'Select Class',
                              searchText: 'Search Class',
                            ),
                          ],
                        ),
                      ),

                      // Last Name Column
                      SizedBox(
                        width: width * 0.4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Section",
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            SizedBox(height: 8),

                            DropdownDynamicCustom(
                              item: ['A', 'B', 'C', 'D'],
                              selectedItem: sectionValues,
                              onchange: (value) {
                                setState(() {
                                  sectionValues = value;
                                });
                              },
                              hintText: 'Select Section',
                              searchText: 'Search Section',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                    "Institution Name",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 4),
                DropdownDynamicCustom(
                  item: infoData.institutionList,
                  selectedItem: institutionName,
                  validator: Validators.validateInstitutionName,
                  onchange: (value) {
                    setState(() {
                      institutionName = value;
                    });
                  },
                  hintText: 'Select Institution',
                  searchText: 'Search Institution',
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                    "Board of Eduction",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(height: 4),
                DropdownDynamicCustom(
                  item: infoData.institutionBoardList,
                  selectedItem: boardValues,
                  validator: Validators.validateBoard,
                  onchange: (value) {
                    setState(() {
                      boardValues = value;
                    });
                  },
                  hintText: 'Select Board of Education',
                  searchText: 'Search Board of Education',
                ),
                Padding(
                  padding: EdgeInsets.only(top: height * 0.03),
                  child: ElevatedButton(
                    onPressed: () async {
                      await infoApi();
                      if (!context.mounted) return;
                      InfoPreserveController.isInstitute = false;
                      InfoPreserveController.isParent = false;
                      InfoPreserveController.isSibling = true;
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
                      }
                      if (StudentProfile.isProfileLoaded) {
                        context.push('/bottomNavigate?pageNo=${3}');
                      } else {
                        context.push('/bottomNavigate');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      minimumSize: Size(width, height * 0.06),
                      backgroundColor: Themes.themeColor,
                    ),
                    child: Text(
                      'Skip',
                      style: TextStyle(color: Colors.white, fontSize: 20.0),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Text('(OR)'),
                  ),
                ),

                // Mobile Number Field
                Padding(
                  padding: EdgeInsets.only(
                    top: height * 0.02,
                    bottom: height * 0.02,
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      InformationModel.toJson(
                        sibilingFirstName: _nameController.text,
                        sibilingDateOfBirth: _dobController.text,
                        sibilingAge: _ageController.text,
                        sibilingGender: genderValue,
                        sibilingClass: classValues,
                        sibilingSection: sectionValues,
                        sibilingInstitutionName: institutionName,
                        sibilingBoardOfEducation: boardValues,
                        classType: 'siblings',
                      );
                      InfoPreserveController.saveSibling(
                        name: _nameController.text,
                        dateOfBirth: _dobController.text,
                        age: _ageController.text,
                        gender: genderValue,
                        sibilingClasss: classValues,
                        section: sectionValues,
                        institutionName: institutionName,
                        boardOfEducation: boardValues,
                      );

                      await infoApi();
                      if (!context.mounted) return;
                      InfoPreserveController.isInstitute = false;
                      InfoPreserveController.isParent = false;
                      InfoPreserveController.isSibling = false;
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
                      }
                      if (StudentProfile.isProfileLoaded) {
                        context.go('/bottomNavigate?pageNo=${3}');
                      } else {
                        context.go('/bottomNavigate');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      minimumSize: Size(width, height * 0.06),
                      backgroundColor: Themes.themeColor,
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(color: Colors.white, fontSize: 20.0),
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
