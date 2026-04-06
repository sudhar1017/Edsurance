class SignUpModel {
  final String firstName;
  final String lastName;
  final String email;
  final String number;
  final String password;
  final String confirmPassword;
  final bool disclaimer;

  SignUpModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.number,
    required this.password,
    required this.confirmPassword,
    required this.disclaimer,
  });

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone_number': number,
      'password': password,
      'password_confirmation': confirmPassword,
      'type': 'app',
      'disclaimer': disclaimer,
    };
  }
}
