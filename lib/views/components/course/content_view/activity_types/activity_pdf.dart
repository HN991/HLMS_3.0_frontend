import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors;

class ActivityPdf extends StatefulWidget {
  final String pdfURL;
  const ActivityPdf({super.key, required this.pdfURL});

  @override
  State<ActivityPdf> createState() => _ActivityPdfState();
}

class _ActivityPdfState extends State<ActivityPdf> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()..loadRequest(Uri.parse(widget.pdfURL));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.black,
        ),
        width: double.infinity,
        child: Center(
          child: WebViewWidget(controller: controller),
        ),
      ),
    );
  }
}
