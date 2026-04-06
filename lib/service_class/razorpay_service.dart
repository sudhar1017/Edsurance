import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_endpoints.dart';
import '../model_class/payment_history_model.dart';
import '../model_class/subscription_plan_model.dart';
import '../shared_preference/shared_preference.dart';

class RazPayService {
  static Future<String> razPayCreate(int amount) async {
    final token = await UserPreferences.getToken();

    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.razorPayCreateUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'amount': amount}),
      );
      print(amount);
      print(response.body);

      final jResponse = jsonDecode(response.body);

      if (jResponse['success']) {
        return jResponse['order']['id'];
      }
      return '';
    } catch (e) {
      throw Exception('Failed to get order Id: ${e.toString()}');
    }
  }

  static Future<void> razPayVerify(String paymentId, orderId, signature) async {
    final token = await UserPreferences.getToken();

    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.razorPayVerifyUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "razorpay_payment_id": paymentId,
          "razorpay_order_id": orderId,
          "razorpay_signature": signature,
        }),
      );

      print('${response.body}.....verifyresponse');
    } catch (e) {
      print(e);
    }
  }

  static Future<void> razPayDetails({
    String? orderId,
    String? paymentId,
    String? status,
    String? amount,
    String? signature,
    int? id,
  }) async {
    final token = await UserPreferences.getToken();
    final number = await UserPreferences.Number();

    try {
      final response = await http.post(
        Uri.parse(ApiEndPoints.razorPayDetailsUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "student_name": UserPreferences.name,
          "email": UserPreferences.email,
          "mobile_number": number,
          "order_id": orderId,
          "payment_id": paymentId,
          "status": status,
          "amount": amount,
          "signature_id": signature,
          "subscription_id": id,
        }),
      );

      final jResponse = jsonDecode(response.body);
      print('${response.body}.....detailResponse');
      print('${jResponse['success']}.......success');
      if (jResponse['success']) {
        if (jResponse.containsKey('subscription')) {
          final data = jResponse['subscription'];
          await UserPreferences.savePaidState(data['subscription']);
        }
      }

      print(UserPreferences.email);
    } catch (e) {
      print('${e.toString()}.....detailError');
    }
  }

  static Future<List<SubscriptionPlan>> subscriptionDetails() async {
    final token = await UserPreferences.getToken();

    try {
      final response = await http.get(
        Uri.parse(ApiEndPoints.subscriptionDetailsUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      final jResponse = jsonDecode(response.body);
      print('${response.body}.....subscriptionDetailsResponse');
      if (jResponse['statuscode'] == 200) {
        List<dynamic> data = jResponse['data'];
        if (data.isNotEmpty) {
          var subscription = jResponse['subscription'];
          List<SubscriptionPlan> plan =
              data.map((value) {
                value.addAll({'subscription': subscription});
                print(value);
                return SubscriptionPlan.fromJson(value);
              }).toList();

          return plan;
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<List<PaymentHistoryModel>> paymentHistory() async {
    final token = await UserPreferences.getToken();

    try {
      final response = await http.get(
        Uri.parse(ApiEndPoints.paymentHistoryUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      final jResponse = jsonDecode(response.body);
      print('$jResponse.....paymentHistoryResponse');
      if (jResponse['statuscode'] == 200) {
        List<dynamic> data = jResponse['data'];
        if (data.isNotEmpty) {
          List<PaymentHistoryModel> history =
              data.map((value) {
                print(value);
                return PaymentHistoryModel.fromJson(value);
              }).toList();

          return history;
        } else {
          return [];
        }
      }

      throw Exception(response.reasonPhrase);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
