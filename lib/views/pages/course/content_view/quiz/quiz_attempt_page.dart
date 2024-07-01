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
        QTypeEssay,
        QTypeMultipleChoice,
        QTypeTrueFalse,
        QuestionHeader,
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
  });

  @override
  State<QuizAttemptPage> createState() => _QuizAttemptPageState();
}

class _QuizAttemptPageState extends State<QuizAttemptPage> {
  final NumberPaginatorController _controller = NumberPaginatorController();
  final quill.QuillEditorController _quillEditorController =
      quill.QuillEditorController();
  bool loadQuizSummaryWindow = false;
  int totalPages = 1; // Default to 1 page initially
  int currentPage = 0; // To track current page
  late Future<dynamic> _fetchAttemptAccessData;
  late Future<dynamic> _fetchAttemptSummaryData;

  @override
  void initState() {
    super.initState();
    _fetchAttemptAccessData = _fetchData();
    _fetchAttemptSummaryData = _fetchSummaryData();
  }

  Future<dynamic> _fetchData() async {
    int attemptFinishTime = 0;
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
        // print('attempt end time: $attemptFinishTime');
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

  void toggleLoadQuizSummaryWindow() {
    setState(() {
      loadQuizSummaryWindow = !loadQuizSummaryWindow;
    });
  }

  @override
  Widget build(BuildContext context) {
    // print('time limit: ${widget.timeLimit}'); // Remove later
    // print('Quiz ID: ${widget.quizId}');
    // print('Fetched attemptId in attempt page: ${widget.attemptId}');
    // print('Fetched attemptNo in attempt page: ${widget.attemptNo}');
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
                        Builder(builder: (context) {
                          return AppFutureBuilderWithReturn<dynamic>(
                            fetchData: () => _fetchAttemptAccessData,
                            successBuilder: (data) {
                              return QuizTimer(
                                endtime: data['attemptFinishTime'],
                              );
                            },
                            errorBuilder: (error) => Text('Error: $error'),
                          );
                        }),
                      if (widget.timeLimit == '') Container(),
                      Row(
                        children: [
                          QuizSubmitButton(
                            onPressed: () {},
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 20.0),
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
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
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
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      QuestionHeader(
                                        questionType:
                                            getDisplayTextForQuestionType(
                                                q.type!),
                                        questionText:
                                            extractQuestionText(q.html!),
                                        questionNo: q.number!,
                                        totalQuestions: attemptSummary.length,
                                      ),
                                      const SizedBox(height: 10.0),
                                      if (q.type == 'truefalse')
                                        const QTypeTrueFalse(),
                                      if (q.type == 'multichoice')
                                        const QTypeMultipleChoice(),
                                      if (q.type == 'essay')
                                        QTypeEssay(
                                          quillEditorController:
                                              _quillEditorController,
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
                padding: const EdgeInsets.only(top: 7.0),
                child: SizedBox(
                  height: 34.0,
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: NumberPaginator(
                    controller: _controller,
                    numberPages: totalPages,
                    onPageChange: (int index) {
                      setState(() {
                        currentPage = index;
                        // print('Current page: $currentPage');
                      });
                    },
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
                      child: const Row(
                        children: [
                          Icon(Icons.chevron_left_rounded),
                          Text("Previous"),
                        ],
                      ),
                    ),
                    nextButtonBuilder: (context) => TextButton(
                      onPressed: _controller.currentPage < totalPages - 1
                          ? () => setState(() {
                                _controller.next();
                              })
                          : null,
                      child: const Row(
                        children: [
                          Text("Next"),
                          Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        : ActivityQuizMainPage(
            courseId: widget.courseId,
            activityId: widget.activityId,
          );
  }

  String getDisplayTextForQuestionType(String questionType) {
    switch (questionType) {
      case 'truefalse':
        return 'True/False';
      case 'multichoice':
        return 'Multiple Choice';
      case 'essay':
        return 'Essay';
      default:
        return 'Unknown';
    }
  }

  String extractQuestionText(String htmlContent) {
    final document = parse(htmlContent);
    final questionDiv = document.querySelector('.qtext');
    if (questionDiv != null) {
      return questionDiv.text.trim();
    }
    return 'No question text available';
  }
}
