import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class QuizAttemptButton extends StatefulWidget {
  final int userAttempts;
  final int inprogressStatus;
  final void Function(int attemptId, int attemptNo) onPressed;
  final Future<Map<String, int>> Function(int quizId)? quizStartMethod;
  final int quizId;
  final int attemptId;
  final int attemptNo;

  const QuizAttemptButton({
    super.key,
    required this.userAttempts,
    required this.onPressed,
    required this.inprogressStatus,
    this.quizStartMethod,
    required this.quizId,
    required this.attemptId,
    required this.attemptNo,
  });

  @override
  State<QuizAttemptButton> createState() => _QuizAttemptButtonState();
}

class _QuizAttemptButtonState extends State<QuizAttemptButton> {
  late int attemptId;
  late int attemptNo;

  @override
  void initState() {
    super.initState();
    attemptId = widget.attemptId;
    attemptNo = widget.attemptNo;
  }

  @override
  Widget build(BuildContext context) {
    String attemptButtonText;
    if (widget.userAttempts == 0) {
      attemptButtonText = AppString.attemptQuiz;
    } else if (widget.userAttempts != 0 && widget.inprogressStatus == 1) {
      attemptButtonText = AppString.continueLastAttempt;
    } else {
      attemptButtonText = AppString.reAttemptQuiz;
    }

    return SizedBox(
      width: AppResponsive.isDesktop(context)
          ? MediaQuery.of(context).size.width * 0.2
          : MediaQuery.of(context).size.width * 0.7,
      child: MaterialButton(
        color: AppColors.blue,
        hoverColor: AppColors.denimBlue,
        highlightColor: AppColors.blue,
        splashColor: AppColors.transparent,
        height: AppResponsive.isDesktop(context) ? 55.0 : 33.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.0),
        ),
        elevation: 0.0,
        highlightElevation: 0.0,
        hoverElevation: 0.0,
        onPressed: () async {
          if (!(widget.userAttempts != 0 && widget.inprogressStatus == 1) &&
              widget.quizStartMethod != null) {
            final result = await widget.quizStartMethod!(widget.quizId);

            setState(() {
              if (attemptId == 0) {
                attemptId = result['attemptId']!;
              }
              if (attemptNo == 0) {
                attemptNo = result['attemptNo']!;
              }
            });
          }
          widget.onPressed(attemptId, attemptNo);
        },
        child: Center(
          child: Text(
            attemptButtonText,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_20_7.copyWith(color: AppColors.white)
                : AppText.title_14_7.copyWith(color: AppColors.white),
          ),
        ),
      ),
    );
  }
}
