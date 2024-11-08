import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class CourseDeadlineAndPercentage extends StatelessWidget {
  const CourseDeadlineAndPercentage({
    super.key,
    this.deadline,
    required this.percentage,
  });

  final String? deadline;
  final String percentage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 5, right: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (deadline != null)
            Text(
              '${AppString.deadline} $deadline',
              style: const TextStyle(color: AppColors.frenchGrey),
            ),
          Text(
            percentage,
            style: AppText.title_11_3,
          ),
        ],
      ),
    );
  }
}
