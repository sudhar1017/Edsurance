import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static String name = 'username';
  static String email = 'email';
  static const _tokenKey = 'auth_token';
  static String phone = '';

  // Save token
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    print(token);
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> phoneNumber(String number) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('phone', number);
    phone = prefs.getString('phone') ?? '';

    print(phone);
  }

  static Future<String> Number() async {
    final prefs = await SharedPreferences.getInstance();


    phone = prefs.getString('phone') ?? '';

    return phone;
  }

  // Get token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  // Remove token
  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  /// Save the user's name
  static Future<void> saveUserName({
    String? userName,
    String? userEmail,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    if (userName != null) {
      await prefs.setString('username', userName);
    }
    if (userEmail != null) {
      print(userEmail);
      await prefs.setString('userEmail', userEmail);
    }
    name = prefs.getString('username') ?? 'username';
    email = prefs.getString('userEmail') ?? 'email';
    if (kDebugMode) print('Name saved: $name');
  }

  /// Save login state
  static Future<void> saveLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    print(prefs.getBool('isLoggedIn'));
  }

  /// Save login state
  static Future<void> saveBasicState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isBasic', true);
    print(prefs.getBool('isBasic'));
  }

  static Future<void> savePaidState(int paid) async {
    final prefs = await SharedPreferences.getInstance();
    if (paid != 1) {
      await prefs.setBool('isPaid', true);
    } else {
      await prefs.setBool('isPaid', false);
    }

    print(prefs.getBool('isPaid'));
  }

  static Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    debugPrint('Login Status on Splash: $isLoggedIn');
    return isLoggedIn;
  }

  static Future<bool> checkBasicStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isBasic') ?? false;
    debugPrint('basic Status on Splash: $isLoggedIn');
    return isLoggedIn;
  }

  static Future<bool> checkPaidStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isPaid') ?? false;
    debugPrint('basic Status on Splash: $isLoggedIn');
    return isLoggedIn;
  }

  /// Logout and clear login state
  static Future<void> clearLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    await prefs.remove('isBasic');
    await prefs.remove('isPaid');
    await prefs.remove('username'); // Optional: clear saved user data
    if (kDebugMode) print('User logged out.');
  }

  static Future<void> saveNotificationState(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notification_count', value);
    print(prefs.getBool('notification_count'));
  }

  static Future<bool> checkNotificationStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('notification_count') ?? false;
    debugPrint('Login Status on Splash: $isLoggedIn');
    return isLoggedIn;
  }

  static Future<void> saveNotificationCount(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(email, value);
    print(prefs.getInt(email));
  }

  static Future<int> checkNotificationCount() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getInt(email) ?? 0;
    debugPrint('Login Status on Splash: $isLoggedIn');
    return isLoggedIn;
  }
}
