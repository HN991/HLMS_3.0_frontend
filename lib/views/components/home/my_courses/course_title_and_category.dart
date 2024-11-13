import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class CourseTitleAndCategory extends StatelessWidget {
  const CourseTitleAndCategory({
    super.key,
    required this.title,
    this.category,
    required this.courseTitleAndCategoryWidth,
    required this.titleHeight,
    this.categoryBgColor,
  });

  final String title;
  final String? category;
  final double courseTitleAndCategoryWidth;
  final double titleHeight;
  final Color? categoryBgColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(courseTitleAndCategoryWidth),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox(
              height: titleHeight,
              child: Text(title,
                  style: AppText.title_16_5.copyWith(color: AppColors.black)),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(5),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: categoryBgColor,
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(25),
                right: Radius.circular(25),
              ),
            ),
            child: Text(
              category ?? " ",
              style: AppText.title_12_4.copyWith(color: AppColors.black),
            ),
          )
        ],
      ),
    );
  }
}
