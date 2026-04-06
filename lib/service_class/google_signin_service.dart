import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_endpoints.dart';
import '../shared_preference/shared_preference.dart';

class GoogleSignInApi {
  static Future<String> signIn(String name, String email) async {
    print(name);
    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.googleSignInUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'type': 'googlesignin-app',
        }),
      );

      if (kDebugMode) {
        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data['status']) {
          if (data.containsKey('access_token')) {
            print(data['access_token']);
            await UserPreferences.saveToken(data['access_token']);
            if (data.containsKey('data')) {
              await UserPreferences.saveUserName(
                userName: data['data']['first_name'],
                userEmail: data['data']['email'],
              );
              await UserPreferences.savePaidState(data['data']['subscription']);
            }
          }
          if (kDebugMode) {
            print('Sign in with Google successful');
          }
          return '';
        } else {
          if (data.containsKey('access_token')) {
            print(data['access_token']);
            await UserPreferences.saveToken(data['access_token']);
            if (data.containsKey('data')) {
              await UserPreferences.saveUserName(
                userName: data['data']['first_name'],
                userEmail: data['data']['email'],
              );
              await UserPreferences.savePaidState(data['data']['subscription']);
            }
          }
          if (kDebugMode) {
            print('Sign in with Google successful');
          }
          final splitValue = data['message'].split('.');
          return splitValue[0];
        }
      }
      throw Exception('Failed to sign in with Google');
    } catch (e) {
      throw Exception(e);
    }
  }
}
