import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        CoursePageResponsive,
        AppString,
        AppText,
        AppImages,
        TitleName;

class Certification extends StatelessWidget {
  const Certification({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double width =
        CoursePageResponsive().getOverviewCertificationWidth(context);
    final double height =
        CoursePageResponsive().getOverviewCertificationHeight(context);
    final double badgeHeight =
        CoursePageResponsive().getOverviewBadgeHeight(context);
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 8.0),
          TitleName(
              title: AppString.certification,
              fontStyle: isLaptopLarge
                  ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_18_7.copyWith(
                      color: AppColors.spaceCadet,
                    )),
          const SizedBox(width: 20.0),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Image.asset(
              AppImages.certificate,
              width: isLaptopLarge ? 1200 : 549,
              height: isLaptopLarge ? 200.0 : 143.0,
            ),
          ),
          const SizedBox(height: 60.0),
          Text(
            AppString.badgesToBeAchieved,
            style: isLaptopLarge
                ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                : AppText.title_18_7.copyWith(
                    color: AppColors.spaceCadet,
                  ),
          ),
          const SizedBox(height: 16.0),
          Row(
            children: [
              Image.asset(
                AppImages.badgeOne,
                height: badgeHeight,
              ),
              const SizedBox(width: 20.0),
              Image.asset(
                AppImages.badgeTwo,
                height: badgeHeight,
              ),
              const SizedBox(width: 20.0),
              Image.asset(
                AppImages.badgeFour,
                height: badgeHeight,
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            children: [
              Image.asset(
                AppImages.badgeThree,
                height: badgeHeight,
              ),
              const SizedBox(width: 20.0),
              Image.asset(
                AppImages.badgeFive,
                height: badgeHeight,
              ),
              const SizedBox(width: 20.0),
              Image.asset(
                AppImages.badgeSix,
                height: badgeHeight,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
