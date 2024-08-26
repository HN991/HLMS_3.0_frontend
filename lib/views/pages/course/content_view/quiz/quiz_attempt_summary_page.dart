import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        AppResponsive,
        AttemptSummary,
        CompletionApi,
        CompletionProvider,
        QuizAttemptPage,
        QuizExitButton,
        QuizFinishButton,
        QuizMainApi,
        QuizMainProvider,
        QuizReturnButton,
        QuizTimer;

class QuizAttemptSummaryPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final int attemptId;
  final String timeLimit;
  final int attemptFinishTime;
  final VoidCallback onExit;
  final String closesTime;
  final int quizId;
  final int attemptNo;

  const QuizAttemptSummaryPage({
    super.key,
    required this.courseId,
    required this.activityId,
    required this.timeLimit,
    required this.attemptFinishTime,
    required this.onExit,
    required this.closesTime,
    required this.attemptId,
    required this.quizId,
    required this.attemptNo,
  });

  @override
  State<QuizAttemptSummaryPage> createState() => _QuizAttemptSummaryPageState();
}

class _QuizAttemptSummaryPageState extends State<QuizAttemptSummaryPage> {
  bool loadQuizSummaryWindow = false;
  bool loadQuizAttemptWindow = false;
  bool completionState = true;

  void toggleLoadQuizSummaryWindow() {
    setState(() {
      loadQuizSummaryWindow = !loadQuizSummaryWindow;
    });
  }

  void toggleLoadQuizAttemptWindow() {
    setState(() {
      loadQuizAttemptWindow = !loadQuizAttemptWindow;
    });
  }

  Future<void> _saveQuizAndExit({bool timeUp = false}) async {
    try {
      final quizSaveExitProvider =
          Provider.of<QuizMainProvider>(context, listen: false);
      final completionProvider =
          Provider.of<CompletionProvider>(context, listen: false);

      await quizSaveExitProvider.fetchQuizData(
        attemptId: widget.attemptId,
        api: QuizMainApi.modQuizProcessAttempt,
        finishAttempt: 1,
        forceFetch: true,
        timeUp: timeUp ? 1 : null,
      );

      await completionProvider.fetchCompletionData(
        courseId: widget.courseId,
        api: CompletionApi.coreCompletionGetActivitiesCompletionStatus,
        forceFetch: true,
      );

      if (completionProvider.completionStatus.isNotEmpty) {
        try {
          final matchingActivity =
              completionProvider.completionStatus.firstWhere(
            (activity) => activity.cmid == widget.activityId,
          );
          if ((matchingActivity.details!.any((detail) =>
              detail.rulename == 'completionpassgrade' &&
              detail.rulevalue?.status == 3))) {
            completionState = false;
          }
        } catch (e) {
          // Handle the error if necessary
        }
      }

      if (completionState != false) {
        await completionProvider.fetchCompletionData(
          cmid: widget.activityId,
          api: CompletionApi.coreCompletionOverrideActivityCompletionStatus,
          forceFetch: true,
        );
      }

      widget.onExit();
      toggleLoadQuizSummaryWindow();
    } catch (e) {
      // print('Error saving quiz and exiting: $e');
    }
  }

  void _handleTimeOver() async {
    await _saveQuizAndExit(timeUp: true);
  }

  @override
  Widget build(BuildContext context) {
    return !loadQuizSummaryWindow && !loadQuizAttemptWindow
        ? Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    bottom: AppResponsive.isDesktop(context) ? 15.0 : 10.0),
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 35.0 : 25.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.timeLimit != '')
                        QuizTimer(
                          endtime: widget.attemptFinishTime,
                          onTimeOver: _handleTimeOver,
                        ),
                      if (widget.timeLimit == '') Container(),
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20.0,
                            ),
                            child: QuizExitButton(
                              onPressed: () {
                                widget.onExit();
                                toggleLoadQuizSummaryWindow();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Container(
                    color: AppColors.white,
                    child: Padding(
                      padding: AppResponsive.isDesktop(context)
                          ? const EdgeInsets.all(20.0)
                          : const EdgeInsets.all(10.0),
                      child: AttemptSummary(
                        timeLimit: widget.timeLimit,
                        attemptFinishTime: widget.attemptFinishTime,
                        closesTime: widget.closesTime,
                        attemptId: widget.attemptId,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: AppResponsive.isDesktop(context)
                    ? const EdgeInsets.only(top: 15.0)
                    : const EdgeInsets.only(top: 10.0),
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 38.0 : 28.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      QuizReturnButton(
                        onPressed: () {
                          toggleLoadQuizAttemptWindow();
                        },
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: AppResponsive.isDesktop(context) ? 30.0 : 15.0,
                        ),
                        child: QuizFinishButton(
                          onPressed: () async {
                            await _saveQuizAndExit();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        : loadQuizAttemptWindow
            ? QuizAttemptPage(
                courseId: widget.courseId,
                activityId: widget.activityId,
                timeLimit: widget.timeLimit,
                onExit: widget.onExit,
                attemptId: widget.attemptId,
                attemptNo: widget.attemptNo,
                quizId: widget.quizId,
                closesTime: widget.closesTime,
              )
            : ActivityQuizMainPage(
                courseId: widget.courseId,
                activityId: widget.activityId,
              );
  }
}
