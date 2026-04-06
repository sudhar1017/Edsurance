import 'dart:convert';

import 'package:edsurance_app/model_class/country_model.dart';

import 'package:edsurance_app/model_class/information_model_class.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../core/utils/student_profile_controller.dart';
import '../model_class/profile_edit_model.dart';

import '../shared_preference/shared_preference.dart';
import 'board_service.dart';

class InformationService {
  static Future<bool> information() async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.post(
        Uri.parse(ApiEndPoints.informationUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(InformationModel.data),
      );
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response);
        }
        return responseData['success'];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<bool> updateInformation() async {
    try {
      final token = await UserPreferences.getToken();
      StudentProfileModel? studentProfile = StudentProfile.studentProfile;
      int id = studentProfile!.id;

      print(token);
      final response = await http.post(
        Uri.parse('${ApiEndPoints.profile_update}/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(InformationModel.data),
      );

      print('${InformationModel.data}.....information data');
      if (kDebugMode) {
        print(response.body);
      }
      final responseData = json.decode(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(
            '$response............................................. of updated profile',
          );
        }
        return responseData['success'];
      } else {
        throw responseData['message'];
      }
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<dynamic>> institution() async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.get(
        Uri.parse(ApiEndPoints.institutionUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(response.body);
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<dynamic> countryList =
              data.map((value) => value['institutionName']).toList();
          print('$countryList.........institutionName');
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<CountryModel>> country() async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.get(
        Uri.parse(ApiEndPoints.countryUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<CountryModel> countryList =
              data.map((value) => CountryModel.fromJson(value)).toList();
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<CountryModel>> state(int id) async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.post(
        Uri.parse(ApiEndPoints.stateUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"country_id": id}),
      );
      print('${response.statusCode}....state');
      print(response.body);
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<CountryModel> countryList =
              data.map((value) => CountryModel.fromJson(value)).toList();
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<CountryModel>> district(int id) async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.post(
        Uri.parse(ApiEndPoints.districtUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"state_id": id}),
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<CountryModel> countryList =
              data.map((value) => CountryModel.fromJson(value)).toList();
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<CountryModel>> city(int id) async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.post(
        Uri.parse(ApiEndPoints.cityUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({"district_id": id}),
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<CountryModel> countryList =
              data.map((value) => CountryModel.fromJson(value)).toList();
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<BoardService>> institutionBoard() async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.get(
        Uri.parse(ApiEndPoints.institutionBoardUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          List<BoardService> countryList =
              data.map((value) => BoardService.fromJson(value)).toList();
          print('$countryList.........board');
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }

  static Future<List<dynamic>> classList() async {
    try {
      final token = await UserPreferences.getToken();

      print(token);
      final response = await http.get(
        Uri.parse(ApiEndPoints.classUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (kDebugMode) {
          print(responseData);
        }

        if (responseData['success']) {
          List<dynamic> data = responseData['data'];

          final countryList = data.map((value) => value['name']).toList();
          print('$countryList.........board');
          return countryList;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw e.toString();
    }
  }
}
