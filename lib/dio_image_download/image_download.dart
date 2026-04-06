import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

import '../theme_colors/colors.dart';

/// ✅ Request the right permission based on platform
Future<bool> requestMediaPermission(BuildContext context) async {
  if (Platform.isAndroid) {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdkInt = androidInfo.version.sdkInt;

    if (sdkInt >= 33) {
      var photos = await Permission.photos.request();

      if (photos.isGranted) {
        return true;
      } else if (photos.isLimited) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              "You allowed access to selected photos only. "
              "The saved image may not appear in the gallery.",
            ),
            action: SnackBarAction(
              label: "Settings",
              onPressed: () {
                openAppSettings();
              },
            ),
          ),
        );
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Media permission denied'),
            backgroundColor: Themes.themeColor,
          ),
        );
        return false;
      }
    } else {
      var storage = await Permission.storage.request();
      if (storage.isGranted) {
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Storage permission denied'),
            backgroundColor: Themes.themeColor,
          ),
        );
        return false;
      }
    }
  } else if (Platform.isIOS) {
    return true;
  }
  return false;
}

Future<void> saveImageFromUrl(String imageUrl, BuildContext context) async {
  try {
    // 🔑 Ask for permission first
    final hasPermission = await requestMediaPermission(context);
    if (!hasPermission) return;

    // ✅ Download image
    final response = await Dio().get(
      imageUrl,
      options: Options(responseType: ResponseType.bytes),
    );

    final Uint8List imageBytes = Uint8List.fromList(response.data);

    // ✅ Save to gallery
    final result = await ImageGallerySaverPlus.saveImage(
      imageBytes,
      quality: 100,
      name: "edsurance_${DateTime.now().millisecondsSinceEpoch}",
    );

    if (result['isSuccess'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Image Saved to gallery"),
          backgroundColor: Themes.themeColor,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to save image"),
          backgroundColor: Themes.themeColor,
        ),
      );
    }
  } catch (e) {
    print("Error saving image: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Error saving image: $e"),
        backgroundColor: Themes.themeColor,
      ),
    );
  }
}
