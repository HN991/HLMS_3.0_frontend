import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        AppDateTimeFormats,
        AppFutureBuilder,
        AppString,
        QuizMainApi,
        QuizMainProvider,
        QuizReturnButton,
        ReviewInfo;

class QuizReviewPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final VoidCallback onExit;
  final int previousAttemptId;
  final double overallGrades;
  final double totalMark;
  final num calculatedGrade;

  const QuizReviewPage(
      {super.key,
      required this.onExit,
      required this.courseId,
      required this.activityId,
      required this.previousAttemptId,
      required this.overallGrades,
      required this.totalMark,
      required this.calculatedGrade});

  @override
  State<QuizReviewPage> createState() => _QuizReviewPageState();
}

class _QuizReviewPageState extends State<QuizReviewPage> {
  bool loadQuizSummaryWindow = false;
  late Future<void> _fetchAttemptReviewDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchAttemptReviewDataFuture = _fetchData();
  }

  void toggleLoadQuizSummaryWindow() {
    setState(() {
      loadQuizSummaryWindow = !loadQuizSummaryWindow;
    });
  }

  Future<void> _fetchData() async {
    final quizAttemptReviewProvider =
        Provider.of<QuizMainProvider>(context, listen: false);

    await quizAttemptReviewProvider.fetchQuizData(
      attemptId: widget.previousAttemptId,
      api: QuizMainApi.modQuizGetAttemptReview,
      forceFetch: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    int startedOn = 0;
    int completedOn = 0;
    String grade = '';
    String state = '';
    String timeTaken = '';

    return !loadQuizSummaryWindow
        ? Scaffold(
            backgroundColor: AppColors.backgroundGrey,
            body: Center(
              child: AppFutureBuilder(
                fetchData: () => _fetchAttemptReviewDataFuture,
                successBuilder: () {
                  final quizAttemptReviewProvider =
                      Provider.of<QuizMainProvider>(context, listen: false);

                  if (quizAttemptReviewProvider.reviewAttempt.isNotEmpty) {
                    final review =
                        quizAttemptReviewProvider.reviewAttempt.first;

                    // Convert grade to percentage
                    double? gradeValue = review.grade;
                    if (gradeValue != null) {
                      grade = (gradeValue * 10).toStringAsFixed(1);
                    } else {
                      grade = 'N/A';
                    }

                    startedOn = review.timestart!;
                    completedOn = review.timefinish!;

                    if (startedOn != 0 && completedOn != 0) {
                      final DateTime startedOnDateTime =
                          DateTime.fromMillisecondsSinceEpoch(startedOn * 1000);

                      final DateTime completedOnDateTime =
                          DateTime.fromMillisecondsSinceEpoch(
                              completedOn * 1000);

                      Duration duration =
                          completedOnDateTime.difference(startedOnDateTime);

                      int timeInSeconds = duration.inSeconds;

                      timeTaken =
                          AppDateTimeFormats.formatTimeLimit(timeInSeconds);
                    } else {
                      timeTaken = '-';
                    }

                    String formattedStartedOn = startedOn != 0
                        ? AppDateTimeFormats.formatTimestampToReadableDateTime(
                            startedOn, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
                        : '-';

                    String formattedCompletedOn = completedOn != 0
                        ? AppDateTimeFormats.formatTimestampToReadableDateTime(
                            completedOn,
                            AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
                        : '-';

                    state = review.state ?? '-';

                    return Column(
                      children: [
                        ReviewInfo(
                          grade: grade,
                          startedOn: formattedStartedOn,
                          completedOn: formattedCompletedOn,
                          state: state,
                          timeTaken: timeTaken,
                          overallGrades: widget.overallGrades,
                          totalMark: widget.totalMark,
                          calculatedGrade: widget.calculatedGrade,
                        ),
                        Expanded(
                          child: SizedBox(
                            width: double.infinity,
                            child: Container(
                              color: AppColors.white,
                              child: const SingleChildScrollView(
                                child: Padding(
                                  padding: EdgeInsets.all(20.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 15.0),
                          child: SizedBox(
                            height: 30.0,
                            child: QuizReturnButton(
                              onPressed: () {
                                widget.onExit();
                                toggleLoadQuizSummaryWindow();
                              },
                              isReview: true,
                            ),
                          ),
                        )
                      ],
                    );
                  } else {
                    return const Center(
                      child: Text(AppString.noDataAvailable),
                    );
                  }
                },
                errorBuilder: (error) => Text('Error: $error'),
              ),
            ),
          )
        : ActivityQuizMainPage(
            courseId: widget.courseId, activityId: widget.activityId);
  }
}
