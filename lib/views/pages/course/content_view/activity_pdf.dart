import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import 'package:pdfx/pdfx.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText, PdfHeader, PdfServiceImpl;

class ActivityPdf extends StatefulWidget {
  final String pdfURL;
  const ActivityPdf({super.key, required this.pdfURL});

  @override
  State<ActivityPdf> createState() => _ActivityPdfState();
}

class _ActivityPdfState extends State<ActivityPdf> {
  WebViewController? controller;
  PdfControllerPinch? pdfControllerPinch;
  bool isLoading = true;
  bool isMobile = false;
  int totalPages = 0;
  int currentPage = 1;

  final pdfService = PdfServiceImpl();

  @override
  void initState() {
    super.initState();
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      isMobile = true;
      _loadPdfFromNetwork(widget.pdfURL);
    } else {
      controller = WebViewController()..loadRequest(Uri.parse(widget.pdfURL));
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadPdfFromNetwork(String url) async {
    try {
      final pdfData = await pdfService.fetchPdf(url);
      pdfControllerPinch = PdfControllerPinch(
        document: PdfDocument.openData(pdfData),
      );
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      // Handle the error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  Text(
                    AppString.loading,
                    style: AppText.title_12_3
                        .copyWith(color: AppColors.antiflashWhite),
                  ),
                ],
              ),
            )
          : isMobile
              ? Container(
                  color: AppColors.black,
                  child: Column(
                    children: [
                      PdfHeader(
                          totalPages: totalPages,
                          pdfControllerPinch: pdfControllerPinch,
                          currentPage: currentPage),
                      Expanded(
                        child: PdfViewPinch(
                          controller: pdfControllerPinch!,
                          scrollDirection: Axis.horizontal,
                          onDocumentLoaded: (doc) {
                            setState(() {
                              totalPages = doc.pagesCount;
                            });
                          },
                          onPageChanged: (page) {
                            setState(() {
                              currentPage = page;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.black,
                  ),
                  width: double.infinity,
                  child: Center(
                    child: WebViewWidget(controller: controller!),
                  ),
                ),
    );
  }
}
