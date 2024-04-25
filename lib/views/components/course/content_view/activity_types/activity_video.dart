import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors;

class ActivityVideo extends StatefulWidget {
  final String videoURL;
  const ActivityVideo({super.key, required this.videoURL});

  @override
  State<ActivityVideo> createState() => _ActivityVideoState();
}

class _ActivityVideoState extends State<ActivityVideo> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()..loadRequest(Uri.parse(widget.videoURL));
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
