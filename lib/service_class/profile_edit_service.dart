import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/profile_edit_model.dart';
import '../shared_preference/shared_preference.dart';

class ProfileService {
  static Future<StudentProfileModel> profileEdit() async {
    try {
      final token = await UserPreferences.getToken();
      if (kDebugMode) {
        print(token);
      }
      final response = await http.get(
        Uri.parse(ApiEndPoints.profile_edit),

        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (kDebugMode) {
        print(response.statusCode);
      }
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);
        if (data.containsKey('success')) {
          print(data['data']);
          List<dynamic> responseData = data['data'];
          if (responseData[0].containsKey('student')) {
            print(responseData[0]['student']);
            Map<String, dynamic> student = responseData[0]['student'];
            print(student);
            if (student.isNotEmpty) {
              return StudentProfileModel.fromJson(student);
            }
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }
}
