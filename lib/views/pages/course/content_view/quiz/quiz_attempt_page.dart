import 'package:flutter/material.dart';

import 'package:html/parser.dart';
import 'package:provider/provider.dart';
import 'package:quill_html_editor/quill_html_editor.dart' as quill;
import 'package:number_paginator/number_paginator.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        AppFutureBuilderWithReturn,
        AppResponsive,
        AppString,
        CompletionApi,
        CompletionProvider,
        QTypeEssay,
        QTypeMultiChoiceCheckbox,
        QTypeMultiChoiceRadio,
        QTypeTrueFalse,
        QuizAttemptSummaryPage,
        QuizExitButton,
        QuizMainApi,
        QuizMainProvider,
        QuizModel,
        QuizSubmitButton,
        QuizTimer;

class QuizAttemptPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final String timeLimit;
  final String closesTime;
  final VoidCallback onExit;
  final int quizId;
  final int attemptId;
  final int attemptNo;

  const QuizAttemptPage({
    super.key,
    required this.courseId,
    required this.activityId,
    required this.timeLimit,
    required this.onExit,
    required this.attemptId,
    required this.attemptNo,
    required this.quizId,
    required this.closesTime,
  });

  @override
  State<QuizAttemptPage> createState() => _QuizAttemptPageState();
}

class _QuizAttemptPageState extends State<QuizAttemptPage> {
  final NumberPaginatorController _controller = NumberPaginatorController();
  final quill.QuillEditorController _quillEditorControllerForAttempt =
      quill.QuillEditorController();
  bool loadQuizSummaryWindow = false;
  bool loadQuizAttemptSummaryWindow = false;
  bool completionState = true;
  int totalPages = 1; // Default to 1 page initially
  int currentPage = 0; // To track current page
  int attemptFinishTime = 0;
  late Future<dynamic> _fetchAttemptAccessData;
  late Future<dynamic> _fetchAttemptSummaryData;

  final Map<String, String?> _answers =
      {}; // Map to store answers for each question
  final Map<String, List<String>> _checkboxAnswers = {};

  @override
  void initState() {
    super.initState();
    _fetchAttemptAccessData = _fetchData();
    _fetchAttemptSummaryData = _fetchSummaryData();
  }

  Future<dynamic> _fetchData() async {
    final quizMainProvider =
        Provider.of<QuizMainProvider>(context, listen: false);

    await quizMainProvider.fetchQuizData(
      quizId: widget.quizId,
      attemptId: widget.attemptId,
      api: QuizMainApi.modQuizGetAttemptAccessInformation,
      forceFetch: true,
    );
    if (quizMainProvider.quizAccessInfo.isNotEmpty) {
      try {
        final accessInfo = quizMainProvider.quizAccessInfo.first;
        attemptFinishTime = accessInfo.endtime!;
      } catch (e) {
        // Handle the error if necessary
      }
    }
    return {
      'attemptFinishTime': attemptFinishTime,
    };
  }

  Future<dynamic> _fetchSummaryData() async {
    final quizAttemptProvider =
        Provider.of<QuizMainProvider>(context, listen: false);

    await quizAttemptProvider.fetchQuizData(
      attemptId: widget.attemptId,
      api: QuizMainApi.modQuizGetAttemptSummary,
      forceFetch: true,
    );
    int totalPages = 0;
    if (quizAttemptProvider.attemptSummary.isNotEmpty) {
      try {
        final List<QuizModel> attemptInfo = quizAttemptProvider.attemptSummary;

        final uniquePages = attemptInfo.map<int>((q) => q.page ?? 0).toSet();
        totalPages = uniquePages
            .length; // Calculate total pages based on unique page numbers
      } catch (e) {
        // Handle the error if necessary
      }
    }
    setState(() {
      this.totalPages = totalPages;
    });
    return {
      'totalPages': totalPages,
    };
  }

  void _handlePageChange(int pageIndex) {
    _saveCurrentPageAnswers();
    setState(() {
      currentPage = pageIndex;
    });
  }

  Future<void> _saveCurrentPageAnswers() async {
    final quizAttemptProvider =
        Provider.of<QuizMainProvider>(context, listen: false);
    final attemptSummary = quizAttemptProvider.attemptSummary;
    final List<Map<String, String>> data = [];

    for (final q in attemptSummary.where((q) => q.page == currentPage)) {
      final questionName = extractQuestionName(q.html!);
      final questionValue = extractQuestionValue(q.html!);
      final answer = _answers[questionName];
      final checkboxAnswer = _checkboxAnswers[questionName];
      final trueFalseOptions = extractTrueFalseOptions(q.html!);
      final multipleChoiceOptions = extractMultipleChoiceOptions(q.html!);
      final essayOptions = extractEssayOptions(q.html!);

      String answerName;

      if (q.type == 'truefalse') {
        answerName = formatAnswerNames(trueFalseOptions);
      } else if (q.type == 'multichoice') {
        answerName = formatAnswerNames(multipleChoiceOptions);
      } else if (q.type == 'essay') {
        answerName = formatAnswerNames(essayOptions);
      } else {
        answerName = '';
      }

      if (answer != null) {
        data.add({'name': answerName, 'value': answer});
        data.add({'name': questionName, 'value': questionValue});
      }

      if (checkboxAnswer != null) {
        for (final checkbox in checkboxAnswer) {
          data.add({'name': checkbox, 'value': '1'});
        }
        data.add({'name': questionName, 'value': questionValue});
      }
    }
    if (data.isNotEmpty &&
        (attemptSummary
            .any((q) => q.page == currentPage && q.type == 'essay'))) {
      await quizAttemptProvider.saveEssayData(widget.attemptId, data,
          forceFetch: true);
    } else {
      await quizAttemptProvider.fetchQuizData(
          api: QuizMainApi.modQuizSaveAttempt,
          attemptId: widget.attemptId,
          data: data,
          forceFetch: true);
    }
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

  void toggleLoadQuizSummaryWindow() {
    setState(() {
      loadQuizSummaryWindow = !loadQuizSummaryWindow;
    });
  }

  void toggleLoadQuizAttemptSummaryWindow() {
    setState(() {
      loadQuizAttemptSummaryWindow = !loadQuizAttemptSummaryWindow;
    });
  }

  Future<void> _saveQuizAndExitOnTimeUp() async {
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
        timeUp: 1,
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
    await _saveQuizAndExitOnTimeUp();
  }

  @override
  Widget build(BuildContext context) {
    return !loadQuizSummaryWindow && !loadQuizAttemptSummaryWindow
        ? Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    bottom: AppResponsive.isDesktop(context) ? 15.0 : 7.0),
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 35.0 : 13.0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (widget.timeLimit != '')
                        Builder(builder: (context) {
                          return AppFutureBuilderWithReturn<dynamic>(
                            fetchData: () => _fetchAttemptAccessData,
                            successBuilder: (data) {
                              return QuizTimer(
                                endtime: data['attemptFinishTime'],
                                onTimeOver: _handleTimeOver,
                              );
                            },
                            errorBuilder: (error) => Text('Error: $error'),
                          );
                        }),
                      if (widget.timeLimit == '') Container(),
                      if (AppResponsive.isDesktop(context))
                        _buildQuizActionButtons(),
                    ],
                  ),
                ),
              ),
              if (!AppResponsive.isDesktop(context))
                Padding(
                  padding: const EdgeInsets.only(bottom: 9.0),
                  child: SizedBox(
                    height: 25.0,
                    child: _buildQuizActionButtons(),
                  ),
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
                            : const EdgeInsets.all(10.0),
                        child: Builder(builder: (context) {
                          return AppFutureBuilderWithReturn<dynamic>(
                            fetchData: () => _fetchAttemptSummaryData,
                            successBuilder: (data) {
                              final quizAttemptProvider =
                                  Provider.of<QuizMainProvider>(context,
                                      listen: false);
                              final attemptSummary =
                                  quizAttemptProvider.attemptSummary;

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: attemptSummary
                                    .where((q) => q.page == currentPage)
                                    .map((q) {
                                  final questionName =
                                      extractQuestionName(q.html!);
                                  final trueFalseOptions =
                                      extractTrueFalseOptions(q.html!);
                                  final multipleChoiceOptions =
                                      extractMultipleChoiceOptions(q.html!);
                                  final essayOptions =
                                      extractEssayOptions(q.html!);

                                  // Check if the question has a saved answer
                                  String? savedAnswer;
                                  List<String>? savedCheckboxAnswers;

                                  if (q.status == 'Answer saved') {
                                    if (q.type == 'truefalse') {
                                      savedAnswer = trueFalseOptions.firstWhere(
                                        (option) =>
                                            option['checked'] == 'checked',
                                        orElse: () => {'value': ''},
                                      )['value'];
                                    } else if (q.type == 'multichoice') {
                                      if (multipleChoiceOptions.any((option) =>
                                          option['type'] == 'checkbox')) {
                                        savedCheckboxAnswers =
                                            multipleChoiceOptions
                                                .where(
                                                    (option) =>
                                                        option['checked'] ==
                                                        'checked')
                                                .map((option) =>
                                                    option['name'] ?? '')
                                                .toList();
                                      } else {
                                        savedAnswer =
                                            multipleChoiceOptions.firstWhere(
                                          (option) =>
                                              option['checked'] == 'checked',
                                          orElse: () => {'value': ''},
                                        )['value'];
                                      }
                                    } else if ((q.type == 'essay')) {
                                      savedAnswer = essayOptions.firstWhere(
                                        (option) => option['value'] != null,
                                      )['value'];
                                    } else {
                                      savedAnswer = '';
                                    }
                                  }

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (q.type == 'truefalse')
                                        QTypeTrueFalse(
                                          questionType:
                                              getDisplayTextForQuestionType(
                                                  q.type!),
                                          questionText:
                                              extractQuestionText(q.html!),
                                          questionNo: q.number!,
                                          totalQuestions: attemptSummary.length,
                                          onAnswerChanged: (answer) =>
                                              _handleAnswerChanged(
                                                  questionName, answer),
                                          selectedAnswer:
                                              _answers[questionName] ??
                                                  savedAnswer,
                                          trueFalseOptions: trueFalseOptions,
                                          isReview: false,
                                        ),
                                      if (q.type == 'multichoice')
                                        multipleChoiceOptions.any((option) =>
                                                option['type'] == 'checkbox')
                                            ? QTypeMultiChoiceCheckbox(
                                                questionType:
                                                    getDisplayTextForQuestionType(
                                                        q.type!),
                                                questionText:
                                                    extractQuestionText(
                                                        q.html!),
                                                questionNo: q.number!,
                                                totalQuestions:
                                                    attemptSummary.length,
                                                onAnswerChanged: (answers) =>
                                                    _handleAnswerChanged(
                                                        questionName, answers),
                                                selectedAnswers:
                                                    _checkboxAnswers[
                                                            questionName] ??
                                                        savedCheckboxAnswers ??
                                                        [],
                                                multipleChoiceOptions:
                                                    multipleChoiceOptions,
                                                isReview: false,
                                              )
                                            : QTypeMultiChoiceRadio(
                                                questionType:
                                                    getDisplayTextForQuestionType(
                                                        q.type!),
                                                questionText:
                                                    extractQuestionText(
                                                        q.html!),
                                                questionNo: q.number!,
                                                totalQuestions:
                                                    attemptSummary.length,
                                                onAnswerChanged: (answer) =>
                                                    _handleAnswerChanged(
                                                        questionName, answer),
                                                selectedAnswer:
                                                    _answers[questionName] ??
                                                        savedAnswer,
                                                multipleChoiceOptions:
                                                    multipleChoiceOptions,
                                                isReview: false,
                                              ),
                                      if (q.type == 'essay')
                                        QTypeEssay(
                                          questionType:
                                              getDisplayTextForQuestionType(
                                                  q.type!),
                                          questionText:
                                              extractQuestionText(q.html!),
                                          questionNo: q.number!,
                                          totalQuestions: attemptSummary.length,
                                          onAnswerChanged: (answer) =>
                                              _handleAnswerChanged(
                                                  questionName, answer),
                                          quillEditorController:
                                              _quillEditorControllerForAttempt,
                                          selectedAnswer:
                                              _answers[questionName] ??
                                                  savedAnswer,
                                          essayOptions: essayOptions,
                                          isReview: false,
                                        ),
                                      if (q.type != 'truefalse' &&
                                          q.type != 'multichoice' &&
                                          q.type != 'essay')
                                        Container(),
                                    ],
                                  );
                                }).toList(),
                              );
                            },
                            loadingIndicatorHeight:
                                AppResponsive.isDesktop(context) ? 500 : 200,
                            errorBuilder: (error) => Text('Error: $error'),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: AppResponsive.isDesktop(context) ? 7.0 : 5.0),
                child: SizedBox(
                  height: AppResponsive.isDesktop(context) ? 34.0 : 31.0,
                  width: AppResponsive.isDesktop(context)
                      ? MediaQuery.of(context).size.width * 0.25
                      : MediaQuery.of(context).size.width * 0.85,
                  child: NumberPaginator(
                    controller: _controller,
                    numberPages: totalPages,
                    onPageChange: _handlePageChange,
                    config: const NumberPaginatorUIConfig(
                      buttonPadding: EdgeInsets.all(1.0),
                      buttonSelectedForegroundColor: AppColors.white,
                      buttonUnselectedForegroundColor: Colors.blue,
                      buttonUnselectedBackgroundColor: AppColors.white,
                      buttonSelectedBackgroundColor: AppColors.blue,
                    ),
                    showPrevButton: true,
                    showNextButton: true,
                    prevButtonBuilder: (context) => TextButton(
                      onPressed: _controller.currentPage > 0
                          ? () => setState(() {
                                _controller.prev();
                              })
                          : null,
                      child: Row(
                        children: [
                          const Icon(Icons.chevron_left_rounded),
                          if (AppResponsive.isDesktop(context))
                            const Text(AppString.previous),
                        ],
                      ),
                    ),
                    nextButtonBuilder: (context) => TextButton(
                      onPressed: _controller.currentPage < totalPages - 1
                          ? () => setState(() {
                                _controller.next();
                              })
                          : null,
                      child: Row(
                        children: [
                          if (AppResponsive.isDesktop(context))
                            const Text(AppString.next),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        : loadQuizAttemptSummaryWindow
            ? QuizAttemptSummaryPage(
                courseId: widget.courseId,
                activityId: widget.activityId,
                timeLimit: widget.timeLimit,
                attemptFinishTime: attemptFinishTime,
                onExit: widget.onExit,
                closesTime: widget.closesTime,
                attemptId: widget.attemptId,
                quizId: widget.quizId,
                attemptNo: widget.attemptNo,
              )
            : ActivityQuizMainPage(
                courseId: widget.courseId,
                activityId: widget.activityId,
              );
  }

  Widget _buildQuizActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        QuizSubmitButton(
          onPressed: () async {
            await _saveCurrentPageAnswers();
            toggleLoadQuizAttemptSummaryWindow();
          },
        ),
        Padding(
          padding: EdgeInsets.only(
            left: AppResponsive.isDesktop(context) ? 20.0 : 10.0,
          ),
          child: QuizExitButton(
            onPressed: () async {
              await _saveCurrentPageAnswers();
              widget.onExit(); // Call the exit callback
              toggleLoadQuizSummaryWindow();
            },
          ),
        ),
      ],
    );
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

  String extractQuestionValue(String htmlContent) {
    final document = parse(htmlContent);
    final contentDiv = document.querySelector('div.content');
    if (contentDiv != null) {
      final inputElements =
          contentDiv.querySelectorAll('input[type="hidden"][name^="q"]');
      for (final inputElement in inputElements) {
        final name = inputElement.attributes['name'];
        if (name != null && name.contains(':sequencecheck')) {
          return inputElement.attributes['value'] ?? '';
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

      return {
        'type': inputType,
        'name': name,
        'value': value,
        'label': label.trim(),
        'checked': checked,
      };
    }).toList();
  }

  List<Map<String, String>> extractEssayOptions(String htmlContent) {
    final document = parse(htmlContent);
    final textareaElement = document.querySelector('textarea');

    if (textareaElement != null) {
      final name = textareaElement.attributes['name'] ?? '';
      final value = textareaElement.text.trim();

      return [
        {
          'name': name,
          'value': value,
        }
      ];
    }
    return [];
  }

  String formatAnswerNames(List<Map<String, String>> options) {
    final uniqueNames = <String>{};
    for (final option in options) {
      final name = option['name'] ?? '';
      if (name.isNotEmpty) {
        uniqueNames.add(name);
      }
    }
    return uniqueNames.join(', ');
  }
}
