import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:flutter/material.dart';

import '../model_class/payment_history_model.dart';
import '../service_class/razorpay_service.dart';

class PaymentHistory extends StatefulWidget {
  const PaymentHistory({super.key});

  @override
  State<PaymentHistory> createState() => _PaymentHistoryState();
}

class _PaymentHistoryState extends State<PaymentHistory> {
  List<PaymentHistoryModel> history = [];

  bool _isData = false;

  @override
  void initState() {
    fetchData();
    super.initState();
  }

  Future<void> _sharePaymentCard(GlobalKey cardKey) async {
    try {
      // find the boundary
      final boundary =
          cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      // convert widget to image
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (byteData == null) {
        throw Exception('Failed to convert to bytes');
      }

      // ✅ get bytes correctly
      final Uint8List pngBytes = byteData.buffer.asUint8List();

      // create a temp file
      final Directory tempDir = await getTemporaryDirectory();
      final File file = File(
        '${tempDir.path}/payment_receipt_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(pngBytes, flush: true);

      // ✅ create share parameters (latest Share Plus syntax)
      final params = ShareParams(
        text: 'Payment receipt',
        files: [XFile(file.path)],
      );

      // ✅ share
      await SharePlus.instance.share(params);
    } catch (e) {
      debugPrint('Share error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to share receipt')),
        );
      }
    }
  }

  void fetchData() async {
    final data = await RazPayService.paymentHistory();
    if (data.isNotEmpty) {
      setState(() {
        history = data;
      });
    } else {
      setState(() {
        _isData = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Payment History"), centerTitle: true),
        body:
            history.isNotEmpty
                ? ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: history.length,
                  itemBuilder: (context, index) {
                    final cardKey = GlobalKey();
                    final paymentHistory = history[index];
                    return RepaintBoundary(
                      key: cardKey,
                      child: Card(
                        elevation: 5,
                        color: Colors.white,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 16,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.name}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Email',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.email}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Mobile Number',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.number}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Amount',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ':  ₹ ${paymentHistory.amount}',
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Status',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.status}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Payment Mode',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ':  ${paymentHistory.paymentMode}',
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Order ID',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.orderId}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Payment ID',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ':  ${paymentHistory.paymentId}',
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Paid Date',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(':  ${paymentHistory.date}'),
                                  ),
                                ],
                              ),
                              SizedBox(height: screen.height * 0.005),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: screen.width * 0.3,

                                    child: Text(
                                      'Valid Till',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      ':  ${paymentHistory.expiryDate}',
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      WidgetsBinding.instance
                                          .addPostFrameCallback((_) {
                                            _sharePaymentCard(cardKey);
                                          });
                                    },
                                    icon: Icon(Icons.share),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                )
                : _isData
                ? Center(child: Text('No History...'))
                : Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
