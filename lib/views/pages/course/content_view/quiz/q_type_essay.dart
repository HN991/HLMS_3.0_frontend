import 'package:flutter/material.dart';

import 'package:quill_html_editor/quill_html_editor.dart' as quill;
import 'package:loading_indicator/loading_indicator.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppFonts, AppString, AppText;

class QTypeEssay extends StatelessWidget {
  const QTypeEssay({
    super.key,
    required quill.QuillEditorController quillEditorController,
  }) : _quillEditorController = quillEditorController;

  final quill.QuillEditorController _quillEditorController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          quill.ToolBar(
            toolBarColor: AppColors.twilightBlue,
            activeIconColor: AppColors.tealishBlue,
            padding: const EdgeInsets.all(8),
            iconSize: 20,
            controller: _quillEditorController,
          ),
          SingleChildScrollView(
            child: Container(
              height: 295.0,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.backgroundGrey,
                ),
              ),
              child: quill.QuillHtmlEditor(
                text: AppString.yourTextHere,
                hintText: AppString.startTyping,
                controller: _quillEditorController,
                isEnabled: true,
                minHeight: 293,
                textStyle: AppText.title_16_0.copyWith(
                  color: AppColors.black,
                  fontFamily: AppFonts.satoshiFontFamily,
                ),
                hintTextStyle: AppText.title_16_0.copyWith(
                  color: AppColors.stormGrey,
                  fontFamily: AppFonts.satoshiFontFamily,
                ),
                hintTextAlign: TextAlign.start,
                padding: const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0),
                hintTextPadding:
                    const EdgeInsets.fromLTRB(10.0, 5.0, 10.0, 5.0),

                // onFocusChanged: (hasFocus) => debugPrint('has focus $hasFocus'),
                // onTextChanged: (text) =>
                //     debugPrint('widget text change $text'),
                // onEditorCreated: () => debugPrint('Editor has been loaded'),
                // onEditingComplete: (s) =>
                //     debugPrint('Editing completed $s'),
                // onEditorResized: (height) =>
                //     debugPrint('Editor resized $height'),
                // onSelectionChanged: (sel) => debugPrint(
                //     '${sel.index},${sel.length}'),
                loadingBuilder: (context) {
                  return const Center(
                      child: LoadingIndicator(
                    indicatorType: Indicator.ballPulse,
                    colors: [AppColors.linkWater],
                  ));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
