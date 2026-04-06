class ChangePasswordModel {
  final String email;
  final String newPassword;
  final String confirmPassword;

  ChangePasswordModel({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
  });
  Map<String, dynamic> toJson() => {
    'email': email,
    'password': newPassword,
    'password_confirmation': confirmPassword,
  };
}
