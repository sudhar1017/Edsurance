import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../model_class/banner_model.dart';
import '../shared_preference/shared_preference.dart';

class BannerService {
  static Future<List<BannerModel>> bannerService() async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(ApiEndPoints.bannerUrl),

        headers: {'Authorization': 'Bearer $token'},
      );
      print(response.statusCode);

      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);

        if (data.containsKey('data')) {
          List<dynamic> responseData = data['data'];
          print(responseData);
          if (kDebugMode) {
            print(responseData);
          }
          return responseData
              .map((value) => BannerModel.fromJson(value))
              .toList();
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data: ${e.toString()}');
    }
  }
}
