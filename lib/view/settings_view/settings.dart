import 'package:edsurance_app/service_class/sign_serevice.dart';
import 'package:edsurance_app/shared_preference/shared_preference.dart';
import 'package:edsurance_app/view/settings_view/razorpay.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../controller/information_controller.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../theme_colors/colors.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  String data = "settings";

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Settings"),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: height * 0.04),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Opacity(
                opacity: 0.5, // Adjust opacity value as needed (0.0 to 1.0)
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/images/USER icon.png'),
                ),
              ),
            ),
            Selector<InformationController, String?>(
              selector: (BuildContext, value) => value.name,
              builder: (BuildContext context, name, Widget? child) {
                return Padding(
                  padding: EdgeInsets.only(top: height * 0.01),
                  child: Text(
                    name == null ? UserPreferences.name : name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                );
              },
            ),

            Padding(
              padding: EdgeInsets.only(
                top: height * 0.04,
                left: width * 0.05,
                right: width * 0.05,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Themes.themeColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ListTile(
                      leading: Icon(Icons.person, color: Themes.themeColor),
                      title: Text("Edit Profile"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                      onTap: () async {
                        await StudentProfile.fetchStudentProfile();
                        context.push('/basic');
                      },
                    ),

                    ListTile(
                      onTap: () {
                        context.push('/subscriptionPlan');
                        //razPay.Pay(100);
                      },
                      leading: Icon(
                        Icons.credit_card,
                        color: Themes.themeColor,
                      ),
                      title: Text("Subscription"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                    ),
                    ListTile(
                      onTap: () {
                        context.push('/paymentHistory');
                      },
                      leading: Icon(Icons.history, color: Themes.themeColor),
                      title: Text("Payment History"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.text_snippet_rounded,
                        color: Themes.themeColor,
                      ),
                      title: Text("Terms & Conditions"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                      onTap: () async {
                        final url = 'https://edsurance.in/termscondition.html';
                        if (kDebugMode) {
                          print(await canLaunchUrlString(url));
                        }
                        if (await canLaunchUrlString(url)) {
                          bool launched = await launchUrlString(
                            url,
                            mode: LaunchMode.externalApplication,
                          );

                          if (!launched) {
                            await launchUrlString(
                              url,
                              mode: LaunchMode.inAppWebView,
                            );
                          }
                        } else {
                          print('couldnt open the link');
                        }
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.headset_mic,
                        color: Themes.themeColor,
                      ),
                      title: Text("Help Center"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                      onTap: () async {
                        context.push('/helpCenter');
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.share, color: Themes.themeColor),
                      title: Text("Invite Friends"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),

                      onTap: () {
                        const url =
                            'https://play.google.com/store/apps/details?id=com.tech4.edsurance_app';
                        SharePlus.instance.share(ShareParams(text: url));
                      },
                    ),

                    ListTile(
                      leading: Icon(Icons.logout, color: Themes.themeColor),
                      title: Text("Logout"),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: Themes.themeColor,
                        size: 15,
                      ),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              backgroundColor: Colors.white,
                              title: Text("Logout"),
                              content: Text("Are you sure you want to logout?"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    context.pop(); // Close dialog
                                  },
                                  child: Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    await UserPreferences.clearLoginState();
                                    await SignService.signOut();
                                    StudentProfile.clear();
                                    context
                                        .read<InformationController>()
                                        .clear();
                                    if (!context.mounted) return;
                                    context.go('/signIn');
                                  },
                                  child: Text("Logout"),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
