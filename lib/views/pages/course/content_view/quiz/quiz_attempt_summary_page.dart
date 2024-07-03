import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        AttemptSummary,
        QuizExitButton,
        QuizFinishButton,
        QuizReturnButton,
        QuizTimer;

class QuizAttemptSummaryPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final String timeLimit;
  final int attemptFinishTime;
  final VoidCallback onExit;
  final String closesTime;

  const QuizAttemptSummaryPage({
    super.key,
    required this.courseId,
    required this.activityId,
    required this.timeLimit,
    required this.attemptFinishTime,
    required this.onExit,
    required this.closesTime,
  });

  @override
  State<QuizAttemptSummaryPage> createState() => _QuizAttemptSummaryPageState();
}

class _QuizAttemptSummaryPageState extends State<QuizAttemptSummaryPage> {
  bool loadQuizSummaryWindow = false;

  void toggleLoadQuizSummaryWindow() {
    setState(() {
      loadQuizSummaryWindow = !loadQuizSummaryWindow;
    });
  }

  @override
  Widget build(BuildContext context) {
    // print('time limit: ${widget.timeLimit}'); // Remove later
    return !loadQuizSummaryWindow
        ? Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: SizedBox(
                  height: 35.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.timeLimit != '')
                        QuizTimer(
                          endtime: widget.attemptFinishTime,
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
                                widget.onExit(); // Call the exit callback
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
                      padding: const EdgeInsets.all(20.0),
                      child: AttemptSummary(
                        timeLimit: widget.timeLimit,
                        attemptFinishTime: widget.attemptFinishTime,
                        closesTime: widget.closesTime,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0),
                child: SizedBox(
                  height: 38.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      QuizReturnButton(
                        onPressed: () {},
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 30.0,
                        ),
                        child: QuizFinishButton(
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        : ActivityQuizMainPage(
            courseId: widget.courseId, activityId: widget.activityId);
  }
}
