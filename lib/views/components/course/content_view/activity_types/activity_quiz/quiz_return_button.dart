import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class QuizReturnButton extends StatelessWidget {
  final void Function() onPressed;
  final bool isReview;

  const QuizReturnButton({
    super.key,
    required this.onPressed,
    this.isReview = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppResponsive.isDesktop(context) ? 164.0 : 130.5,
      child: MaterialButton(
        color: AppColors.blue,
        hoverColor: AppColors.denimBlue,
        highlightColor: AppColors.blue,
        splashColor: AppColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.0),
        ),
        elevation: 0.0,
        highlightElevation: 0.0,
        hoverElevation: 0.0,
        onPressed: onPressed,
        child: Center(
          child: Text(
            isReview ? AppString.finishReview : AppString.returnToAttempt,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_7.copyWith(color: AppColors.white)
                : AppText.title_12_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
