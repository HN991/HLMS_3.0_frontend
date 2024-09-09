import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppResponsive, CoursePageResponsive;

class IntroContentViewSectionPage extends StatelessWidget {
  const IntroContentViewSectionPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double imageHeight =
        CoursePageResponsive().getIntroContentViewImageHeight(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      child: Container(
        margin: AppResponsive.isDesktop(context)
            ? const EdgeInsets.only(bottom: 20)
            : const EdgeInsets.only(bottom: 5),
        padding: AppResponsive.isDesktop(context)
            ? const EdgeInsets.all(16)
            : const EdgeInsets.all(0),
        decoration: BoxDecoration(
          border: Border.all(
            width: 2,
            color: AppColors.backgroundGrey,
          ),
          borderRadius: BorderRadius.circular(20),
          color: AppColors.pattensBlue,
        ),
        child: Image.asset(
          AppImages.trailerImage,
          fit: BoxFit.cover,
          height: imageHeight,
        ),
      ),
    );
  }
}
