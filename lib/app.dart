import 'package:edsurance_app/controller/Notification_controller.dart';
import 'package:edsurance_app/controller/alert_controller.dart';
import 'package:edsurance_app/controller/ticket_track_controller.dart';
import 'package:edsurance_app/router/router.dart';
import 'package:edsurance_app/theme_colors/app_Theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controller/assessment_controller.dart';
import 'controller/change_password_controller.dart';
import 'controller/information_controller.dart';
import 'controller/meeting_controller.dart';
import 'controller/module_controller.dart';
import 'controller/quiz_controller.dart';
import 'controller/topic_controller.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => InformationController()),
        ChangeNotifierProvider(create: (_) => ModuleListController()),
        ChangeNotifierProvider(create: (_) => TopicController()),
        ChangeNotifierProvider(create: (_) => MeetingController()),
        ChangeNotifierProvider(create: (_) => AlertController()),
        ChangeNotifierProvider(create: (_) => ChangePasswordController()),
        ChangeNotifierProvider(create: (_) => AssessmentController()),
        ChangeNotifierProvider(create: (_) => QuizController()),
        ChangeNotifierProvider(create: (_) => TicketTrackController()),
        ChangeNotifierProvider(create: (_) => NotificationController()),
      ],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,

        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
