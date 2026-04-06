import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DialogBox {
  static Future<void> _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@edsurance.in',
      query: Uri.encodeFull('subject=Premium Feature Activation'),
    );

    if (!await launchUrl(
      emailUri,
      mode: LaunchMode.externalApplication, // ✅ ensures email app opens
    )) {
      throw Exception('Could not launch $emailUri');
    }
  }

  static void showPremiumDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // ✅ border radius
          ),
          contentPadding: EdgeInsets.all(12),
          insetPadding: EdgeInsets.zero,
          content: SizedBox(
            width: screenWidth * 0.88, // ✅ control dialog width
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start, // left align first text
              children: [
                const Text(
                  "This is a premium feature of Edsurance, to activate contact",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 5),
                Center(
                  // ✅ only email centered
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "support@edsurance.in",
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 18,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer:
                              TapGestureRecognizer()..onTap = _launchEmail,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
