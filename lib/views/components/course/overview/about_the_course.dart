import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppCustomResponsive,
        CoursePageResponsive,
        AppColors,
        AppString,
        AppText,
        AppImages,
        TitleName;

class AboutTheCourse extends StatelessWidget {
  final String noOfLessons;
  final String courseOverviewDescription;
  final String? hasCertificate;

  const AboutTheCourse({
    Key? key,
    required this.noOfLessons,
    required this.courseOverviewDescription,
    required this.hasCertificate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double width =
        CoursePageResponsive().getOverviewAboutCourseWidth(context);
    final double height =
        CoursePageResponsive().getOverviewAboutCourseHeight(context);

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
        children: [
          const SizedBox(height: 8.0),
          TitleName(
            title: AppString.aboutTheCourse,
            fontStyle: isLaptopLarge
                ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                : AppText.title_18_7.copyWith(
                    color: AppColors.spaceCadet,
                  ),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // First Option
              Row(
                children: [
                  Image.asset(
                    AppImages.lessons,
                    width: isLaptopLarge ? 30 : 20.0,
                    height: isLaptopLarge ? 30 : 20.0,
                  ),
                  const SizedBox(width: 4.0),
                  Text(
                    ' $noOfLessons ${AppString.lessons}',
                    style: isLaptopLarge
                        ? AppText.title_14_4.copyWith(
                            color: AppColors.frenchGrey,
                          )
                        : AppText.title_12_4.copyWith(
                            color: AppColors.frenchGrey,
                          ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              // Third Option
              if (hasCertificate == 'Yes')
                Row(
                  children: [
                    Image.asset(
                      AppImages.certificateIcon,
                      width: isLaptopLarge ? 30 : 20.0,
                      height: isLaptopLarge ? 30 : 20.0,
                    ),
                    const SizedBox(width: 4.0),
                    Text(
                      AppString.certificate,
                      style: isLaptopLarge
                          ? AppText.title_14_4.copyWith(
                              color: AppColors.frenchGrey,
                            )
                          : AppText.title_12_4.copyWith(
                              color: AppColors.frenchGrey,
                            ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16.0),
          Text(
            courseOverviewDescription,
            style: isLaptopLarge
                ? AppText.title_18_4.copyWith(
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
