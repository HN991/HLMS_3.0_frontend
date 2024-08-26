import 'package:flutter/material.dart';

import 'package:html/parser.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:provider/provider.dart';
import 'package:quill_html_editor/quill_html_editor.dart' as quill;
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        AppDateTimeFormats,
        AppFutureBuilderWithReturn,
        AppResponsive,
        AppString,
        AppText,
        QTypeEssay,
        QTypeMultiChoiceCheckbox,
        QTypeMultiChoiceRadio,
        QTypeTrueFalse,
        QuizReturnButton,
        QuizSubApi,
        QuizSubProvider,
        ReviewFeedback,
        ReviewInfo;

class QuizReviewPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final VoidCallback onExit;
  final int previousAttemptId;
  final double overallGrades;
  final double totalMark;
  final num calculatedGrade;
  final Function(bool) onReviewStatusChanged;

  const QuizReviewPage(
      {super.key,
      required this.onExit,
      required this.courseId,
      required this.activityId,
      required this.previousAttemptId,
      required this.overallGrades,
      required this.totalMark,
      required this.calculatedGrade,
      required this.onReviewStatusChanged});

  @override
  State<QuizReviewPage> createState() => _QuizReviewPageState();
}

class _QuizReviewPageState extends State<QuizReviewPage> {
  final quill.QuillEditorController _quillEditorControllerForReview =
      quill.QuillEditorController();
  bool loadQuizSummaryWindow = false;
  late Future<void> _fetchAttemptReviewDataFuture;
  final Map<String, String?> _answers = {};
  final Map<String, List<String>> _checkboxAnswers = {};
  List<String> savedCheckboxAnswerStatuses = [];
  bool noReview = false;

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

  void _handleAnswerChanged(String questionName, dynamic answer) {
    setState(() {
      if (answer is String?) {
        _answers[questionName] = answer;
      } else if (answer is List<String>) {
        _checkboxAnswers[questionName] = answer;
      }
    });
  }

  Future<dynamic> _fetchData() async {
    final quizAttemptReviewProvider =
        Provider.of<QuizSubProvider>(context, listen: false);
    await quizAttemptReviewProvider.fetchQuizData(
      attemptId: widget.previousAttemptId,
      api: QuizSubApi.modQuizGetAttemptReview,
      forceFetch: true,
    );

    bool preventReview = false;
    if (quizAttemptReviewProvider.reviewAttempt.isNotEmpty) {
      try {
        final basicReviewInfo = quizAttemptReviewProvider.reviewAttempt.first;
        if (basicReviewInfo.errorcode != null &&
            basicReviewInfo.errorcode == 'noreview' &&
            basicReviewInfo.message!
                .contains("You are not allowed to review this quiz")) {
          preventReview = true;
        }
      } catch (e) {
        // Handle the error if necessary
      }
    }

    setState(() {
      noReview = preventReview;
      widget.onReviewStatusChanged(noReview);
    });

    return {
      'preventReview': preventReview,
    };
  }

  @override
  Widget build(BuildContext context) {
    return !loadQuizSummaryWindow
        ? Scaffold(
            backgroundColor: AppColors.backgroundGrey,
            body: Center(
              child: AppFutureBuilderWithReturn<dynamic>(
                fetchData: () => _fetchAttemptReviewDataFuture,
                successBuilder: (data) {
                  noReview = data['preventReview'];

                  if (data == null || noReview == true) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      toggleLoadQuizSummaryWindow();
                      widget.onExit();
                    });
                    return const Center(
                      child: LoadingIndicator(
                        indicatorType: Indicator.ballPulse,
                        colors: [AppColors.linkWater],
                      ),
                    );
                  }

                  final quizAttemptReviewProvider =
                      Provider.of<QuizSubProvider>(context, listen: false);
                  if (quizAttemptReviewProvider.reviewAttempt.isNotEmpty) {
                    final review =
                        quizAttemptReviewProvider.reviewAttempt.first;

                    // Convert grade to percentage
                    dynamic gradeValue = review.grade;
                    String grade = gradeValue != null
                        ? (gradeValue * 10).toStringAsFixed(1)
                        : 'N/A';
                    int startedOn = review.timestart ?? 0;
                    int completedOn = review.timefinish ?? 0;
                    String timeTaken =
                        calculateTimeTaken(startedOn, completedOn);

                    String formattedStartedOn = startedOn != 0
                        ? AppResponsive.isDesktop(context)
                            ? AppDateTimeFormats
                                .formatTimestampToReadableDateTime(startedOn,
                                    AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
                            : AppDateTimeFormats
                                .formatTimestampToReadableDateTime(startedOn,
                                    AppDateTimeFormats.dateTimeYYYYMMDD)
                        : '-';

                    String formattedCompletedOn = completedOn != 0
                        ? AppResponsive.isDesktop(context)
                            ? AppDateTimeFormats
                                .formatTimestampToReadableDateTime(completedOn,
                                    AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)
                            : AppDateTimeFormats
                                .formatTimestampToReadableDateTime(completedOn,
                                    AppDateTimeFormats.dateTimeYYYYMMDD)
                        : '-';

                    String state = review.state ?? '-';
                    final questions = quizAttemptReviewProvider.reviewAttempt;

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
                              child: SingleChildScrollView(
                                child: Padding(
                                  padding: AppResponsive.isDesktop(context)
                                      ? const EdgeInsets.all(20.0)
                                      : const EdgeInsets.only(right: 7.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: questions
                                        .where((question) =>
                                            question.number != null)
                                        .map((question) {
                                      final questionName =
                                          extractQuestionName(question.html!);

                                      final trueFalseOptions =
                                          extractTrueFalseOptions(
                                              question.html!);
                                      final multipleChoiceOptions =
                                          extractMultipleChoiceOptions(
                                              question.html!);
                                      final essayOptions =
                                          extractEssayOptions(question.html!);

                                      // Check if the question has a saved answer
                                      String? savedAnswer;
                                      List<String>? savedCheckboxAnswers;

                                      if (question.status == 'Correct' ||
                                          question.status ==
                                              'Partially correct' ||
                                          question.status == 'Incorrect' ||
                                          question.status ==
                                              'Requires grading') {
                                        if (question.type == 'truefalse') {
                                          savedAnswer =
                                              trueFalseOptions.firstWhere(
                                            (option) =>
                                                option['checked'] == 'checked',
                                            orElse: () => {'value': ''},
                                          )['value'];
                                        } else if (question.type ==
                                            'multichoice') {
                                          if (multipleChoiceOptions.any(
                                              (option) =>
                                                  option['type'] ==
                                                  'checkbox')) {
                                            savedCheckboxAnswers =
                                                multipleChoiceOptions
                                                    .where((option) =>
                                                        option['checked'] ==
                                                        'checked')
                                                    .map((option) {
                                              savedCheckboxAnswerStatuses.add(
                                                  option['answerStatus'] ?? '');
                                              return option['name'] ?? '';
                                            }).toList();
                                          } else {
                                            savedAnswer = multipleChoiceOptions
                                                .firstWhere(
                                              (option) =>
                                                  option['checked'] ==
                                                  'checked',
                                              orElse: () => {'value': ''},
                                            )['value'];
                                          }
                                        } else if ((question.type == 'essay')) {
                                          savedAnswer = essayOptions.firstWhere(
                                            (option) => option['value'] != null,
                                          )['value'];
                                        } else {
                                          savedAnswer = '';
                                        }
                                      }

                                      String? answerStatus;
                                      if (question.type == 'multichoice' &&
                                          savedCheckboxAnswers != null &&
                                          savedCheckboxAnswers.isNotEmpty) {
                                        if (savedCheckboxAnswerStatuses
                                            .contains('Correct')) {
                                          answerStatus = 'Correct';
                                        } else if (savedCheckboxAnswerStatuses
                                            .contains('Incorrect')) {
                                          answerStatus = 'Incorrect';
                                        } else {
                                          answerStatus = 'Not answered';
                                        }
                                      } else if (savedAnswer != null &&
                                          savedAnswer.isNotEmpty) {
                                        if (question.status == 'Correct') {
                                          answerStatus = 'Correct';
                                        } else if (question.status ==
                                            'Incorrect') {
                                          answerStatus = 'Incorrect';
                                        }
                                      } else {
                                        answerStatus = 'Not answered';
                                      }

                                      String feedback =
                                          extractFeedback(question.html!);
                                      String comment =
                                          extractComment(question.html!);

                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (question.type == 'truefalse')
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                QTypeTrueFalse(
                                                  questionType:
                                                      getDisplayTextForQuestionType(
                                                          question.type!),
                                                  questionText:
                                                      extractQuestionText(
                                                          question.html!),
                                                  questionNo: question.number!,
                                                  totalQuestions:
                                                      questions.length - 1,
                                                  onAnswerChanged: (answer) =>
                                                      _handleAnswerChanged(
                                                          questionName, answer),
                                                  selectedAnswer:
                                                      _answers[questionName] ??
                                                          savedAnswer,
                                                  trueFalseOptions:
                                                      trueFalseOptions,
                                                  isReadOnly: true,
                                                  answerStatus: answerStatus,
                                                  isReview: true,
                                                ),
                                                if (feedback.isNotEmpty)
                                                  ReviewFeedback(
                                                    feedbackText: feedback,
                                                  ),
                                              ],
                                            ),
                                          if (question.type == 'multichoice')
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                multipleChoiceOptions.any(
                                                        (option) =>
                                                            option['type'] ==
                                                            'checkbox')
                                                    ? QTypeMultiChoiceCheckbox(
                                                        questionType:
                                                            getDisplayTextForQuestionType(
                                                                question.type!),
                                                        questionText:
                                                            extractQuestionText(
                                                                question.html!),
                                                        questionNo:
                                                            question.number!,
                                                        totalQuestions:
                                                            questions.length -
                                                                1,
                                                        onAnswerChanged: (answers) =>
                                                            _handleAnswerChanged(
                                                                questionName,
                                                                answers),
                                                        selectedAnswers:
                                                            _checkboxAnswers[
                                                                    questionName] ??
                                                                savedCheckboxAnswers ??
                                                                [],
                                                        multipleChoiceOptions:
                                                            multipleChoiceOptions,
                                                        isReadOnly: true,
                                                        answerStatus:
                                                            answerStatus,
                                                        isReview: true,
                                                      )
                                                    : QTypeMultiChoiceRadio(
                                                        questionType:
                                                            getDisplayTextForQuestionType(
                                                                question.type!),
                                                        questionText:
                                                            extractQuestionText(
                                                                question.html!),
                                                        questionNo:
                                                            question.number!,
                                                        totalQuestions:
                                                            questions.length -
                                                                1,
                                                        onAnswerChanged: (answer) =>
                                                            _handleAnswerChanged(
                                                                questionName,
                                                                answer),
                                                        selectedAnswer: _answers[
                                                                questionName] ??
                                                            savedAnswer,
                                                        multipleChoiceOptions:
                                                            multipleChoiceOptions,
                                                        isReadOnly: true,
                                                        answerStatus:
                                                            answerStatus,
                                                        isReview: true,
                                                      ),
                                                if (feedback.isNotEmpty)
                                                  ReviewFeedback(
                                                    feedbackText: feedback,
                                                  ),
                                              ],
                                            ),
                                          if (question.type == 'essay')
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  color: AppColors.cleanPurple,
                                                ),
                                                QTypeEssay(
                                                  questionType:
                                                      getDisplayTextForQuestionType(
                                                          question.type!),
                                                  questionText:
                                                      extractQuestionText(
                                                          question.html!),
                                                  questionNo: question.number!,
                                                  totalQuestions:
                                                      questions.length - 1,
                                                  onAnswerChanged: (answer) =>
                                                      _handleAnswerChanged(
                                                          questionName, answer),
                                                  quillEditorController:
                                                      _quillEditorControllerForReview,
                                                  selectedAnswer:
                                                      _answers[questionName] ??
                                                          savedAnswer,
                                                  essayOptions: essayOptions,
                                                  isReadOnly: true,
                                                  isReview: true,
                                                ),
                                                if (comment.isNotEmpty)
                                                  ReviewFeedback(
                                                    feedbackText: comment,
                                                    isComment: true,
                                                  ),
                                              ],
                                            ),
                                          if (question.type != 'truefalse' &&
                                              question.type != 'multichoice' &&
                                              question.type != 'essay')
                                            Container(),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              top: AppResponsive.isDesktop(context)
                                  ? 15.0
                                  : 10.0),
                          child: SizedBox(
                            height:
                                AppResponsive.isDesktop(context) ? 30.0 : 23.0,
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
                    return Center(
                      child: Text(
                        AppString.noDataAvailable,
                        style: AppResponsive.isDesktop(context)
                            ? AppText.title_20_7
                            : AppText.title_17_7,
                      ),
                    );
                  }
                },
                errorBuilder: (error) => Text('Error: $error'),
              ),
            ),
          )
        : ActivityQuizMainPage(
            courseId: widget.courseId,
            activityId: widget.activityId,
            onReviewStatusChanged: widget.onReviewStatusChanged,
          );
  }

  String calculateTimeTaken(int startedOn, int completedOn) {
    if (startedOn != 0 && completedOn != 0) {
      final DateTime startedOnDateTime =
          DateTime.fromMillisecondsSinceEpoch(startedOn * 1000);
      final DateTime completedOnDateTime =
          DateTime.fromMillisecondsSinceEpoch(completedOn * 1000);
      Duration duration = completedOnDateTime.difference(startedOnDateTime);
      int timeInSeconds = duration.inSeconds;
      return AppDateTimeFormats.formatTimeLimit(timeInSeconds);
    } else {
      return '-';
    }
  }

  String getDisplayTextForQuestionType(String questionType) {
    switch (questionType) {
      case 'truefalse':
        return AppString.trueFalse;
      case 'multichoice':
        return AppString.multipleChoice;
      case 'essay':
        return AppString.essay;
      default:
        return AppString.unknown;
    }
  }

  String extractQuestionText(String htmlContent) {
    final document = parse(htmlContent);
    final questionDiv = document.querySelector('.qtext');
    if (questionDiv != null) {
      return questionDiv.text.trim();
    }
    return AppString.noQuestionAvailable;
  }

  String extractQuestionName(String htmlContent) {
    final document = parse(htmlContent);
    final contentDiv = document.querySelector('div.content');
    if (contentDiv != null) {
      final inputElements =
          contentDiv.querySelectorAll('input[type="hidden"][name^="q"]');
      for (final inputElement in inputElements) {
        final name = inputElement.attributes['name'];
        if (name != null && name.contains(':sequencecheck')) {
          return name;
        }
      }
    }
    return AppString.noDataAvailable;
  }

  List<Map<String, String>> extractTrueFalseOptions(String htmlContent) {
    final document = parse(htmlContent);
    final options = document.querySelectorAll('input[type="radio"]');
    return options.map((option) {
      final label =
          document.querySelector('label[for="${option.id}"]')?.text ?? '';
      return {
        'name': option.attributes['name'] ?? '',
        'value': option.attributes['value'] ?? '',
        'label': label,
        'checked': option.attributes['checked'] ?? '',
      };
    }).toList();
  }

  List<Map<String, String>> extractMultipleChoiceOptions(String htmlContent) {
    final document = parse(htmlContent);
    final answerDivs =
        document.querySelectorAll('.answer > .r0, .answer > .r1');

    return answerDivs.map((div) {
      final input =
          div.querySelector('input[type="radio"], input[type="checkbox"]');
      final labelDiv = div.querySelector('div.flex-fill');
      final labelP = labelDiv?.querySelector('p[style="text-align: left;"]');

      final label = labelP?.text ?? labelDiv?.text ?? '';

      final inputType = input?.attributes['type'] ?? '';
      final name = input?.attributes['name'] ?? '';
      final value = input?.attributes['value'] ?? '';
      final checked = input?.attributes['checked'] != null ? 'checked' : '';

      final icon = div.querySelector('i.icon');
      final answerStatus = icon?.attributes['title'] ?? '';

      return {
        'type': inputType,
        'name': name,
        'value': value,
        'label': label.trim(),
        'checked': checked,
        'answerStatus': answerStatus,
      };
    }).toList();
  }

  List<Map<String, String>> extractEssayOptions(String htmlContent) {
    final document = parse(htmlContent);
    final answerDiv = document.querySelector('div.qtype_essay_response');

    if (answerDiv != null) {
      final value = answerDiv.innerHtml.trim();
      return [
        {'value': value}
      ];
    }
    return [];
  }

  String extractFeedback(String htmlContent) {
    final document = parse(htmlContent);
    final feedbackDivs = document
        .querySelectorAll('.rightanswer, .specificfeedback, .generalfeedback');
    List<String> feedbackList = feedbackDivs.map((div) {
      return div.text.trim();
    }).toList();
    return feedbackList.join('\n\n');
  }

  String extractComment(String htmlContent) {
    final document = parse(htmlContent);
    final commentDivs = document.querySelectorAll('.comment');

    List<String> commentList = [];

    for (var div in commentDivs) {
      final pTags = div.querySelectorAll('p');
      final pContent =
          pTags.isNotEmpty ? pTags.map((p) => p.text.trim()).join('\n') : '';
      commentList.add('Comment: $pContent');
    }
    return commentList.join('\n\n');
  }
}
