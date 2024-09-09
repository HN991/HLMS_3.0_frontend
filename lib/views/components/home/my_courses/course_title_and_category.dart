import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class CourseTitleAndCategory extends StatelessWidget {
  const CourseTitleAndCategory({
    super.key,
    required this.title,
    this.category,
  });

  final String title;
  final String? category;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox(
              height: 50,
              child: Text(title,
                  style: AppText.title_16_5.copyWith(color: AppColors.black)),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(5),
            margin: const EdgeInsets.symmetric(horizontal: 15),
            decoration: const BoxDecoration(
              color: AppColors.stoicWhite,
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(25),
                right: Radius.circular(25),
              ),
            ),
            child: Text(
              category ?? " ", // Default to "k" if category is null
              style: AppText.title_12_4.copyWith(color: AppColors.black),
            ),
          )
        ],
      ),
    );
  }
}
