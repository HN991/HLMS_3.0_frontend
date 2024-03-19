import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class AllCourseBanner extends StatelessWidget {
  const AllCourseBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: AppColors.linearGradient4),
        width: double.infinity,
        height: 200,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppString.allCourses,
                  style: AppText.title_14_7.copyWith(color: AppColors.white)),
              Text(AppString.selectYourBestProgramme,
                  style: AppText.title_14_7.copyWith(color: AppColors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
