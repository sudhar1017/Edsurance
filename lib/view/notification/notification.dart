import 'package:edsurance_app/controller/Notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/utils/dialog.dart';
import '../../core/utils/navigation_helper.dart';
import '../../service_class/notification_service.dart';
import '../../shared_preference/shared_preference.dart';
import '../../theme_colors/colors.dart';

class NotificationView extends StatefulWidget {
  const NotificationView({super.key});

  @override
  State<NotificationView> createState() => _NotificationViewState();
}

class _NotificationViewState extends State<NotificationView> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationController>().fetchNotification();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final notificationData = context.watch<NotificationController>();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_outlined),
          ),
          title: Text("Notification"),
          automaticallyImplyLeading: false,
        ),
        body:
            notificationData.notification.isNotEmpty
                ? SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.05,
                      vertical: height * 0.02,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔹 Section title
                        Text(
                          notificationData.today.isNotEmpty
                              ? 'Today'
                              : 'Previous',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        // 🔹 Today / Previous Notifications List
                        ListView.builder(
                          itemCount:
                              notificationData.today.isNotEmpty
                                  ? notificationData.today.length
                                  : notificationData.previous.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            var data =
                                notificationData.today.isNotEmpty
                                    ? notificationData.today[index]
                                    : notificationData.previous[index];

                            return GestureDetector(
                              onTap: () async {
                                if (await UserPreferences.checkPaidStatus()) {
                                  DialogBox.showPremiumDialog(context);
                                } else {
                                  if (data.module_type.toLowerCase().contains(
                                    'help support',
                                  )) {
                                    context.push(
                                      '/ticket/${UserPreferences.email}',
                                    );
                                    await NotificationService.notificationSupportSeenService(
                                      data.id,
                                    );
                                  } else if (data.module_type
                                      .toLowerCase()
                                      .contains('dedicated mentor support')) {
                                    context.push(
                                      '/supportTicket/${UserPreferences.email}',
                                    );
                                    await NotificationService.notificationSupportSeenService(
                                      data.id,
                                    );
                                  } else {
                                    moduleNavigate(
                                      context: context,
                                      type: data.module_type,
                                      moduleName: data.module_name,
                                      page: 'notification',
                                    );
                                    await NotificationService.notificationSeenService(
                                      data.id,
                                    );
                                  }
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.only(top: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.1,
                                      ),
                                      spreadRadius: 2,
                                      blurRadius: 3,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 10.0,
                                    left: 10.0,
                                    bottom: 5.0,
                                    right: 10.0, // ✅ added right padding
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.notifications,
                                        size: height * 0.05,
                                        color: Themes.themeColor,
                                      ),
                                      SizedBox(width: width * 0.02),

                                      // ✅ Text now expands & wraps
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              data.title,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              data.message,
                                              style: TextStyle(fontSize: 14),
                                              softWrap: true,
                                              overflow: TextOverflow.visible,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        // 🔹 Previous Section (only if today exists)
                        if (notificationData.previous.isNotEmpty &&
                            notificationData.isToday) ...[
                          Padding(
                            padding: EdgeInsets.only(top: height * 0.03),
                            child: Text(
                              'Previous',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          ListView.builder(
                            itemCount: notificationData.previous.length,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var data = notificationData.previous[index];

                              return GestureDetector(
                                onTap: () async {
                                  if (await UserPreferences.checkPaidStatus()) {
                                    DialogBox.showPremiumDialog(context);
                                  } else {
                                    if (data.module_type.toLowerCase().contains(
                                      'help support',
                                    )) {
                                      context.push(
                                        '/ticket/${UserPreferences.email}',
                                      );
                                      await NotificationService.notificationSupportSeenService(
                                        data.id,
                                      );
                                    } else if (data.module_type
                                        .toLowerCase()
                                        .contains('dedicated mentor support')) {
                                      context.push(
                                        '/supportTicket/${UserPreferences.email}',
                                      );
                                      await NotificationService.notificationSupportSeenService(
                                        data.id,
                                      );
                                    } else {
                                      moduleNavigate(
                                        context: context,
                                        type: data.module_type,
                                        moduleName: data.module_name,
                                        page: 'notification',
                                      );
                                      await NotificationService.notificationSeenService(
                                        data.id,
                                      );
                                    }
                                  }
                                },
                                child: Container(
                                  margin: EdgeInsets.only(top: 8),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.1,
                                        ),
                                        spreadRadius: 2,
                                        blurRadius: 3,
                                        offset: Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      top: 10.0,
                                      left: 10.0,
                                      bottom: 5.0,
                                      right: 10.0,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Icon(
                                          Icons.notifications,
                                          size: height * 0.05,
                                          color: Themes.themeColor,
                                        ),
                                        SizedBox(width: width * 0.02),

                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.title,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                data.message,
                                                style: TextStyle(fontSize: 14),
                                                softWrap: true,
                                                overflow: TextOverflow.visible,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                )
                : notificationData.isNotification
                ? const Center(child: Text('No Notification...'))
                : const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
