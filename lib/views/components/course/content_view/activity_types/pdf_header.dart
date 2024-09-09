import 'package:flutter/material.dart';

import 'package:pdfx/pdfx.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class PdfHeader extends StatelessWidget {
  final int totalPages;
  final PdfControllerPinch? pdfControllerPinch;
  final int currentPage;

  const PdfHeader({
    super.key,
    required this.totalPages,
    required this.pdfControllerPinch,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26.0,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              '${AppString.totalPages}: $totalPages',
              style:
                  AppText.title_12_3.copyWith(color: AppColors.antiflashWhite),
            ),
          ),
          IconButton(
              onPressed: () {
                pdfControllerPinch!.previousPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.linear);
              },
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.antiflashWhite,
                size: 20.0,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Text(
              '${AppString.currentPage}: $currentPage',
              style:
                  AppText.title_12_3.copyWith(color: AppColors.antiflashWhite),
            ),
          ),
          IconButton(
              onPressed: () {
                pdfControllerPinch!.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.linear);
              },
              icon: const Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.antiflashWhite,
                size: 20.0,
              )),
        ],
      ),
    );
  }
}
