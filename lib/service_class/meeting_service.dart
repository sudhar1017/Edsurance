import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/meeting_model.dart';
import '../shared_preference/shared_preference.dart';

class MeetingService {
  static Future<List<MeetingListModel>> meetingService(
    String name,
    type,
  ) async {
    try {
      final token = await UserPreferences.getToken();
      if (kDebugMode) {
        print(name);
      }
      if (kDebugMode) {
        print(type);
      }
      final response = await http.post(
        Uri.parse(ApiEndPoints.topicListUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'module_name': name, 'module_type': type}),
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
                .map((value) => MeetingListModel.fromJson(value))
                .toList();
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }
}
