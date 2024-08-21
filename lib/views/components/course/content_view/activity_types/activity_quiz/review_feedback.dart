import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText;

class ReviewFeedback extends StatelessWidget {
  final String feedbackText;
  final bool? isComment;

  const ReviewFeedback({
    super.key,
    required this.feedbackText,
    this.isComment = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppResponsive.isDesktop(context)
          ? const EdgeInsets.only(left: 45.0, bottom: 20.0)
          : const EdgeInsets.only(left: 8.0, bottom: 10.0),
      child: SizedBox(
        width: double.infinity,
        child: Container(
          decoration: BoxDecoration(
            color: (isComment == true)
                ? AppColors.nebula
                : AppColors.antiflashWhite,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15.0, 12.0, 15.0, 12.0),
            child: Text(
              feedbackText,
              style: AppResponsive.isDesktop(context)
                  ? AppText.title_14_4.copyWith(color: AppColors.black)
                  : AppText.title_12_4.copyWith(color: AppColors.black),
            ),
          ),
        ),
      ),
    );
  }
}
