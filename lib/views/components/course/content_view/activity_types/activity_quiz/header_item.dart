import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class HeaderItem extends StatelessWidget {
  final String text;
  final bool centered;

  const HeaderItem({
    super.key,
    required this.text,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: centered
          ? Center(
              child: Text(
                text,
                style: AppText.title_16_7.copyWith(color: AppColors.spaceCadet),
                textAlign: TextAlign.center,
              ),
            )
          : Text(
              text,
              style: AppText.title_16_7.copyWith(color: AppColors.spaceCadet),
            ),
    );
  }
}
