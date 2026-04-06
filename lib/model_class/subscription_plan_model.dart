class SubscriptionPlan {
  final String PlanName;
  final String amount;
  final String days;
  final String summary;
  final int id;
  final int subscription;
  final String gst;

  SubscriptionPlan({
    required this.PlanName,
    required this.amount,
    required this.days,
    required this.summary,
    required this.id,
    required this.subscription,
    required this.gst,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      PlanName: json['plan_name'],
      amount: json['amount'],
      days: json['days'],
      summary: json['summary'],
      id: json['id'],
      subscription: json['subscription'],
      gst: json['gst'],
    );
  }
}
