class ApiEndPoints {
  static const String baseUrl =
      'https://phplaravel-1462314-6256915.cloudwaysapps.com';
  static const String signUpUrl = '$baseUrl/api/register'; //
  static const String googleSignInUrl = '$baseUrl/api/google-signin'; //
  static const String otpUrl = '$baseUrl/api/verifyotp'; //
  static const String resendOtpUrl = '$baseUrl/api/resendotp'; //
  static const String signInUrl = '$baseUrl/api/login'; //
  static const String informationUrl = '$baseUrl/api/studentlist/create'; //
  static const String moduleListUrl = '$baseUrl/api/module-list'; //
  static const String topicListUrl = '$baseUrl/api/module-single-list'; //
  static const String signOutUrl = '$baseUrl/api/auth-logout'; //
  static const String forgetPasswordUrl = '$baseUrl/api/forget-password'; //
  static const String searchUrl = '$baseUrl/api/search'; //
  static const String meetingUrl = '$baseUrl/api/meeting-list'; //
  static const String bannerUrl = '$baseUrl/api/banner-list'; //
  static const String changePassword = '$baseUrl/api/change-password'; //
  static const String assessmentContent = '$baseUrl/api/assessment-title'; //
  static const String quiz = '$baseUrl/api/assessment'; //
  static const String resultUrl = '$baseUrl/api/result'; //
  static const String retestUrl = '$baseUrl/api/retest'; //
  static const String complementaryUrl = '$baseUrl/api/complementary-list'; //
  static const String complementarySingleUrl =
      '$baseUrl/api/complementary-single-list'; //
  static const String profile_edit = '$baseUrl/api/profile-edit'; //
  static const String profile_update = '$baseUrl/api/profile-update'; //
  static const String institutionUrl = '$baseUrl/api/institution-list'; //
  static const String countryUrl = '$baseUrl/api/country-list'; //
  static const String stateUrl = '$baseUrl/api/state-list'; //
  static const String districtUrl = '$baseUrl/api/district-list'; //
  static const String cityUrl = '$baseUrl/api/city-list'; //
  static const String classUrl = '$baseUrl/api/class-list';
  static const String institutionBoardUrl = '$baseUrl/api/institution-board'; //
  // 'static const String classListUrl = '$baseUrl/api/institution-board'';
  static const String botUrl = '$baseUrl/api/bot-list'; //
  static const String helpCentreUrl = '$baseUrl/api/help-support'; //
  static const String helpTicketUrl = '$baseUrl/api/help-support-list';
  static const String mentorSupportUrl =
      '$baseUrl/api/dedicated-mentor-support'; //
  static const String mentorTicketUrl = '$baseUrl/api/dedicated-mentor-list'; //
  static const String notificationUrl = '$baseUrl/api/notification'; //
  static const String notificationSeenUrl = '$baseUrl/api/read-notification';
  static const String notificationSupportSeenUrl =
      '$baseUrl/api/read-support-notification';
  static const String notificationSupportUrl =
      '$baseUrl/api/support-notification';
  static const String razorPayCreateUrl = '$baseUrl/api/razorpay/create-order';
  static const String razorPayVerifyUrl =
      '$baseUrl/api/razorpay/verify-payment';
  static const String razorPayDetailsUrl =
      '$baseUrl/api/razorpay/payment-details';
  static const String subscriptionDetailsUrl =
      '$baseUrl/api/subscription-details';
  static const String paymentHistoryUrl = '$baseUrl/api/payment-history';
}
