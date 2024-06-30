import 'dart:ui_web';
import 'package:flutter/material.dart';

import 'package:quill_html_editor/quill_html_editor.dart' as quill;
import 'package:number_paginator/number_paginator.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityQuizMainPage,
        AppColors,
        QTypeEssay,
        QTypeMultipleChoice,
        QTypeTrueFalse,
        QuestionHeader,
        QuizExitButton,
        QuizSubmitButton,
        QuizTimer;

class QuizAttemptPage extends StatefulWidget {
  final int courseId;
  final int activityId;
  final String timeLimit;
  final VoidCallback onExit;

  const QuizAttemptPage({
    super.key,
    required this.courseId,
    required this.activityId,
    required this.timeLimit,
    required this.onExit,
  });

  @override
  State<QuizAttemptPage> createState() => _QuizAttemptPageState();
}

class _QuizAttemptPageState extends State<QuizAttemptPage> {
  final PlatformViewRegistry platformViewRegistry = PlatformViewRegistry();
  final NumberPaginatorController _controller = NumberPaginatorController();
  final quill.QuillEditorController _quillEditorController =
      quill.QuillEditorController();

  bool loadQuizSummaryWindow = false;
  int totalPages = 10;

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
                        const QuizTimer(
                          endtime: 1719129600, //API value
                        ),
                      if (widget.timeLimit == '') Container(),
                      Row(
                        children: [
                          QuizSubmitButton(
                            onPressed: () {},
                          ),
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
                child: Container(
                  color: AppColors.white,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const QuestionHeader(
                            questionType: 'Essay',
                            questionText:
                                'Write an essay for the below topic. Should Students get limited access to the Internet?',
                            questionNo: 1,
                            totalQuestions: 10,
                          ),
                          const SizedBox(height: 10.0),

                          // True and False
                          const QTypeTrueFalse(),

                          // Multiple choice
                          const QTypeMultipleChoice(),

                          // Essay
                          QTypeEssay(
                              quillEditorController: _quillEditorController),
                        ],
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
                      // handle page change...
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
                          ? () => _controller.prev()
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
                          ? () => _controller.next()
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
            courseId: widget.courseId, activityId: widget.activityId);
  }
}
