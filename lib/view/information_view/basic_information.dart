import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/theme_colors/colors.dart';
import 'package:edsurance_app/widgets/dropdown_above.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/information_controller.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../model_class/information_model_class.dart';
import '../../widgets/dropdown_custom.dart';

class BasicInformation extends StatefulWidget {
  final String? signUpFrom;

  const BasicInformation({super.key, this.signUpFrom});

  @override
  State<BasicInformation> createState() => _BasicInformationState();
}

class _BasicInformationState extends State<BasicInformation> {
  late TextEditingController dobController;
  late TextEditingController ageController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController addressController;
  late TextEditingController numberController;

  String? genderValues;
  String? countryValues;
  String? stateValues;
  String? districtValues;
  String? cityValues;
  bool _submitted = false;
  bool _isDataProcessed = false;
  String? countryId;
  String? stateId;
  String? districtId;
  String? cityId;

  final _key = GlobalKey<FormState>();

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
        dobController.text = "${picked.day}/${picked.month}/${picked.year}";
        ageController.text =
            picked.year == DateTime.now().year
                ? "0"
                : (DateTime.now().year - picked.year).toString();
      });
    }
  }

  Future<void> fetchData() async {
    if (countryValues != null) {
      await context.read<InformationController>().fetchState(countryValues!);
    }
    if (stateValues != null) {
      await context.read<InformationController>().fetchDistrict(stateValues!);
    }
    if (districtValues != null) {
      await context.read<InformationController>().fetchCity(districtValues!);
    }
  }

  @override
  void initState() {
    super.initState();

    // Initialize controllers based on profile availability
    if (StudentProfile.isProfileLoaded) {
      print('${StudentProfile.isProfileLoaded}.........isProfile');

      dobController = TextEditingController(
        text: StudentProfile.studentProfile!.dateOfBirth,
      );
      ageController = TextEditingController(
        text: StudentProfile.studentProfile!.age,
      );
      firstNameController = TextEditingController(
        text: StudentProfile.studentProfile!.studentName,
      );
      lastNameController = TextEditingController(
        text: StudentProfile.studentProfile!.studentLastName,
      );
      numberController = TextEditingController(
        text: StudentProfile.studentProfile!.phoneNumber,
      );
      addressController = TextEditingController(
        text: StudentProfile.studentProfile!.address ?? '',
      );

      countryValues = StudentProfile.studentProfile!.country;
      genderValues = StudentProfile.studentProfile!.gender;
      stateValues = StudentProfile.studentProfile!.state;
      districtValues = StudentProfile.studentProfile!.district;
      cityValues = StudentProfile.studentProfile!.city;

      print(countryValues);
      print(genderValues);
      print(stateValues);
      print(districtValues);
      print(cityValues);
    } else {
      dobController = TextEditingController();
      ageController = TextEditingController();
      firstNameController = TextEditingController(
        text: StudentProfile.firstName,
      );
      lastNameController = TextEditingController(text: StudentProfile.lastName);
      numberController =
          widget.signUpFrom != null
              ? TextEditingController()
              : TextEditingController(text: StudentProfile.number);
      addressController = TextEditingController();
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final infoData = context.read<InformationController>();

      await infoData.fetchInformation();
      await fetchData();

      if (StudentProfile.isProfileLoaded) {
        // Country
        final matchingCountries = infoData.countryList.where(
          (v) => v.name == countryValues,
        );
        final country =
            matchingCountries.isNotEmpty ? matchingCountries.first : null;
        if (country != null) countryId = country.id.toString();

        // State
        final matchingStates = infoData.stateList.where(
          (v) => v.name == stateValues,
        );
        final state = matchingStates.isNotEmpty ? matchingStates.first : null;
        if (state != null) stateId = state.id.toString();

        // District
        final matchingDistricts = infoData.districtList.where(
          (v) => v.name == districtValues,
        );
        final district =
            matchingDistricts.isNotEmpty ? matchingDistricts.first : null;
        if (district != null) districtId = district.id.toString();

        // City
        final matchingCities = infoData.cityList.where(
          (v) => v.name == cityValues,
        );
        final city = matchingCities.isNotEmpty ? matchingCities.first : null;
        if (city != null) cityId = city.id.toString();

        print(
          "✅ IDs mapped after fetch: $countryId, $stateId, $districtId, $cityId,$cityValues",
        );
      }

      setState(() {});
    });
  }

  @override
  void dispose() {
    dobController.dispose();
    ageController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    numberController.dispose();
    // countryController.dispose();

    super.dispose();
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
                              width: width * 0.2, // adjust based on progress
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
                      'Basic Information',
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
                                  text: 'First Name ',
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
                                controller: firstNameController,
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
                                    return '* First Name is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z ]+$',
                                  ).hasMatch(values.trim())) {
                                    return '*Name Contain Only Letters';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: 'Enter First Name',
                                  hintStyle: TextStyle(
                                    color: Themes.borderColor,
                                    fontSize: 13,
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
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Last Name",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: lastNameController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-Z\s]'),
                                  ),
                                  LengthLimitingTextInputFormatter(15),
                                ],
                                decoration: InputDecoration(
                                  hintText: 'Enter Last Name',
                                  hintStyle: TextStyle(
                                    color: Themes.borderColor,
                                    fontSize: 13,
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
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'WhatsApp Number ',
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
                                controller: numberController,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: Validators.validatePhoneNumber,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  hintText: 'Enter Number',
                                  hintStyle: TextStyle(
                                    color: Themes.borderColor,
                                    fontSize: 13,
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
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Gender",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 4),
                              DropdownCustom(
                                item1: ['Male', 'Female', 'Others'],
                                selectedItem: genderValues,
                                showSearchBox: false,
                                height2: 0.12,
                                onchange: (value) {
                                  setState(() {
                                    genderValues = value;
                                  });
                                },
                                hintText: 'Select Gender',
                                searchText: 'Search Gender',
                              ),
                            ],
                          ),
                        ),
                      ],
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
                              Text(
                                "Date of Birth",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: dobController,

                                decoration: InputDecoration(
                                  hintText: 'Select DOB',
                                  hintStyle: TextStyle(
                                    color: Themes.borderColor,
                                    fontSize: 13,
                                  ),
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
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Age",
                                style: TextStyle(fontWeight: FontWeight.w600),
                              ),
                              SizedBox(height: 4),
                              TextFormField(
                                controller: ageController,
                                keyboardType: TextInputType.number,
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
                      "Address",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: TextFormField(
                      maxLines: 2,
                      controller: addressController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(
                            r'[a-zA-Z0-9,\s]',
                          ), // letters, numbers, comma, spaces
                        ),
                        LengthLimitingTextInputFormatter(250),
                      ],
                      decoration: InputDecoration(
                        hintText: 'Enter Address',
                        hintStyle: TextStyle(
                          color: Themes.borderColor,
                          fontSize: 13,
                        ),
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
                    padding: EdgeInsets.only(top: height * 0.01),
                    child: Text(
                      "Country",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8),

                  DropdownCustom(
                    item: infoData.countryList,
                    selectedItem: countryValues,
                    onchange: (value) {
                      final id =
                          infoData.countryList
                              .where((values) => values.name == value)
                              .toList();
                      countryId = id[0].id.toString();

                      setState(() {
                        countryValues = value;
                        stateId = null;
                        districtId = null;
                        cityId = null;
                        stateValues = null;
                        districtValues = null;
                        cityValues = null;
                      });
                      context.read<InformationController>().fetchState(
                        countryValues!,
                      );
                    },
                    hintText: 'Select Country',
                    searchText: 'Search Country',
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: height * 0.01),
                    child: Text(
                      "State",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8),

                  DropdownCustom(
                    item: infoData.stateList,
                    selectedItem: stateValues,
                    onchange: (value) {
                      final id =
                          infoData.stateList
                              .where((values) => values.name == value)
                              .toList();
                      stateId = id[0].id.toString();

                      setState(() {
                        stateValues = value;
                        districtValues = null;
                        cityValues = null;
                        districtId = null;
                        cityId = null;
                      });
                      context.read<InformationController>().fetchDistrict(
                        stateValues!,
                      );
                    },
                    hintText: 'Select State',
                    searchText: 'Search State',
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: height * 0.01),
                    child: Text(
                      "District",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8),
                  DropdownAbove(
                    item: infoData.districtList,
                    selectedItem: districtValues,
                    onchange: (value) {
                      final id =
                          infoData.districtList
                              .where((values) => values.name == value)
                              .toList();
                      districtId = id[0].id.toString();

                      setState(() {
                        districtValues = value;
                        cityValues = null;
                        cityId = null;
                      });
                      context.read<InformationController>().fetchCity(
                        districtValues!,
                      );
                    },
                    hintText: 'Select District',
                    searchText: 'Search District',
                  ),

                  Padding(
                    padding: EdgeInsets.only(top: height * 0.01),
                    child: Text(
                      "City",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8),

                  DropdownAbove(
                    item: infoData.cityList,
                    selectedItem: cityValues,
                    onchange: (value) {
                      final id =
                          infoData.cityList
                              .where((values) => values.name == value)
                              .toList();
                      cityId = id[0].id.toString();

                      setState(() {
                        cityValues = value;
                      });
                    },
                    hintText: 'Select City',
                    searchText: 'Search City',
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
                            studentName: firstNameController.text,
                            studentLastName: lastNameController.text,
                            dateOfBirth: dobController.text,
                            gender: genderValues,
                            country: countryId,
                            state: stateId,
                            district: districtId,
                            city: cityId,
                            address: addressController.text,
                            age: ageController.text,
                            email:
                                StudentProfile.isProfileLoaded
                                    ? StudentProfile.studentProfile!.email
                                    : UserPreferences.email,
                            phoneNumber: numberController.text,
                            classType: 'basic',
                          );

                          print(InformationModel.data);

                          print('$countryId........................countryid');

                          await context.read<InformationController>().userName(
                            firstNameController.text,
                          );
                          StudentProfile.fetchNumber(
                            number: numberController.text,
                          );
                          context.push('/institution');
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
