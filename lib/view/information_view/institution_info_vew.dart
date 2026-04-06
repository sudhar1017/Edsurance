import 'package:edsurance_app/widgets/dropdown_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../controller/information_controller.dart';
import '../../controller/information_preserve_controller.dart';

import '../../core/utils/student_profile_controller.dart';
import '../../core/utils/validators.dart';
import '../../model_class/information_model_class.dart';
import '../../theme_colors/colors.dart';
import '../../widgets/dropdown_above.dart';
import '../../widgets/dropdown_dynamic_custom.dart';

class InstitutionInfoVew extends StatefulWidget {
  const InstitutionInfoVew({super.key});

  @override
  State<InstitutionInfoVew> createState() => _InstitutionInfoVewState();
}

class _InstitutionInfoVewState extends State<InstitutionInfoVew> {
  late TextEditingController _institutionAddressController;
  late TextEditingController sectionController;

  final _key = GlobalKey<FormState>();

  String? boardValues;
  String? institutionName;
  String? countryValues;
  String? stateValues;
  String? districtValues;
  String? cityValues;
  String? classValues;
  bool _submitted = false;
  String? countryId;
  String? stateId;
  String? districtId;
  String? cityId;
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
    if (StudentProfile.isProfileLoaded) {
      institutionName = StudentProfile.studentProfile!.institutionName;
      _institutionAddressController = TextEditingController(
        text: StudentProfile.studentProfile!.institutionAddress,
      );
      countryValues = StudentProfile.studentProfile!.institutionCountry;
      stateValues = StudentProfile.studentProfile!.institutionState;
      districtValues = StudentProfile.studentProfile!.institutionDistrict;
      cityValues = StudentProfile.studentProfile!.institutionCity;
      classValues = StudentProfile.studentProfile!.institutionClass;
      sectionController = TextEditingController(
        text: StudentProfile.studentProfile!.institutionSection,
      );
      boardValues = StudentProfile.studentProfile!.institutionBoardOfEducation;
      print('$sectionController......scection');
    } else {
      _institutionAddressController = TextEditingController();
      sectionController = TextEditingController();
    }
    if (InfoPreserveController.isInstitute) {
      institutionName = InfoPreserveController.institutionName;
      _institutionAddressController = TextEditingController(
        text: InfoPreserveController.institutionAddress,
      );
      countryValues = InfoPreserveController.institutionCountry;
      stateValues = InfoPreserveController.institutionState;
      districtValues = InfoPreserveController.institutiondistrict;
      cityValues = InfoPreserveController.institutionCity;
      classValues = InfoPreserveController.institutionClass;
      sectionController = TextEditingController(
        text: InfoPreserveController.institutionSection,
      );
      boardValues = InfoPreserveController.institutionBoardOfEducation;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final infoData = Provider.of<InformationController>(
        context,
        listen: false,
      );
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

    super.initState();
  }

  @override
  void dispose() {
    _institutionAddressController.dispose();
    sectionController.dispose();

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
                              width: width * 0.35, // adjust based on progress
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
                      'Institution Information',
                      style: TextStyle(
                        color: Themes.themeColor,
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),

                    child: RichText(
                      text: TextSpan(
                        text: 'Institution Name ',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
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
                    autoValidateMode:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: Text(
                      "Institution Address",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: TextFormField(
                      controller: _institutionAddressController,
                      maxLines: 2,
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
                        stateValues = null;
                        districtValues = null;
                        cityValues = null;
                        stateId = null;
                        districtId = null;
                        cityId = null;
                      });
                      context.read<InformationController>().fetchState(
                        countryValues!,
                      );
                    },
                    hintText: 'Select Country',
                    searchText: 'Search Country',
                  ),

                  // Last Name Column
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
                  DropdownCustom(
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

                  // Last Name Column
                  Padding(
                    padding: EdgeInsets.only(top: height * 0.01),
                    child: Text(
                      "City",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 8),

                  DropdownCustom(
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
                    padding: EdgeInsets.only(top: height * 0.01),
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
                                  text: 'Class ',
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
                              DropdownDynamicCustom(
                                item: infoData.classList,
                                selectedItem: classValues,
                                validator: Validators.validateInstitutionClass,
                                onchange: (value) {
                                  setState(() {
                                    classValues = value;
                                  });
                                },
                                hintText: 'Select Class',
                                searchText: 'Search Class',
                                autoValidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          width: width * 0.42,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Section ',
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
                                controller: sectionController,
                                keyboardType: TextInputType.name,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(
                                    5,
                                  ), // ⬅️ limit to 50 characters
                                ],
                                textCapitalization:
                                    TextCapitalization.characters,
                                autovalidateMode:
                                    _submitted
                                        ? AutovalidateMode.onUserInteraction
                                        : AutovalidateMode.disabled,
                                validator: (values) {
                                  if (values == null || values.trim().isEmpty) {
                                    return '* Section is Required';
                                  } else if (!RegExp(
                                    r'^[a-zA-Z0-9]+$', // only letters and numbers
                                  ).hasMatch(values.trim())) {
                                    return '* Contain Letters And Numbers';
                                  }
                                  return null;
                                },

                                decoration: InputDecoration(
                                  hintText: 'Enter Section',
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
                    child: RichText(
                      text: TextSpan(
                        text: 'Board of Education ',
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
                  SizedBox(height: 8),
                  DropdownAbove(
                    item2: infoData.institutionBoardList,
                    selectedItem: boardValues,
                    validator: Validators.validateBoard,
                    onchange: (value) {
                      setState(() {
                        boardValues = value;
                      });
                    },
                    hintText: 'Select Board of Education',
                    searchText: 'Search Board of Education',
                    autoValidate:
                        _submitted
                            ? AutovalidateMode.onUserInteraction
                            : AutovalidateMode.disabled,
                  ),

                  // Mobile Number Field
                  Padding(
                    padding: EdgeInsets.only(
                      top: height * 0.02,
                      bottom: width * 0.03,
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _submitted = true;
                        });
                        if (_key.currentState!.validate()) {
                          InformationModel.toJson(
                            institutionName: institutionName,
                            institutionAddress:
                                _institutionAddressController.text,
                            institutionCountry: countryId,
                            institutionState: stateId,
                            institutiondistrict: districtId,
                            institutionCity: cityId,
                            institutionClass: classValues!.trim(),
                            institutionSection: sectionController.text.trim(),
                            institutionBoardOfEducation: boardValues,
                            classType: 'institution',
                          );
                          InfoPreserveController.saveInstitute(
                            name: institutionName,
                            address: _institutionAddressController.text,
                            country: countryValues,
                            state: stateValues,
                            district: districtValues,
                            city: cityValues,
                            classType: classValues,
                            section: sectionController.text.trim(),
                            boardOfEducation: boardValues,
                          );
                          context.push('/parent');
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
      ),
    );
  }
}
