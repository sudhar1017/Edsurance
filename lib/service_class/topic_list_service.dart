import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/complementary_singlelist_model.dart';
import '../model_class/topic_list_model.dart';
import '../shared_preference/shared_preference.dart';

class TopicListService {
  static Future<List<TopicListModel>> topicList(String name) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(ApiEndPoints.topicListUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'module_name': name}),
      );

      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('data')) {
            List<dynamic> responseData = data['data'];
            final topicList =
                responseData
                    .map((value) => TopicListModel.fromJson(value))
                    .toList();
            return topicList;
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }

  static Future<List<ComplementaryTopicModel>> complementaryTopicList(
    String name,
    String type,
  ) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(ApiEndPoints.complementarySingleUrl),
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
            final topicList =
                responseData
                    .map((value) => ComplementaryTopicModel.fromJson(value))
                    .toList();
            return topicList;
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }
}
