import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../config/api_endpoints.dart';

class PdfViewerScreen extends StatelessWidget {
  final String pdfUrl;
  final String pdfName;

  const PdfViewerScreen({super.key, required this.pdfUrl, required this.pdfName});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_outlined),
          ),
          title:  Text(pdfName)
        ),
        body: Container(
          color: Colors.white, // ensures full white background
          width: double.infinity,
          height: double.infinity,
          child: SfPdfViewer.network(
            '${ApiEndPoints.baseUrl}/$pdfUrl', // use the actual pdfUrl instead of hardcoding
            enableDoubleTapZooming: true,
          ),
        ),
      ),
    );
  }
}
