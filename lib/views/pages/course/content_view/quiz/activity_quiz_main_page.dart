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
  final Function(bool)? onReviewStatusChanged;

  const ActivityQuizMainPage({
    super.key,
    required this.courseId,
    required this.activityId,
    this.onReviewStatusChanged,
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
  bool? noReview;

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

  void _handleReviewStatusChanged(bool noReview) {
    setState(() {
      this.noReview = noReview;
    });
  }

  Future<void> _showNoReviewDialog() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.white,
          child: SizedBox(
            height: 147.5,
            width: 400.0,
            child: Stack(
              children: <Widget>[
                Padding(
                  padding: AppResponsive.isDesktop(context)
                      ? const EdgeInsets.only(top: 10.0)
                      : const EdgeInsets.only(top: 6.0),
                  child: AlertDialog(
                    icon: const Icon(
                      Icons.info_rounded,
                      size: 30.0,
                    ),
                    iconColor: AppColors.chromeYellow,
                    content: Text(
                      AppString.youAreNotAllowedToReviewThisQuiz,
                      style: AppResponsive.isDesktop(context)
                          ? AppText.title_16_5
                          : AppText.title_14_5,
                    ),
                    actions: const <Widget>[
                      SizedBox.shrink(),
                    ],
                    backgroundColor: AppColors.white,
                    alignment: Alignment.center,
                    insetPadding: const EdgeInsets.all(0),
                    titlePadding: const EdgeInsets.all(0),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                  ),
                ),
                Positioned(
                  right: 5.0,
                  child: IconButton(
                    icon: const Icon(Icons.clear_rounded,
                        size: 20.0, color: AppColors.frenchGrey),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<Map<String, int>> _fetchQuizStartData(int quizId) async {
    int newAttemptId = 0;
    int newAttemptNo = 0;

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
    return {
      'attemptId': newAttemptId,
      'attemptNo': newAttemptNo,
    };
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (noReview == true) {
        _showNoReviewDialog();

        setState(() {
          noReview = false;
        });
      }
    });

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: !loadQuizAttemptWindow && !loadQuizReviewWindow
          ? Center(
              child: AppFutureBuilderWithReturn<dynamic>(
                fetchData: () => _futureData,
                successBuilder: (data) => _buildContent(context, data),
                errorBuilder: (error) => Center(child: Text('Error: $error')),
                loadingIndicatorHeight:
                    AppResponsive.isDesktop(context) ? 635 : 500,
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
                  onReviewStatusChanged: _handleReviewStatusChanged,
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
    int? reviewAttempt = 0;

    if (quizMainProvider.quizzes.isNotEmpty &&
        quizSubProvider.quiz.isNotEmpty) {
      final matchingQuiz = quizMainProvider.quizzes.firstWhere(
        (quiz) => quiz.coursemodule == widget.activityId,
      );

      quizId = matchingQuiz.id!;

      openedTime = matchingQuiz.timeopen != null && matchingQuiz.timeopen != 0
          ? AppResponsive.isDesktop(context)
              ? AppDateTimeFormats.formatTimestampToReadableDateTime(
                  matchingQuiz.timeopen!,
                  AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
              : AppDateTimeFormats.formatTimestampToReadableDateTime(
                  matchingQuiz.timeopen!, AppDateTimeFormats.dateTimeYYYYMMDD)
          : '';
      closesTime = matchingQuiz.timeclose != null && matchingQuiz.timeclose != 0
          ? AppResponsive.isDesktop(context)
              ? AppDateTimeFormats.formatTimestampToReadableDateTime(
                  matchingQuiz.timeclose!,
                  AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
              : AppDateTimeFormats.formatTimestampToReadableDateTime(
                  matchingQuiz.timeclose!, AppDateTimeFormats.dateTimeYYYYMMDD)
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

      reviewAttempt = (matchingQuiz.reviewattempt != 0 &&
              matchingQuiz.reviewattempt != null)
          ? matchingQuiz.reviewattempt
          : 0;

      final quizData = quizSubProvider.quiz[0];

      passGrade = (quizData.gradetopass != null && quizData.gradetopass != 0)
          ? quizData.gradetopass! * 10
          : 0;
      highestGrade = (quizData.grade != null && quizData.grade != 0)
          ? quizData.grade! * 10
          : 0;

      final quizClosesDateTime =
          DateTime.fromMillisecondsSinceEpoch(matchingQuiz.timeclose! * 1000);

      bool isQuizClosed = DateTime.now().isBefore(quizClosesDateTime);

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
            SizedBox(
              height: AppResponsive.isDesktop(context) ? 30.0 : 10.0,
            ),
            userAttempts == 0
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.quiz_rounded,
                        color: AppColors.frenchGrey,
                        size: AppResponsive.isDesktop(context) ? 50 : 35,
                      ),
                      SizedBox(
                          width: AppResponsive.isDesktop(context) ? 30 : 15),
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
                    reviewAttempt: reviewAttempt,
                    quizClosesTime: matchingQuiz.timeclose!,
                  ),
            SizedBox(
              height: AppResponsive.isDesktop(context) ? 20.0 : 10.0,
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
            else if (isQuizClosed == true ||
                reviewAttempt == 65536 ||
                reviewAttempt == 69632 ||
                reviewAttempt == 65792 ||
                reviewAttempt == 69888)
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
            else
              (Text(
                AppString.thisQuizIsCurrentlyNotAvailable,
                style: AppResponsive.isDesktop(context)
                    ? AppText.title_20_5.copyWith(color: AppColors.spaceCadet)
                    : AppText.title_16_5.copyWith(color: AppColors.spaceCadet),
              )),
          ],
        );
      } else {
        return Center(
          child: Text(
            AppString.noQuestionsHaveBeenAddedYet,
            style: AppResponsive.isDesktop(context)
                ? AppText.title_24_7
                : AppText.title_18_7,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }
    }
    return Center(
      child: Text(
        AppString.noDataAvailable,
        style: AppResponsive.isDesktop(context)
            ? AppText.title_24_7
            : AppText.title_18_7,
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
