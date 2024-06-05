import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class QuizAttemptButton extends StatelessWidget {
  final int userAttempts;
  final void Function() onPressed;

  const QuizAttemptButton({
    super.key,
    required this.userAttempts,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.2,
      child: MaterialButton(
        color: AppColors.blue,
        hoverColor: AppColors.denimBlue,
        highlightColor: AppColors.blue,
        splashColor: AppColors.transparent,
        height: 55.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.0),
        ),
        elevation: 0.0,
        highlightElevation: 0.0,
        hoverElevation: 0.0,
        onPressed: onPressed,
        child: Center(
          child: Text(
            userAttempts == 0 ? AppString.attemptQuiz : AppString.reAttemptQuiz,
            style: AppText.title_20_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
