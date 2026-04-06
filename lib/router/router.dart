import 'package:edsurance_app/view/assessment_view/assessment_view.dart';
import 'package:edsurance_app/view/assessment_view/quiz_view.dart';
import 'package:edsurance_app/view/information_view/basic_information.dart';
import 'package:edsurance_app/view/information_view/institution_info_vew.dart';
import 'package:edsurance_app/view/information_view/parent_info_view.dart';
import 'package:edsurance_app/view/information_view/sibling_info_view.dart';
import 'package:edsurance_app/view/settings_view/dedicated_mentor_support.dart';
import 'package:edsurance_app/view/settings_view/settings.dart';
import 'package:edsurance_app/view/settings_view/support_ticket.dart';
import 'package:edsurance_app/view/sign_view/sign_in.dart';
import 'package:edsurance_app/view/sign_view/sign_up.dart';
import 'package:edsurance_app/view/typesof_modules_view/100_Ebook_view.dart';
import 'package:edsurance_app/view/typesof_modules_view/webview_view/webview.dart';
import 'package:edsurance_app/widgets/payment_history.dart';
import 'package:edsurance_app/widgets/payment_successful.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import '../bottomnavigate_view.dart';
import '../seeAll_view.dart';
import '../view/assessment_view/assessment_content_view.dart';
import '../view/assessment_view/assessment_topic_view.dart';
import '../view/assessment_view/result_view.dart';
import '../view/information_view/splash_screen_view/splash_screen_view.dart';
import '../view/notification/notification.dart';
import '../view/settings_view/help_centre.dart';
import '../view/settings_view/help_ticket_.dart';
import '../view/sign_view/change_password_view.dart';
import '../view/sign_view/email_otp_view.dart';
import '../view/sign_view/forget_password_view.dart';
import '../view/sign_view/password_successful_view.dart';
import '../view/typesof_modules_view/art_of_parenting_view.dart';
import '../view/typesof_modules_view/job_opportunity_view.dart';
import '../view/typesof_modules_view/motivational_qoutes-view.dart';
import '../view/typesof_modules_view/power_talks_view.dart';
import '../view/typesof_modules_view/video_counselling_view.dart';
import '../widgets/payment_failure.dart';
import '../widgets/subscription_plan.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return SplashScreen();
      },
    ),
    GoRoute(
      path: '/signIn',
      builder: (BuildContext context, GoRouterState state) {
        return SignIn();
      },
    ),

    GoRoute(
      path: '/signup',
      builder: (BuildContext context, GoRouterState state) {
        return SignUpView();
      },
    ),
    GoRoute(
      path: '/email/:emailId/:page',
      builder: (BuildContext context, GoRouterState state) {
        final email = state.pathParameters['emailId']!;
        final page = state.pathParameters['page']!;
        return EmailOtpView(email: email, page: page);
      },
    ),
    GoRoute(
      path: '/forgetPassword',
      builder: (BuildContext context, GoRouterState state) {
        return ForgetPasswordView();
      },
    ),
    GoRoute(
      path: '/changePassword/:email',
      builder: (BuildContext context, GoRouterState state) {
        final email = state.pathParameters['email']!;
        return ChangePasswordView(email: email);
      },
    ),
    GoRoute(
      path: '/passwordSuccess/:message',
      builder: (BuildContext context, GoRouterState state) {
        final message = state.pathParameters['message']!;
        return PasswordSuccessful(message: message);
      },
    ),
    GoRoute(
      path: '/basic',
      builder: (BuildContext context, GoRouterState state) {
        final from = state.uri.queryParameters['from'];

        return BasicInformation(signUpFrom: from);
      },
    ),
    GoRoute(
      path: '/institution',
      builder: (BuildContext context, GoRouterState state) {
        return InstitutionInfoVew();
      },
    ),
    GoRoute(
      path: '/parent',
      builder: (BuildContext context, GoRouterState state) {
        return ParentInfoView();
      },
    ),
    GoRoute(
      path: '/sibling',
      builder: (BuildContext context, GoRouterState state) {
        return SiblingInfoView();
      },
    ),
    GoRoute(
      path: '/bottomNavigate',
      builder: (BuildContext context, GoRouterState state) {
        final pageNo = state.uri.queryParameters['pageNo'];
        return BottomNavigateView(pageNo: pageNo);
      },
    ),
    GoRoute(
      path: '/notification',
      builder: (BuildContext context, GoRouterState state) {
        return NotificationView();
      },
    ),
    GoRoute(
      path: '/seeAll',
      builder: (BuildContext context, GoRouterState state) {
        return SeeAllView();
      },
    ),
    GoRoute(
      path: '/ebook/:name/:page/:type',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final page = state.pathParameters['page']!;
        final type = state.pathParameters['type']!;
        final complementary = state.uri.queryParameters['complementary'];
        return EbookView(
          name: name,
          page: page,
          complementary: complementary,
          type: type,
        );
      },
    ),
    GoRoute(
      path: '/motivational/:name/:page/:type',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final page = state.pathParameters['page']!;
        final type = state.pathParameters['type']!;
        return MotivationalQuotes(name: name, page: page, type: type);
      },
    ),
    GoRoute(
      path: '/artOfParenting/:name/:page/:type',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final page = state.pathParameters['page']!;
        final type = state.pathParameters['type']!;
        final complementary = state.uri.queryParameters['complementary'];
        return ArtOfParentingView(
          name: name,
          page: page,
          type: type,
          complementary: complementary,
        );
      },
    ),
    GoRoute(
      path: '/powerTalks/:name/:page/:type',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final page = state.pathParameters['page']!;
        final type = state.pathParameters['type']!;
        return PowerTalksScreen(name: name, page: page, type: type);
      },
    ),
    GoRoute(
      path: '/videoCounseling/:name/:type/:page',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final page = state.pathParameters['page']!;
        final type = state.pathParameters['type']!;
        return VideoCounseling(name: name, type: type, page: page);
      },
    ),
    GoRoute(
      path: '/webView/:title/:page',
      builder: (BuildContext context, GoRouterState state) {
        final title = state.pathParameters['title']!;
        final page = state.pathParameters['page']!;
        final url = state.uri.queryParameters['url'];
        return WebViewPage(url: url!, title: title, page: page);
      },
    ),
    GoRoute(
      path: '/jobOpportunity/:name/:type/:page',
      builder: (BuildContext context, GoRouterState state) {
        final name = state.pathParameters['name']!;
        final type = state.pathParameters['type']!;
        final page = state.pathParameters['page']!;
        return JobOpportunity(name: name, type: type, page: page);
      },
    ),
    GoRoute(
      path: '/assessment',
      builder: (BuildContext context, GoRouterState state) {
        return AssessmentView();
      },
    ),
    GoRoute(
      path: '/assessmentTopic/:topicName/:page',
      builder: (BuildContext context, GoRouterState state) {
        final topicName = state.pathParameters['topicName']!;
        final page = state.pathParameters['page']!;
        return AssessmentTopicView(moduleName: topicName, page: page);
      },
    ),
    GoRoute(
      path: '/assessmentContent/:topicName/:moduleName',
      builder: (BuildContext context, GoRouterState state) {
        final topicName = state.pathParameters['topicName']!;
        final moduleName = state.pathParameters['moduleName']!;
        return AssessmentContentView(topic: topicName, moduleName: moduleName);
      },
    ),
    GoRoute(
      path: '/quiz/:title/:id/:duration/:description/:moduleName/:reQuiz',
      builder: (BuildContext context, GoRouterState state) {
        final title = state.pathParameters['title']!;
        final id = state.pathParameters['id']!;
        final duration = state.pathParameters['duration']!;
        final description = state.pathParameters['description']!;
        final moduleName = state.pathParameters['moduleName']!;
        final reQuiz = state.pathParameters['reQuiz']!;
        return QuizView(
          title: title,
          id: id,
          duration: int.parse(duration),
          description: description,
          moduleName: moduleName,
          reQuiz: reQuiz,
        );
      },
    ),
    GoRoute(
      path: '/assessmentResult/:id/:topic',
      builder: (BuildContext context, GoRouterState state) {
        final id = state.pathParameters['id']!;
        final topic = state.pathParameters['topic']!;
        return AssessmentResultView(id: int.parse(id), topic: topic);
      },
    ),
    GoRoute(
      path: '/settings',
      builder: (BuildContext context, GoRouterState state) {
        return SettingsView();
      },
    ),
    GoRoute(
      path: '/helpCenter',
      builder: (BuildContext context, GoRouterState state) {
        return HelpCenter();
      },
    ),
    GoRoute(
      path: '/ticket/:email',
      builder: (BuildContext context, GoRouterState state) {
        final email = state.pathParameters['email']!;
        return HelpTicketTrack(email: email);
      },
    ),
    GoRoute(
      path: '/support',
      builder: (BuildContext context, GoRouterState state) {
        return MentorSupport();
      },
    ),
    GoRoute(
      path: '/supportTicket/:email',
      builder: (BuildContext context, GoRouterState state) {
        final email = state.pathParameters['email']!;
        return SupportTicketTrack(email: email);
      },
    ),
    GoRoute(
      path: '/paymentSuccess',
      builder: (BuildContext context, GoRouterState state) {
        return PaymentSuccessAnimated();
      },
    ),
    GoRoute(
      path: '/subscriptionPlan',
      builder: (BuildContext context, GoRouterState state) {
        return SubscriptionPlansPage();
      },
    ),
    GoRoute(
      path: '/paymentHistory',
      builder: (BuildContext context, GoRouterState state) {
        return PaymentHistory();
      },
    ),
  ],
);
