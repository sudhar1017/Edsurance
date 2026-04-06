import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../shared_preference/shared_preference.dart';

class OtpService {
  static Future<String> otp(String otp) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.otpUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({"otp": otp}),
      );
      if (kDebugMode) {
        print(response.body);
      }
      Map<String, dynamic> responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(responseData);
        }
        if (responseData.containsKey('access_token')) {
          print(responseData['access_token']);
          await UserPreferences.saveToken(responseData['access_token']);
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
        return responseData['message'];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<String> ResendOtp(String email) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.resendOtpUrl),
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
        if (kDebugMode) {
          print(response);
        }
        return responseData['message'];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }
}
