import 'package:flutter/material.dart';
import 'package:new_version_plus/new_version_plus.dart';

void checkAppVersion(BuildContext context) async {
  final newVersion = NewVersionPlus(androidId: "com.tech4.edsurance_app");

  final status = await newVersion.getVersionStatus();
  print('local version: ${status?.localVersion}');
  print('store version: ${status?.storeVersion}');

  if (status != null && status.canUpdate) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Update Available'),
          content: Text('A new version of Edsurance is available!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Later'),
            ),
            TextButton(
              onPressed: () {
                newVersion.launchAppStore(
                  'https://play.google.com/store/apps/details?id=com.tech4.edsurance_app',
                );
              },
              child: Text('Update'),
            ),
          ],
        );
      },
    );
  }
}
