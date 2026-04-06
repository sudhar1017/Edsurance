class StudentProfileModel {
  int id;
  String? registrationNumber;
  String studentName;
  String studentLastName;
  String dateOfBirth;
  String age;
  String? address;
  String? phoneNumber;
  String email;
  String? gender;
  String country;
  String state;
  String? district;
  String? city;
  String institutionName;
  String? institutionAddress;
  String institutionCountry;
  String? institutionState;
  String? institutionDistrict;
  String? institutionCity;
  String institutionClass;
  String institutionSection;
  String? institutionBoardOfEducation;
  String? fatherFirstName;
  String? fatherLastName;
  String? fatherMobileNumber;
  String? motherFirstName;
  String? motherLastName;
  String? motherPhoneNumber;
  String numberOfSiblings;
  String? siblingDetails;
  String? siblingFirstName;
  String? siblingLastName;
  String? siblingDateOfBirth;
  String? siblingAge;
  String? siblingGender;
  String? siblingInstitutionName;
  String? siblingClass;
  String? siblingSection;
  String? siblingBoardOfEducation;

  StudentProfileModel({
    required this.id,
    this.registrationNumber,
    required this.studentName,
    required this.studentLastName,
    required this.dateOfBirth,
    required this.age,
    this.address,
    this.phoneNumber,
    required this.email,
    this.gender,
    required this.country,
    required this.state,
    this.district,
    this.city,
    required this.institutionName,
    this.institutionAddress,
    required this.institutionCountry,
    this.institutionDistrict,
    this.institutionState,
    this.institutionCity,
    required this.institutionClass,
    required this.institutionSection,
    this.institutionBoardOfEducation,
    this.fatherFirstName,
    this.fatherLastName,
    this.fatherMobileNumber,
    this.motherFirstName,
    this.motherLastName,
    this.motherPhoneNumber,
    required this.numberOfSiblings,
    this.siblingDetails,
    this.siblingFirstName,
    this.siblingLastName,
    this.siblingDateOfBirth,
    this.siblingAge,
    this.siblingGender,
    this.siblingInstitutionName,
    this.siblingClass,
    this.siblingSection,
    this.siblingBoardOfEducation,
  });

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) {
    return StudentProfileModel(
      id: json['id'],
      registrationNumber: json['registration_number'],
      studentName: json['student_name'],
      studentLastName: json['student_last_name'] ?? '',
      dateOfBirth: json['date_of_birth'] ?? '',
      age: json['age'] ?? '',
      address: json['address'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      email: json['email'],
      gender: json['gender'] ?? 'Male',
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      district: json['district'] ?? '',
      city: json['city'] ?? '',
      institutionName: json['institution_name'],
      institutionAddress: json['institution_address'] ?? '',
      institutionCountry: json['institution_country'] ?? '',
      institutionState: json['institution_state'] ?? '',
      institutionDistrict: json['institution_district'],
      institutionCity: json['institution_city'] ?? '',
      institutionClass: json['institution_class'] ?? '',
      institutionSection: json['institution_section'] ?? '',
      institutionBoardOfEducation: json['institution_board_of_education'],
      fatherFirstName: json['father_first_name'] ?? '',
      fatherLastName: json['father_last_name'] ?? '',
      fatherMobileNumber: json['father_mobile_number'] ?? '',
      motherFirstName: json['mother_first_name'] ?? '',
      motherLastName: json['mother_last_name'] ?? '',
      motherPhoneNumber: json['mother_phone_number'] ?? '',
      numberOfSiblings: json['number_of_sibilings'] ?? '',
      siblingDetails: json['sibling_details'],
      siblingFirstName: json['sibiling_first_name'],
      siblingLastName: json['sibiling_last_name'],
      siblingDateOfBirth: json['sibiling_date_of_birth'],
      siblingAge: json['sibiling_age'],
      siblingGender: json['sibiling_gender'],
      siblingInstitutionName: json['sibiling_institution_name'],
      siblingClass: json['sibiling_class'],
      siblingSection: json['sibiling_section'],
      siblingBoardOfEducation: json['sibiling_board_of_education'],
    );
  }
}
