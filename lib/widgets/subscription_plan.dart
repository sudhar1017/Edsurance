import 'package:edsurance_app/view/settings_view/razorpay.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/utils/html_unescape.dart';
import '../model_class/subscription_plan_model.dart';
import '../service_class/razorpay_service.dart';
import '../theme_colors/colors.dart';

class SubscriptionPlansPage extends StatefulWidget {
  const SubscriptionPlansPage({super.key});

  @override
  State<SubscriptionPlansPage> createState() => _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends State<SubscriptionPlansPage> {
  List<SubscriptionPlan> plans = [];
  @override
  void initState() {
    fetchData();
    super.initState();
  }

  void fetchData() async {
    final data = await RazPayService.subscriptionDetails();

    setState(() {
      plans = data;
    });
  }

  String convertDaysToYearMonth(int days) {
    final now = DateTime.now();
    final totalDaysInMonth = DateTime(now.year, now.month + 1, 0).day;
    print("Days in this month: $totalDaysInMonth");

    final startOfNextYear = DateTime(now.year + 1, 1, 1);
    final startOfThisYear = DateTime(now.year, 1, 1);
    final totalDaysInYear = startOfNextYear.difference(startOfThisYear).inDays;
    print("Days in this year: $totalDaysInYear");

    int years = days ~/ totalDaysInYear; // integer division
    int remainingDays = days % totalDaysInYear;

    int months = remainingDays ~/ totalDaysInMonth;
    int remaining = remainingDays % totalDaysInMonth;

    String result = '';
    if (years > 0) result += '$years year${years > 1 ? 's' : ''} ';
    if (months > 0) result += '$months month${months > 1 ? 's' : ''}';
    if (result.isEmpty) result = '$remaining day${remaining > 1 ? 's' : ''}';

    return result.trim();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    RazPay razPay = RazPay(context);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Subscription Details"),
          centerTitle: true,
        ),
        body:
            plans.isEmpty
                ? Center(child: CircularProgressIndicator())
                : Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: height * 0.18,
                    horizontal: width * 0.08,
                  ),
                  child: Card(
                    elevation: 12.0,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: height * 0.05),
                          child: Column(
                            // crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                plans[0].PlanName,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Themes.themeColor,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.currency_rupee,
                                    size: 30,
                                    color: Themes.themeColor,
                                  ),
                                  Text(
                                    plans[0].amount.replaceAll('₹', ''),
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Themes.themeColor,
                                    ),
                                  ),
                                  Text(
                                    ' + GST',
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: Themes.themeColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: height * 0.01,
                            horizontal: width * 0.02,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: height * 0.05),
                                child: Text(
                                  cleanHtml(plans[0].summary),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.access_time,
                                        size: 16,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        convertDaysToYearMonth(
                                          int.parse(plans[0].days),
                                        ),
                                        style: const TextStyle(
                                          fontSize: 15,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              if (!plans[0].PlanName.toLowerCase().contains(
                                'free',
                              ))
                                const SizedBox(height: 16),
                              if (!plans[0].PlanName.toLowerCase().contains(
                                'free',
                              ))
                                Padding(
                                  padding: EdgeInsets.only(top: height * 0.05),
                                  child: Center(
                                    child: SizedBox(
                                      width: width * 0.7,
                                      child: ElevatedButton(
                                        onPressed:
                                            plans[0].subscription == 1
                                                ? null
                                                : () {
                                                  var amt =
                                                      int.parse(plans[0].gst) /
                                                      100;
                                                  var total =
                                                      amt *
                                                      int.parse(
                                                        plans[0].amount,
                                                      );
                                                  int rounded = total.round();
                                                  print(rounded);
                                                  int totalAmount =
                                                      rounded +
                                                      int.parse(
                                                        plans[0].amount,
                                                      );
                                                  razPay.Pay(
                                                    totalAmount,
                                                    plans[0].id,
                                                  );
                                                },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Themes.themeColor,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "Subscribe",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (plans[0].subscription != 1)
                                Padding(
                                  padding: EdgeInsets.only(top: height * 0.05),
                                  child: Center(
                                    child: GestureDetector(
                                      onTap: () {
                                        context.go('/bottomNavigate');
                                      },
                                      child: const Text(
                                        "Continue With Complementary Plan",
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.blue,
                                          decoration: TextDecoration.underline,
                                          decorationColor: Colors.blue,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
      ),
    );
  }
}
