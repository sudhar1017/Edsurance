class Validators {
  static String? validateFirstName(String? value) {
    if (value == null || value.isEmpty) {
      return '*First Name is Required';
    } else if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value.trim())) {
      return '*Name Contain Only Letters';
    } else if (value.length < 3) {
      return '*Name Should Be More Than 3 Characters';
    }
    return null;
  }

  static String? validateLastName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter The Last Name';
    } else if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
      return 'Last Name Must Contain Only Letters';
    }
    return null;
  }

  static String? validateEmail({String? value, String? error}) {
    if (value == null || value.isEmpty) {
      return '*Email is Required';
    }
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.(com|in)$');

    if (!emailRegex.hasMatch(value)) {
      return '*Enter Valid Email Address';
    } else if (error != null) {
      return error;
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    String trimmed = value?.trim() ?? '';

    if (trimmed.isEmpty) {
      return '*Number is Required';
    }

    // Reject if starts with country code or 0

    if (trimmed.startsWith('0') ||
        trimmed.startsWith('0') ||
        trimmed.startsWith('1') ||
        trimmed.startsWith('2') ||
        trimmed.startsWith('3') ||
        trimmed.startsWith('4') | trimmed.startsWith('5')) {
      return '*Enter Valid Mobile Number';
    }
    if (trimmed.startsWith('+91') || trimmed.startsWith('91+')) {
      return '*Enter 10-Digit Mobile Number Without Country Code';
    }

    // Must be 10 digits and start with 6-9
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(trimmed)) {
      return '*Enter 10-Digit Mobile Number';
    }

    return null;
  }

  static String? validateNumber(String? value) {
    String trimmed = value?.trim() ?? '';

    if (trimmed.isEmpty) {
      return '*Number is Required';
    }

    // Reject if starts with country code or 0

    if (trimmed.startsWith('0') ||
        trimmed.startsWith('0') ||
        trimmed.startsWith('1') ||
        trimmed.startsWith('2') ||
        trimmed.startsWith('3') ||
        trimmed.startsWith('4') ||
        trimmed.startsWith('5')) {
      return '*Enter Valid Starting Mobile Number';
    }
    if (trimmed.startsWith('+91') || trimmed.startsWith('91+')) {
      return '*Enter The 10-Digit Mobile Number Without Country Code';
    }

    // Must be 10 digits and start with 6-9
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(trimmed)) {
      return '*Enter Valid 10-Digit Mobile Number';
    }

    return null;
  }

  static String? validateParentNumber(String? value) {
    String trimmed = value?.trim() ?? '';

    if (trimmed.isEmpty) {
      return '*Number is Required';
    }

    // Reject if starts with country code or 0

    if (trimmed.startsWith('0') ||
        trimmed.startsWith('0') ||
        trimmed.startsWith('1') ||
        trimmed.startsWith('2') ||
        trimmed.startsWith('3') ||
        trimmed.startsWith('4') ||
        trimmed.startsWith('5')) {
      return '*Enter Valid Starting Mobile Number';
    }
    if (trimmed.startsWith('+91') || trimmed.startsWith('91+')) {
      return '*Enter The 10-Digit Mobile Number Without Country Code';
    }

    // Must be 10 digits and start with 6-9
    if (!RegExp(r'^[6-9]\d{9}$').hasMatch(trimmed)) {
      return '*Enter Valid 10-Digit Mobile Number';
    }

    return null;
  }

  static String? validatePassword(String? value, {String? error}) {
    if (value == null || value.isEmpty) {
      return '*Password is Required';
    } else if (value.length < 8) {
      return '*Password Must Be Greater Than 8 Characters';
    } else if (error != null) {
      return error;
    }

    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return '*Confirm Password is Required';
    } else if (value != password) {
      return "*Password Doesn't Match";
    }
    return null;
  }

  static String? emailOtp(String? value, String? otp) {
    if (value == null || value.isEmpty) {
      return '*OTP is Required';
    } else if (value.length < 4) {
      return '*Enter 4 Digit OTP';
    } else if (otp != null) {
      return otp;
    }

    return null;
  }

  static String? validateInstitutionName(String? value) {
    if (value == null || value.isEmpty) {
      return '*Select The Institution Name';
    }
    return null;
  }

  static String? validateInstitutionClass(String? value) {
    if (value == null || value.isEmpty) {
      return '*Select The Class ';
    }
    return null;
  }

  static String? validateInstitutionSection(String? value) {
    if (value == null || value.isEmpty) {
      return '*Section is Required';
    }
    return null;
  }

  static String? validateBoard(String? value) {
    if (value == null || value.isEmpty) {
      return '*Select The Board Of Education ';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(value!) || value.isEmpty) {
      return '*Please Enter Your Name';
    }
    if (value.length < 3) {
      return '*Name Must Be AtLeast 3 Characters Long';
    }
    return null;
  }
}
