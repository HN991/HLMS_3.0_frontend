import 'dart:async';
import 'package:flutter/material.dart';

import 'package:quill_html_editor/quill_html_editor.dart' as quill;
import 'package:loading_indicator/loading_indicator.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppFonts, AppResponsive, AppString, AppText, QuestionHeader;

class QTypeEssay extends StatefulWidget {
  final String? questionType;
  final String questionText;
  final String? selectedAnswer;
  final int questionNo;
  final int totalQuestions;
  final bool isReview;
  final bool isReadOnly;
  final List<Map<String, String>> essayOptions;
  final Function(String?)? onAnswerChanged;

  const QTypeEssay({
    super.key,
    required quill.QuillEditorController quillEditorController,
    this.questionType,
    required this.questionText,
    required this.questionNo,
    required this.totalQuestions,
    required this.isReview,
    this.selectedAnswer,
    this.isReadOnly = false,
    this.onAnswerChanged,
    required this.essayOptions,
  }) : _quillEditorController = quillEditorController;

  final quill.QuillEditorController _quillEditorController;

  @override
  State<QTypeEssay> createState() => _QTypeEssayState();
}

class _QTypeEssayState extends State<QTypeEssay> {
  final quill.QuillEditorController _quillEditorControllerForReview =
      quill.QuillEditorController();
  String? _selectedAnswer;
  Timer? _debounce;

  final customToolBarList = [
    quill.ToolBarStyle.bold,
    quill.ToolBarStyle.italic,
    quill.ToolBarStyle.separator,
    quill.ToolBarStyle.underline,
    quill.ToolBarStyle.strike,
    quill.ToolBarStyle.listOrdered,
    quill.ToolBarStyle.directionLtr,
    quill.ToolBarStyle.separator,
    quill.ToolBarStyle.headerOne,
    quill.ToolBarStyle.headerTwo,
    quill.ToolBarStyle.color,
    quill.ToolBarStyle.background,
    quill.ToolBarStyle.separator,
    quill.ToolBarStyle.link,
    // quill.ToolBarStyle.image,
    // quill.ToolBarStyle.video,
    // quill.ToolBarStyle.separator,
    quill.ToolBarStyle.addTable,
    quill.ToolBarStyle.editTable,
    quill.ToolBarStyle.clean,
    quill.ToolBarStyle.separator,
    quill.ToolBarStyle.undo,
    quill.ToolBarStyle.redo,
  ];

  @override
  void initState() {
    super.initState();
    _selectedAnswer = widget.selectedAnswer;
  }

  void _startDebounce(String? text) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final updatedText = await widget._quillEditorController.getText();
      if (_selectedAnswer != updatedText) {
        _handleEssayAnswerChange(updatedText);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(QTypeEssay oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.selectedAnswer != oldWidget.selectedAnswer) {
      setState(() {
        _selectedAnswer = widget.selectedAnswer;
      });
    }
  }

  void _handleEssayAnswerChange(String? text) {
    if (!widget.isReadOnly) {
      setState(() {
        _selectedAnswer = text;

        if (widget.onAnswerChanged != null) {
          widget.onAnswerChanged!(text);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppResponsive.isDesktop(context) ? 40.0 : 5.0,
        right: AppResponsive.isDesktop(context) ? 40.0 : 5.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuestionHeader(
            questionType: widget.questionType!,
            questionText: widget.questionText,
            questionNo: widget.questionNo,
            totalQuestions: widget.totalQuestions,
            isReview: widget.isReview,
          ),
          SizedBox(height: AppResponsive.isDesktop(context) ? 20.0 : 10.0),
          if (!widget.isReview)
            quill.ToolBar(
              toolBarColor: AppColors.twilightBlue,
              activeIconColor: AppColors.tealishBlue,
              padding: AppResponsive.isDesktop(context)
                  ? const EdgeInsets.all(8)
                  : const EdgeInsets.all(5),
              iconSize: AppResponsive.isDesktop(context) ? 20 : 17,
              controller: widget._quillEditorController,
              toolBarConfig: customToolBarList,
            ),
          ...widget.essayOptions.map((option) {
            if (widget.isReview == true) {
              return Padding(
                padding: EdgeInsets.only(
                    left: AppResponsive.isDesktop(context) ? 17.0 : 12.0,
                    bottom: 20.0),
                child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 150.0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.linkWater,
                        ),
                      ),
                      child: option['value'] != ''
                          ? quill.QuillHtmlEditor(
                              controller: _quillEditorControllerForReview,
                              text: option['value']!,
                              minHeight: 140,
                              isEnabled: false,
                              textStyle: AppText.title_16_0.copyWith(
                                color: AppColors.black,
                                fontFamily: AppFonts.satoshiFontFamily,
                              ),
                              loadingBuilder: (context) {
                                return const Center(
                                    child: SizedBox(
                                  height: 140.0,
                                  child: LoadingIndicator(
                                    indicatorType: Indicator.ballPulse,
                                    colors: [AppColors.linkWater],
                                  ),
                                ));
                              },
                            )
                          : Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container()),
                    )),
              );
            } else {
              return SingleChildScrollView(
                child: Container(
                  height: AppResponsive.isDesktop(context) ? 295 : 207,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.backgroundGrey,
                    ),
                  ),
                  child: quill.QuillHtmlEditor(
                    text: _selectedAnswer ?? '',
                    hintText: AppString.yourTextHere,
                    controller: widget._quillEditorController,
                    isEnabled: !widget.isReadOnly,
                    minHeight: AppResponsive.isDesktop(context) ? 293 : 205,
                    textStyle: AppText.title_16_0.copyWith(
                      color: AppColors.black,
                      fontFamily: AppFonts.satoshiFontFamily,
                    ),
                    hintTextStyle: AppText.title_16_0.copyWith(
                      color: AppColors.stormGrey,
                      fontFamily: AppFonts.satoshiFontFamily,
                    ),
                    hintTextAlign: TextAlign.start,
                    padding: AppResponsive.isDesktop(context)
                        ? const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0)
                        : const EdgeInsets.fromLTRB(7.0, 5.0, 7.0, 5.0),
                    hintTextPadding: AppResponsive.isDesktop(context)
                        ? const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0)
                        : const EdgeInsets.fromLTRB(7.0, 5.0, 7.0, 5.0),
                    onTextChanged: widget.isReadOnly ? null : _startDebounce,
                    // onEditorResized: (height) =>
                    //     debugPrint('Editor resized $height'),
                    // onSelectionChanged: (sel) =>
                    //     debugPrint('${sel.index},${sel.length}'),
                    loadingBuilder: (context) {
                      return const Center(
                          child: LoadingIndicator(
                        indicatorType: Indicator.ballPulse,
                        colors: [AppColors.linkWater],
                      ));
                    },
                  ),
                ),
              );
            }
          })
        ],
      ),
    );
  }
}
