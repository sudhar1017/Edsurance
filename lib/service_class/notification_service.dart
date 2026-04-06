import 'dart:convert';

import 'package:edsurance_app/config/api_endpoints.dart';
import 'package:flutter/foundation.dart';

import '../model_class/notification_model.dart';
import '../shared_preference/shared_preference.dart';
import 'package:http/http.dart' as http;

class NotificationService {
  static Future<List<NotificationModel>> notificationService() async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse(ApiEndPoints.notificationUrl),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('data')) {
            List<dynamic> responseData = data['data'];
            if (kDebugMode) {
              print(responseData);
            }
            return responseData
                .map((value) => NotificationModel.fromJson(value))
                .toList();
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }

  static Future<List<NotificationModel>> notificationSupportService() async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse(ApiEndPoints.notificationSupportUrl),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('data')) {
            List<dynamic> responseData = data['data'];
            if (kDebugMode) {
              print(responseData);
            }
            return responseData
                .map((value) => NotificationModel.fromJson(value))
                .toList();
          }
        } else {
          return [];
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load dataa: ${e.toString()}');
    }
  }

  static Future<void> notificationSeenService(int id) async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse('${ApiEndPoints.notificationSeenUrl}/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to seen data: ${e.toString()}');
    }
  }

  static Future<void> notificationSupportSeenService(int id) async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse('${ApiEndPoints.notificationSupportSeenUrl}/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to seen data: ${e.toString()}');
    }
  }
}
