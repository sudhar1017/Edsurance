import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'core/security/screen_security.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final prefs = await SharedPreferences.getInstance();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  const currentBuildKey = '1.2.1+12';

  if (!prefs.containsKey(currentBuildKey)) {
    await prefs.clear();
    await prefs.setBool('isLoggedIn', false);
    await prefs.setBool(currentBuildKey, true);
  }
  await UserPreferences.saveUserName();

  await ScreenSecurity.enableProtection();

  runApp(MyApp());
}
