import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../core/utils/student_profile_controller.dart';
import '../../service_class/razorpay_service.dart';
import '../../shared_preference/shared_preference.dart';

class RazPay {
  final BuildContext context;
  int? amount;
  String? id;
  int? subscriptionId;

  RazPay(this.context);
  Future<void> Pay(int amount, int subscriptionId) async {
    this.amount = amount;
    this.subscriptionId = subscriptionId;

    Razorpay razorpay = Razorpay();

    id = await RazPayService.razPayCreate(amount);
    final number = await UserPreferences.Number();
    var options = {
      'key': 'rzp_test_RQ5ESwyMgpPMpw',
      'amount': this.amount,
      'name': 'Edsurance',
      'description': 'Prime',
      'order_id': id,
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': number, 'email': UserPreferences.email},
      'external': {
        'wallets': ['paytm'],
      },
    };
    print(number);
    print(UserPreferences.email);

    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
    razorpay.open(options);
    await RazPayService.subscriptionDetails();
  }

  // void handlePaymentErrorResponse(PaymentFailureResponse response) async {
  //
  //   context.push('/paymentFailure');
  //   await RazPayService.razPayDetails(
  //     orderId: id,
  //     status: 'Failed',
  //     amount: this.amount.toString(),
  //   );
  // }

  Future<void> handlePaymentSuccessResponse(
    PaymentSuccessResponse response,
  ) async {
    context.push('/paymentSuccess');
    await RazPayService.razPayVerify(
      response.paymentId!,
      response.orderId,
      response.signature,
    );

    await RazPayService.razPayDetails(
      orderId: response.orderId!,
      paymentId: response.paymentId!,
      status: "Paid",
      amount: amount.toString(),
      signature: response.signature!,
      id: subscriptionId!,
    );

    print('${response.paymentId!},${response.orderId},${response.signature}');
  }

  void handleExternalWalletSelected(ExternalWalletResponse response) async {
    await RazPayService.razPayDetails(
      orderId: id,
      status: 'Pending',
      amount: this.amount.toString(),
    );
    showAlertDialog(
      context,
      "External Wallet Selected",
      "${response.walletName}",
    );
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    // set up the buttons
    Widget continueButton = ElevatedButton(
      child: const Text("Continue"),
      onPressed: () {},
    );
    // set up the AlertDialog
    AlertDialog alert = AlertDialog(title: Text(title), content: Text(message));
    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
