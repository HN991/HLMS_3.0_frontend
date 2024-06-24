import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class QuizAttemptButton extends StatelessWidget {
  final int userAttempts;
  final int inprogressStatus;
  final void Function() onPressed;

  const QuizAttemptButton({
    super.key,
    required this.userAttempts,
    required this.onPressed,
    required this.inprogressStatus,
  });

  @override
  Widget build(BuildContext context) {
    String attemptButtonText;
    if (userAttempts == 0) {
      attemptButtonText = AppString.attemptQuiz;
    } else if (userAttempts != 0 && inprogressStatus == 1) {
      attemptButtonText = AppString.continueLastAttempt;
    } else {
      attemptButtonText = AppString.reAttemptQuiz;
    }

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
            attemptButtonText,
            style: AppText.title_20_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
