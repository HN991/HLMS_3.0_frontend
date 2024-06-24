import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors;

class QTypeMultipleChoice extends StatefulWidget {
  const QTypeMultipleChoice({super.key});

  @override
  State<QTypeMultipleChoice> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<QTypeMultipleChoice> {
  String? _selectedAnswer;

  void _handleMultipleChoiceAnswerChange(String? value) {
    setState(() {
      _selectedAnswer = value;
      // print(_selectedAnswer); // Remove later
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 40.0, bottom: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RadioListTile<String>(
            title: const Text('Active voice'),
            value: 'true1',
            groupValue: _selectedAnswer,
            activeColor: AppColors.tealishBlue,
            splashRadius: 13.0,
            selected: _selectedAnswer == 'true1',
            onChanged: _handleMultipleChoiceAnswerChange,
          ),
          RadioListTile<String>(
            title: const Text('Passive voice'),
            value: 'false1',
            groupValue: _selectedAnswer,
            activeColor: AppColors.tealishBlue,
            splashRadius: 13.0,
            selected: _selectedAnswer == 'false1',
            onChanged: _handleMultipleChoiceAnswerChange,
          ),
          RadioListTile<String>(
            title: const Text('None'),
            value: 'false2',
            groupValue: _selectedAnswer,
            activeColor: AppColors.tealishBlue,
            splashRadius: 13.0,
            selected: _selectedAnswer == 'false2',
            onChanged: _handleMultipleChoiceAnswerChange,
          ),
        ],
      ),
    );
  }
}
