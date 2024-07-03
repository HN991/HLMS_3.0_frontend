import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors;

class QTypeTrueFalse extends StatefulWidget {
  const QTypeTrueFalse({super.key});

  @override
  State<QTypeTrueFalse> createState() => _TrueFalseWidgetState();
}

class _TrueFalseWidgetState extends State<QTypeTrueFalse> {
  String? _selectedAnswer;

  void _handleTrueFalseAnswerChange(String? value) {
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
            title: const Text('True'),
            value: 'true',
            groupValue: _selectedAnswer,
            activeColor: AppColors.tealishBlue,
            splashRadius: 13.0,
            selected: _selectedAnswer == 'true',
            onChanged: _handleTrueFalseAnswerChange,
          ),
          RadioListTile<String>(
            title: const Text('False'),
            value: 'false',
            groupValue: _selectedAnswer,
            activeColor: AppColors.tealishBlue,
            splashRadius: 13.0,
            selected: _selectedAnswer == 'false',
            onChanged: _handleTrueFalseAnswerChange,
          ),
        ],
      ),
    );
  }
}
