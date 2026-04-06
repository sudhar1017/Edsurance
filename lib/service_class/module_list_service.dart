import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/bot_model.dart';
import '../model_class/complementary_model.dart';
import '../model_class/module_list_model.dart';
import '../shared_preference/shared_preference.dart';

class ModuleService {
  static Future<List<ModuleListModel>> moduleService({int? page}) async {
    try {
      final token = await UserPreferences.getToken();
      late String endPoints;

      if (page == null) {
        endPoints = ApiEndPoints.moduleListUrl;
      } else {
        endPoints = '${ApiEndPoints.moduleListUrl}?page=$page';
      }

      final response = await http.get(
        Uri.parse(endPoints),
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
                .map((value) => ModuleListModel.fromJson(value))
                .toList();
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }

  static Future<List<ModuleListModel>> moduleSearchService(String data) async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.post(
        Uri.parse(ApiEndPoints.searchUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"search": data}),
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);

        if (data.containsKey('data')) {
          List<dynamic> responseData = data['data'];
          if (kDebugMode) {
            print(responseData);
          }
          return responseData
              .map((value) => ModuleListModel.fromJson(value))
              .toList();
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }

  static Future<List<ComplementaryListModel>> complementaryService() async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse(ApiEndPoints.complementaryUrl),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);

        print('$data..................................complementry');
        if (data['success']) {
          if (data.containsKey('data')) {
            List<dynamic> responseData = data['data'];
            if (kDebugMode) {
              print(responseData);
            }
            return responseData
                .map((value) => ComplementaryListModel.fromJson(value))
                .toList();
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      print('$e..........complementry error');
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }

  static Future<BotModel> botService() async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.get(
        Uri.parse(ApiEndPoints.botUrl),
        headers: {'Authorization': 'Bearer $token'},
      );
      print('${response.body}.......botbody');
      print('${response.statusCode}...bot status');
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        final data = json.decode(response.body);

        if (data['success']) {
          if (data.containsKey('data')) {
            final responseData = data['data'];

            if (responseData.length > 0) {
              return BotModel.fromJson(responseData[0]);
            }
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw ('Failed to load data: ${e.toString()}');
    }
  }
}
