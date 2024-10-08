import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors;

class TitleName extends StatelessWidget {
  final String title;
  final TextStyle fontStyle;
  const TitleName({
    super.key,
    required this.title,
    required this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.clip,
      style: TextStyle(
        fontSize: fontStyle.fontSize,
        fontWeight: fontStyle.fontWeight,
        color: AppColors.spaceCadet,
      ),
    );
  }
}
