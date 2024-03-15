import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppText;

class LearningCard extends StatelessWidget {
  final String overviewTitle;
  final String overviewContent;

  const LearningCard({
    required this.overviewTitle,
    required this.overviewContent,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 6.0),
      decoration: BoxDecoration(
        color: AppColors.transparent,
        border: Border.all(
          color: AppColors.lavanderLight,
          width: 1.0,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            overviewTitle,
            style: isLaptopLarge
                ? AppText.title_18_7.copyWith(
                    color: AppColors.spaceCadet,
                  )
                : AppText.title_16_7.copyWith(
                    color: AppColors.spaceCadet,
                  ),
          ),
          const SizedBox(height: 8.0),
          Text(
            overviewContent,
            style: isLaptopLarge
                ? AppText.title_16_4.copyWith(
                    color: AppColors.bodyText,
                  )
                : AppText.title_14_4.copyWith(
                    color: AppColors.bodyText,
                  ),
          ),
        ],
      ),
    );
  }
}
