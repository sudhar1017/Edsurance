import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../config/api_endpoints.dart';
import '../model_class/assessment_model.dart';
import '../model_class/assessment_result_model.dart';
import '../model_class/quiz_model.dart';
import '../shared_preference/shared_preference.dart';

class AssessmentService {
  static Future<List<AssessmentModel>> assessmentService(
    String topicName,
  ) async {
    try {
      print(topicName);
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse(ApiEndPoints.assessmentContent),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'assessment_module_name': topicName}),
      );
      print(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('assessment')) {
            List<dynamic> responseData = data['assessment'];
            if (kDebugMode) {
              print('assessmentService....$responseData');
            }
            if (responseData.isNotEmpty &&
                data.containsKey('assessmentresult')) {
              responseData[0].addAll({'result': data['assessmentresult']});

              print('${responseData}......responsedata');

              return responseData
                  .map((value) => AssessmentModel.fromJson(value))
                  .toList();
            } else {
              return [];
            }
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data assessmentService: ${e.toString()}');
    }
  }

  static Future<List<QuizModel>> quizService(String id) async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse('${ApiEndPoints.quiz}/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('assessment')) {
            Map<String, dynamic> responseData = data['assessment'];
            if (responseData.isNotEmpty &&
                responseData.containsKey('questions')) {
              List<dynamic> questions = responseData['questions'];
              return questions
                  .map((value) => QuizModel.fromJson(value))
                  .toList();
            }
            if (kDebugMode) {
              print(responseData);
            }
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data quizService: ${e.toString()}');
    }
  }

  static Future<void> reQuizService(String id) async {
    try {
      final token = await UserPreferences.getToken();

      final response = await http.get(
        Uri.parse('${ApiEndPoints.retestUrl}/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print('reQuizService....${response.body}');
        }
        Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          print(data['message']);
        }
      }
    } catch (e) {
      throw Exception('Failed to load data re_quizService: ${e.toString()}');
    }
  }

  static Future<void> submitService(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.post(
        Uri.parse('${ApiEndPoints.quiz}/$id/submit'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(data),
      );

      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);
        print(data);
      }
    } catch (e) {
      throw Exception('Failed to load data submitService: ${e.toString()}');
    }
  }

  static Future<List<QuizResultModel>> quizResultService(int id) async {
    try {
      final token = await UserPreferences.getToken();
      final response = await http.get(
        Uri.parse('${ApiEndPoints.resultUrl}/$id'),

        headers: {'Authorization': 'Bearer $token'},
      );
      if (response.statusCode == 200) {
        if (kDebugMode) {
          print(response.body);
        }
        Map<String, dynamic> data = json.decode(response.body);
        if (data['success']) {
          if (data.containsKey('data')) {
            Map<String, dynamic> responseData = data['data'];
            print(responseData);
            if (responseData.containsKey('percentage')) {
              List<dynamic> results = [];
              Map<String, dynamic> apiData = {};

              apiData.addAll({
                'percentage': responseData['percentage'],
                'MarksScored': data['MarksScored'],
                'MarksLost': data['MarksLost'],
                'TotalQuestions': data['TotalQuestions'],
                'grade': data['grade'],
                'status': data['status'],
                'total_marks': responseData['total_marks'],
              });
              results.add(apiData);
              print(results);

              print(apiData);
              if (results.isNotEmpty) {
                return results
                    .map((value) => QuizResultModel.fromJson(value))
                    .toList();
              }
            }

            if (kDebugMode) {
              print(responseData);
            }
          }
        }
      }
      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception('Failed to load data quizResultService: ${e.toString()}');
    }
  }
}
