class InformationModel {
  static Map<String, dynamic> data = {};

  static void toJson({
    String? studentName,
    String? studentLastName,
    String? dateOfBirth,
    String? gender,
    String? country,
    String? state,
    String? district,
    String? city,
    String? institutionName,
    String? institutionAddress,
    String? institutionCountry,
    String? institutionState,
    String? institutiondistrict,
    String? institutionCity,
    String? institutionClass,
    String? institutionSection,
    String? institutionBoardOfEducation,
    String? fatherFirstName,
    String? fatherLastName,
    String? fatherMobileNumber,
    String? motherFirstName,
    String? motherLastName,
    String? motherPhoneNumber,
    String? numberOfSibilings,
    String? sibilingFirstName,
    String? sibilingLastName,
    String? sibilingDateOfBirth,
    String? sibilingAge,
    String? sibilingGender,
    String? sibilingInstitutionName,
    String? sibilingClass,
    String? sibilingSection,
    String? sibilingBoardOfEducation,
    String? age,
    String? address,
    String? phoneNumber,
    String? email,
    String? className,
    String? section,
    String? parentsName,
    String? parentsPhoneNumber,
    String? userName,
    required String classType,
  }) {
    switch (classType) {
      case 'basic':
        data.addAll({
          'student_name': studentName,
          'student_last_name': studentLastName,
          'date_of_birth': dateOfBirth,
          'gender': gender,
          'country': country,
          'state': state,
          'district': district,
          'city': city,
          'age': age,
          'address': address,
          'email': email,
          'phone_number': phoneNumber,
        });
        break;

      case 'institution':
        data.addAll({
          'institution_name': institutionName,
          'institution_address': institutionAddress,
          'institution_country': institutionCountry,
          'institution_state': institutionState,
          'institution_district': institutiondistrict,
          'institution_city': institutionCity,
          'institution_class': institutionClass,
          'institution_section': institutionSection,
          'institution_board_of_education': institutionBoardOfEducation,
        });
        break;

      case 'parent':
        data.addAll({
          'father_first_name': fatherFirstName,
          'father_last_name': fatherLastName,
          'father_mobile_number': fatherMobileNumber,
          'mother_first_name': motherFirstName,
          'mother_last_name': motherLastName,
          'mother_phone_number': motherPhoneNumber,
          'number_of_sibilings': numberOfSibilings,
        });

        break;

      case 'siblings':
        data.addAll({
          'sibiling_first_name': sibilingFirstName,
          'sibiling_last_name': sibilingLastName,
          'sibiling_date_of_birth': sibilingDateOfBirth,
          'sibiling_age': sibilingAge,
          'sibiling_gender': sibilingGender,
          'sibiling_institution_name': sibilingInstitutionName,
          'sibiling_class': sibilingClass,
          'sibiling_section': sibilingSection,
          'sibiling_board_of_education': sibilingBoardOfEducation,
        });

        break;
    }
  }
}
