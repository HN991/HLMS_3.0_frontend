import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors;

class QuizInfoItem extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle fontStyle;
  final int userAttempts;
  final String? suffixText;

  const QuizInfoItem({
    super.key,
    required this.label,
    required this.value,
    required this.fontStyle,
    required this.userAttempts,
    this.suffixText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: userAttempts == 0
          ? const EdgeInsets.only(bottom: 15.0)
          : EdgeInsets.zero,
      child: Text(
        '$label : $value${suffixText != null ? ' $suffixText' : ''}',
        style: TextStyle(
          fontSize: fontStyle.fontSize,
          fontWeight: fontStyle.fontWeight,
          color: AppColors.spaceCadet,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
