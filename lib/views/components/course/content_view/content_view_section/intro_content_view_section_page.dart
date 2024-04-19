import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppResponsive;

class IntroContentViewSectionPage extends StatelessWidget {
  const IntroContentViewSectionPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: AppResponsive.isDesktop(context)
              ? const EdgeInsets.all(16)
              : const EdgeInsets.all(0),
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color: AppColors.backgroundGrey,
            ),
            borderRadius: BorderRadius.circular(20),
            color: AppColors.backgroundGrey,
          ),
          child: Image.asset(
            AppImages.trailerImage,
            fit: BoxFit.contain,
            height: 700.0,
          ),
        ),
      ),
    );
  }
}
