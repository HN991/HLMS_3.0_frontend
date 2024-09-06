import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class QuizExitButton extends StatelessWidget {
  final void Function() onPressed;

  const QuizExitButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppResponsive.isDesktop(context) ? 130.0 : 116.0,
      child: MaterialButton(
        color: AppColors.white,
        hoverColor: AppColors.lavanderLight,
        highlightColor: AppColors.white,
        splashColor: AppColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.0),
          side: const BorderSide(
            color: AppColors.ceruleanBlue,
            width: 1.0,
          ),
        ),
        elevation: 0.0,
        highlightElevation: 0.0,
        hoverElevation: 0.0,
        onPressed: onPressed,
        child: Center(
          child: Text(
            AppString.exitFromQuiz,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_15_5.copyWith(color: AppColors.black)
                : AppText.title_13_5.copyWith(color: AppColors.black),
          ),
        ),
      ),
    );
  }
}
