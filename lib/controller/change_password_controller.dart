import 'package:flutter/material.dart';

import '../model_class/change_password_model.dart';
import '../service_class/sign_serevice.dart';

class ChangePasswordController extends ChangeNotifier {
  String? _message;
  String? _error;

  String? get message => _message;
  String? get error => _error;

  Future<void> changePassword(ChangePasswordModel changePasswordModel) async {
    try {
      final data = await SignService.changePassword(changePasswordModel);
      _message = data;
    } catch (e) {
      _error = e.toString();
    }
  }
}
