class InfoPreserveController {
  static String? institutionName;
  static String? institutionAddress;
  static String? institutionCountry;
  static String? institutionState;
  static String? institutiondistrict;
  static String? institutionCity;
  static String? institutionClass;
  static String? institutionSection;
  static String? institutionBoardOfEducation;
  static bool isInstitute = false;
  static String? fatherFirstName;
  static String? fatherLastName;
  static String? fatherMobileNumber;
  static String? motherFirstName;
  static String? motherLastName;
  static String? motherPhoneNumber;
  static String? numberOfSibilings;
  static bool isParent = false;
  static String? sibilingFirstName;
  static String? sibilingDateOfBirth;
  static String? sibilingAge;
  static String? sibilingGender;
  static String? sibilingInstitutionName;
  static String? sibilingClass;
  static String? sibilingSection;
  static String? sibilingBoardOfEducation;
  static bool isSibling = false;

  static void saveInstitute({
    String? name,
    address,
    country,
    state,
    district,
    city,
    classType,
    section,
    boardOfEducation,
  }) {
    institutionName = name;
    institutionAddress = address;
    institutionCountry = country;
    institutionState = state;
    institutiondistrict = district;
    institutionCity = city;
    institutionClass = classType;
    institutionSection = section;
    institutionBoardOfEducation = boardOfEducation;
    isInstitute = true;
  }

  static void saveParent({
    String? firstName,
    String? lastName,
    String? fatherNumber,
    String? motherFirstnam,
    String? motherLastNam,
    String? motherNumber,
    String? Sibilings,
  }) {
    fatherFirstName = firstName;
    fatherLastName = lastName;
    fatherMobileNumber = fatherNumber;
    motherFirstName = motherFirstnam;
    motherLastName = motherLastNam;
    motherPhoneNumber = motherNumber;
    numberOfSibilings = Sibilings;
    isParent = true;
  }

  static void saveSibling({
    String? name,
    dateOfBirth,
    age,
    gender,
    institutionName,
    sibilingClasss,
    section,
    boardOfEducation,
  }) {
    sibilingFirstName = name;
    sibilingDateOfBirth = dateOfBirth;
    sibilingAge = age;
    sibilingGender = gender;
    sibilingInstitutionName = institutionName;
    sibilingClass = sibilingClasss;
    sibilingSection = section;
    sibilingBoardOfEducation = boardOfEducation;
    isSibling = true;
  }
}
