class PaymentHistoryModel {
  final String name;
  final String email;
  final String number;
  final String amount;
  final String status;
  final String paymentMode;
  final String orderId;
  final String paymentId;
  final String date;
  final String expiryDate;

  PaymentHistoryModel( {
    required this.name,
    required this.email,
    required this.number,
    required this.amount,
    required this.status,
    required this.paymentMode,
    required this.orderId,
    required this.paymentId,
    required this.date,
    required this.expiryDate,
  });

  factory PaymentHistoryModel.fromJson(Map<String, dynamic> json) {
    return PaymentHistoryModel(
      name: json['student_name'],
      email: json['email'],
      number: json['mobile_number'],
      amount: json['amount'],
      status: json['status'],
      paymentMode: json['payment_mode'],
      orderId: json['order_id'],
      paymentId: json['payment_id'],
      date: json['date'],
      expiryDate: json['expiry_date'],
    );
  }
}
