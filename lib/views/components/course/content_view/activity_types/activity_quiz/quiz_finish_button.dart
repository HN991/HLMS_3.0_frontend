import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class QuizFinishButton extends StatelessWidget {
  final void Function() onPressed;

  const QuizFinishButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 169.0,
      child: MaterialButton(
        color: AppColors.pink,
        hoverColor: AppColors.cleanPurple,
        highlightColor: AppColors.pink200,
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
            AppString.submitAllAndFinish,
            style: AppText.title_16_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
