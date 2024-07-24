import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppFutureBuilderWithReturn,
        AppResponsive,
        AppString,
        AppText,
        PreviousAttemptsSummary,
        QuizAttemptButton,
        QuizAttemptPage,
        QuizInfo,
        QuizMainApi,
        QuizMainProvider,
        QuizReviewPage,
        QuizSubApi,
        QuizSubProvider;

class ActivityQuizMainPage extends StatefulWidget {
  final int courseId;
  final int activityId;

  const ActivityQuizMainPage({
    super.key,
    required this.courseId,
    required this.activityId,
  });

  @override
  State<ActivityQuizMainPage> createState() => _ActivityQuizMainPageState();
}

class _ActivityQuizMainPageState extends State<ActivityQuizMainPage> {
  bool loadQuizAttemptWindow = false;
  bool loadQuizReviewWindow = false;
  String timeLimit = '';
  String closesTime = '';
  int quizId = 0;
  int attemptId = 0;
  int attemptNo = 0;
  int previousAttemptId = 0;
  double overallGrades = 0;
  double totalMark = 0;
  double sumgrades = 0;
  late Future<dynamic> _futureData;
  bool _needsRefresh = false;

  @override
  void initState() {
    super.initState();
    _futureData = _fetchData(context);
  }

  @override
  void didUpdateWidget(covariant ActivityQuizMainPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.activityId != oldWidget.activityId || _needsRefresh) {
      _needsRefresh = false;
      _futureData = _fetchData(context, forceFetch: true);
    }
  }

  void toggleLoadQuizAttemptWindow(String timeLimit, String closesTime,
      int newAttemptId, int newAttemptNo, int quizId) {
    setState(() {
      this.timeLimit = timeLimit;
      this.closesTime = closesTime;
      attemptId = newAttemptId;
      attemptNo = newAttemptNo;
      this.quizId = quizId;
      loadQuizAttemptWindow = !loadQuizAttemptWindow;
      if (!loadQuizAttemptWindow) {
        _needsRefresh = true;
      }
    });
  }

  void toggleLoadQuizReviewWindow(
      int previousId, double totalMarks, double overallGrade, double sumGrade) {
    setState(() {
      previousAttemptId = previousId;
      totalMark = totalMarks;
      overallGrades = overallGrade;
      sumgrades = sumGrade;

      loadQuizReviewWindow = !loadQuizReviewWindow;
      if (!loadQuizReviewWindow) {
        _needsRefresh = true;
      }
    });
  }

  void _handleQuizExit() {
    setState(() {
      loadQuizAttemptWindow = false;
      loadQuizReviewWindow = false;
      _needsRefresh = true;
      _futureData = _fetchData(context, forceFetch: true);
    });
  }

  Future<Map<String, int>> _fetchQuizStartData(int quizId) async {
    int newAttemptId = 0;
    int newAttemptNo = 0;
    // try {
    final quizMainProvider =
        Provider.of<QuizMainProvider>(context, listen: false);

    await quizMainProvider.fetchQuizData(
        api: QuizMainApi.modQuizStartAttempt, quizId: quizId, forceFetch: true);

    if (quizMainProvider.quizStart.isNotEmpty) {
      try {
        final newAttempt = quizMainProvider.quizStart.first;

        newAttemptId = newAttempt.id!;
        newAttemptNo = newAttempt.attempt!;
      } catch (e) {
        // Handle the error if necessary
      }
    }
    // } on Exception catch (e) {
    //   print('Error fetching quiz data in UI: $e');
    // }
    return {
      'attemptId': newAttemptId,
      'attemptNo': newAttemptNo,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: !loadQuizAttemptWindow && !loadQuizReviewWindow
          ? Center(
              child: AppFutureBuilderWithReturn<dynamic>(
                fetchData: () => _futureData,
                successBuilder: (data) => _buildContent(context, data),
                errorBuilder: (error) => Center(child: Text('Error: $error')),
                loadingIndicatorHeight:
                    AppResponsive.isDesktop(context) ? 635 : 200,
              ),
            )
          : loadQuizReviewWindow
              ? QuizReviewPage(
                  courseId: widget.courseId,
                  activityId: widget.activityId,
                  onExit: _handleQuizExit,
                  previousAttemptId: previousAttemptId,
                  overallGrades: overallGrades,
                  totalMark: totalMark,
                  calculatedGrade: sumgrades,
                )
              : QuizAttemptPage(
                  courseId: widget.courseId,
                  activityId: widget.activityId,
                  timeLimit: timeLimit,
                  onExit: _handleQuizExit,
                  attemptId: attemptId,
                  attemptNo: attemptNo,
                  quizId: quizId,
                  closesTime: closesTime,
                ),
    );
  }

  Widget _buildContent(BuildContext context, dynamic data) {
    final quizMainProvider = Provider.of<QuizMainProvider>(context);
    final quizSubProvider = Provider.of<QuizSubProvider>(context);

    String openedTime = '';
    String closesTime = '';
    String timeLimit = '';
    String gradingMethod = '';
    double passGrade = 0;
    double overallGrade = 0;
    double totalMarks = 0;
    String maxAttempts = '';
    double highestGrade = 0;
    int userAttempts = data['userAttempts'];
    int inprogressStatus = data['inprogressStatus'];
    int attemptId = data['attemptId'];
    int attemptNo = data['attemptNo'];
    int preventNewAttempt = data['preventNewAttempt'];
    int quizId = 0;
    int allowedAttempts = 0;

    if (quizMainProvider.quizzes.isNotEmpty &&
        quizSubProvider.quiz.isNotEmpty) {
      final matchingQuiz = quizMainProvider.quizzes.firstWhere(
        (quiz) => quiz.coursemodule == widget.activityId,
      );

      quizId = matchingQuiz.id!;

      openedTime = matchingQuiz.timeopen != null && matchingQuiz.timeopen != 0
          ? AppDateTimeFormats.formatTimestampToReadableDateTime(
              matchingQuiz.timeopen!, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
          : '';
      closesTime = matchingQuiz.timeclose != null && matchingQuiz.timeclose != 0
          ? AppDateTimeFormats.formatTimestampToReadableDateTime(
              matchingQuiz.timeclose!, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
          : '';
      timeLimit = matchingQuiz.timelimit != 0
          ? AppDateTimeFormats.formatTimeLimit(matchingQuiz.timelimit!)
          : '';
      gradingMethod = getGradingMethod(matchingQuiz.grademethod!);

      overallGrade = (matchingQuiz.grade != null && matchingQuiz.grade != 0)
          ? matchingQuiz.grade! * 10
          : 0;

      totalMarks =
          (matchingQuiz.sumgrades != null && matchingQuiz.sumgrades != 0)
              ? matchingQuiz.sumgrades!
              : 0;

      final quizData = quizSubProvider.quiz[0];

      passGrade = (quizData.gradetopass != null && quizData.gradetopass != 0)
          ? quizData.gradetopass! * 10
          : 0;
      highestGrade = (quizData.grade != null && quizData.grade != 0)
          ? quizData.grade! * 10
          : 0;

      allowedAttempts = matchingQuiz.attempts!;

      if (matchingQuiz.hasquestions != 0) {
        maxAttempts = allowedAttempts == 0
            ? AppString.unlimited
            : matchingQuiz.attempts.toString();

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            QuizInfo(
              openedTime: openedTime,
              closesTime: closesTime,
              timeLimit: timeLimit,
              gradingMethod: gradingMethod,
              passGrade: passGrade,
              maxAttempts: maxAttempts,
              userAttempts: userAttempts,
              overallGrade: overallGrade,
            ),
            const SizedBox(
              height: 30.0,
            ),
            userAttempts == 0
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.quiz_rounded,
                        color: AppColors.frenchGrey,
                        size: 50,
                      ),
                      const SizedBox(width: 30),
                      Text(
                        AppString.youDoNotHaveAnyAttemptYet,
                        style: AppResponsive.isDesktop(context)
                            ? AppText.title_24_7
                                .copyWith(color: AppColors.black)
                            : AppText.title_18_7
                                .copyWith(color: AppColors.black),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  )
                : PreviousAttemptsSummary(
                    highestGrade: highestGrade.toStringAsFixed(1),
                    totalMarks: totalMarks,
                    quizId: quizId,
                    onPressed: (previousAttemptId, sumGrade) {
                      toggleLoadQuizReviewWindow(previousAttemptId,
                          overallGrade, totalMarks, sumGrade!);
                    },
                    overallGrade: overallGrade,
                    gradingMethod: gradingMethod,
                  ),
            const SizedBox(
              height: 20.0,
            ),
            if (preventNewAttempt == 1 &&
                inprogressStatus == 0 &&
                userAttempts == allowedAttempts)
              SizedBox(
                height: 55.0,
                width: double.infinity,
                child: Center(
                  child: Text(
                    AppString.noMoreAttemptsAreAllowed,
                    style: AppResponsive.isDesktop(context)
                        ? AppText.title_20_5
                            .copyWith(color: AppColors.spaceCadet)
                        : AppText.title_16_5
                            .copyWith(color: AppColors.spaceCadet),
                  ),
                ),
              )
            else
              QuizAttemptButton(
                inprogressStatus: inprogressStatus,
                userAttempts: userAttempts,
                quizId: quizId,
                quizStartMethod: _fetchQuizStartData,
                onPressed: (int newAttemptId, int newAttemptNo) {
                  toggleLoadQuizAttemptWindow(timeLimit, closesTime,
                      newAttemptId, newAttemptNo, quizId);
                },
                attemptId: attemptId,
                attemptNo: attemptNo,
              )
          ],
        );
      } else {
        return const Center(
          child: Text(
            AppString.noQuestionsHaveBeenAddedYet,
            style: AppText.title_24_7,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }
    }
    return const Center(
      child: Text(
        AppString.noDataAvailable,
        style: AppText.title_24_7,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  String getGradingMethod(int method) {
    switch (method) {
      case 1:
        return AppString.highestGrade;
      case 2:
        return AppString.averageGrade;
      case 3:
        return AppString.firstAttempt;
      case 4:
        return AppString.lastAttempt;
      default:
        return '';
    }
  }

  Future<dynamic> _fetchData(BuildContext context,
      {bool forceFetch = false}) async {
    final quizMainProvider =
        Provider.of<QuizMainProvider>(context, listen: false);
    final quizSecondProvider =
        Provider.of<QuizSubProvider>(context, listen: false);
    final quizThirdProvider =
        Provider.of<QuizSubProvider>(context, listen: false);
    final quizFourthProvider =
        Provider.of<QuizSubProvider>(context, listen: false);

    final result =
        await _fetchMainAPI(quizMainProvider, forceFetch: forceFetch);
    int userAttempts = 0;
    int inprogressStatus = 0;
    int attemptId = 0;
    int attemptNo = 0;
    int preventNewAttempt = 0;
    if (result.quizId != 0) {
      await Future.wait([
        _fetchSecondAPI(quizSecondProvider, result.quizId,
            forceFetch: forceFetch),
        _fetchThirdAPI(quizThirdProvider, result.quizId, forceFetch: forceFetch)
            .then((resultMap) {
          userAttempts = resultMap['userAttempts']!;
          inprogressStatus = resultMap['inprogressStatus']!;
          attemptId = resultMap['attemptId']!;
          attemptNo = resultMap['attemptNo']!;
        }),
        _fetchFourthAPI(quizFourthProvider, result.quizId,
                forceFetch: forceFetch)
            .then((resultMap) {
          preventNewAttempt = resultMap['preventNewAttempt']!;
        }),
      ]);
    }
    return {
      'userAttempts': userAttempts,
      'inprogressStatus': inprogressStatus,
      'attemptId': attemptId,
      'attemptNo': attemptNo,
      'preventNewAttempt': preventNewAttempt,
    };
  }

  Future<dynamic> _fetchMainAPI(QuizMainProvider provider,
      {bool forceFetch = false}) async {
    await provider.fetchQuizData(
        courseId: widget.courseId, forceFetch: forceFetch);
    int quizId = 0;
    if (provider.quizzes.isNotEmpty) {
      try {
        final matchingQuiz = provider.quizzes.firstWhere(
          (quiz) => quiz.coursemodule == widget.activityId,
        );
        quizId = matchingQuiz.id!;
      } catch (e) {
        // print('No matching quiz found for the given activityId: $e');
      }
    }
    return (quizId: quizId);
  }

  Future<void> _fetchSecondAPI(QuizSubProvider provider, int quizId,
      {bool forceFetch = false}) async {
    if (quizId == 0) {
      return;
    }
    await provider.fetchQuizData(
        quizId: quizId,
        api: QuizSubApi.modQuizGetUserBestGrade,
        forceFetch: forceFetch);
  }

  Future<Map<String, int>> _fetchThirdAPI(QuizSubProvider provider, int quizId,
      {bool forceFetch = false}) async {
    if (quizId == 0) {
      return {
        'userAttempts': 0,
        'inprogressStatus': 0,
        'attemptId': 0,
        'attemptNo': 0
      };
    }
    await provider.fetchQuizData(
      quizId: quizId,
      api: QuizSubApi.modQuizGetUserAttempts,
      attemptStatus: 'all',
      forceFetch: forceFetch,
    );

    int userAttempts = 0;
    int inprogressStatus = 0;
    int attemptId = 0;
    int attemptNo = 0;

    if (provider.userAttempts.isNotEmpty) {
      try {
        userAttempts = provider.userAttempts.length;

        // State of the last attempt
        final lastAttempt = provider.userAttempts.last;
        if (lastAttempt.state == 'inprogress') {
          inprogressStatus = 1;

          attemptId = lastAttempt.id!;
          attemptNo = lastAttempt.attempt!;
        }
      } catch (e) {
        // Handle the error if necessary
      }
    }
    return {
      'userAttempts': userAttempts,
      'inprogressStatus': inprogressStatus,
      'attemptId': attemptId,
      'attemptNo': attemptNo
    };
  }

  Future<dynamic> _fetchFourthAPI(QuizSubProvider provider, int quizId,
      {bool forceFetch = false}) async {
    if (quizId == 0) {
      return {
        'preventNewAttempt': 0,
      };
    }
    await provider.fetchQuizData(
      quizId: quizId,
      api: QuizSubApi.modQuizGetAttemptAccessInformationBasic,
      forceFetch: forceFetch,
    );

    int preventNewAttempt = 0;
    if (provider.quizAccessInfoBasic.isNotEmpty) {
      try {
        final basicAttemptInfo = provider.quizAccessInfoBasic.first;
        if (basicAttemptInfo.isfinished == true &&
            basicAttemptInfo.preventnewattemptreasons != null &&
            basicAttemptInfo.preventnewattemptreasons!
                .contains("No more attempts are allowed")) {
          preventNewAttempt = 1;
        }
      } catch (e) {
        // Handle the error if necessary
      }
    }
    return {
      'preventNewAttempt': preventNewAttempt,
    };
  }
}
