import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:no_screenshot/no_screenshot.dart';
import 'package:screen_protector/screen_protector.dart';

class ScreenSecurity {
  static Future<void> enableProtection() async {
    try {
      if (Platform.isAndroid) {
        await NoScreenshot.instance.screenshotOff();
      } else if (Platform.isIOS) {
        await ScreenProtector.protectDataLeakageOn();
      }
    } catch (e) {
      debugPrint("Failed to enable screen security: $e");
    }
  }
}
