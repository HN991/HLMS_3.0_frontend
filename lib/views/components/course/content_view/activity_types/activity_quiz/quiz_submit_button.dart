import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class QuizSubmitButton extends StatelessWidget {
  final void Function() onPressed;

  const QuizSubmitButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppResponsive.isDesktop(context) ? 130.0 : 100.0,
      child: MaterialButton(
        color: AppColors.blue,
        hoverColor: AppColors.pink,
        highlightColor: AppColors.cleanPurple,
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
            AppString.submitAll,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_16_7.copyWith(color: AppColors.white)
                : AppText.title_14_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
