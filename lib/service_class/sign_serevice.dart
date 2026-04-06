import 'dart:convert';

import 'package:edsurance_app/model_class/change_password_model.dart';
import 'package:edsurance_app/model_class/signup_model.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';

class SignService {
  static Future<String> signUp(SignUpModel signUpModel) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.signUpUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(signUpModel.toJson()),
      );
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(responseData);
        }
        print(responseData['message']);
        return responseData['message'];
      } else {
        throw responseData['errors']['email'][0];
      }
    } catch (e) {
      print('email......$e');
      throw e.toString();
    }
  }

  static Future<bool> signIn(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.signInUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"email": email, "password": password}),
      );
      if (kDebugMode) {
        print('${response.body}...........signin');
      }
      Map<String, dynamic> responseData = json.decode(response.body);
      print('${responseData}...........${response.statusCode}');
      if (response.statusCode == 200) {
        print(response.statusCode);
        print(responseData);
        if (responseData['success']) {
          if (responseData.containsKey('access_token')) {
            print(responseData['access_token']);
            await UserPreferences.saveToken(responseData['access_token']);
          }
          if (responseData.containsKey('user')) {
            await UserPreferences.saveUserName(
              userName: responseData['user']['first_name'],
              userEmail: responseData['user']['email'],
            );
            await UserPreferences.savePaidState(
              responseData['user']['subscription'],
            );
          }
        }

        return responseData['success'];
      } else if (response.statusCode == 422 &&
          responseData.containsKey('errors')) {
        if (responseData['errors'].containsKey('email')) {
          throw responseData['errors']['email'][0];
        }

        throw responseData['errors']['password'][0];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      print("what is the error.....$e");
      throw e.toString();
    }
  }

  static Future<void> signOut() async {
    try {
      final response = await http.get(Uri.parse(ApiEndPoints.signOutUrl));
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(responseData['success']);
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  static Future<bool> forgetPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.forgetPasswordUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"email": email}),
      );
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        return responseData['status'];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<String> changePassword(
    ChangePasswordModel changePasswordModel,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.changePassword),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(changePasswordModel.toJson()),
      );
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        return responseData['message'];
      } else {
        throw responseData['error'];
      }
    } catch (e) {
      throw e.toString();
    }
  }
}
