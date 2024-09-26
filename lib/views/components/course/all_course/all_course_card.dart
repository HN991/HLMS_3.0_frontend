import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        CourseBanner,
        CoursePageResponsive;

class AllCourseCard extends StatelessWidget {
  final String fullname;
  final String imageUrl;
  final String buttonTextValue;
  final String lessonCount;
  final String? hasCertificate;
  final Color buttonBackground;
  final Color buttonTextFontColor;
  final void Function()? onPressed;

  const AllCourseCard({
    super.key,
    required this.fullname,
    required this.imageUrl,
    this.onPressed,
    required this.buttonTextValue,
    required this.buttonBackground,
    required this.buttonTextFontColor,
    required this.lessonCount,
    required this.hasCertificate,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab =
        AppResponsive.isMobile(context) || AppResponsive.isTablet(context);
    final double courseCardWidth =
        CoursePageResponsive().getCourseCardWidth(context);
    final double courseCardHeight =
        CoursePageResponsive().getCourseCardHeight(context);

    return Container(
      padding: EdgeInsets.only(bottom: !isMobileTab ? 15.0 : 5.0),
      height: courseCardHeight,
      width: courseCardWidth,
      child: Card(
        surfaceTintColor: AppColors.white,
        color: AppColors.white,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CourseBanner(
                  imageHeight: AppCustomResponsive.isLaptopSmall(context)
                      ? 118
                      : AppCustomResponsive.isTabletLarge(context)
                          ? 100
                          : 145,
                  imageUrl: imageUrl,
                ),
                const SizedBox(height: 12.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Text(
                          fullname,
                          style: AppCustomResponsive.isLaptopSmall(context)
                              ? AppText.title_16_8
                              : isMobileTab
                                  ? AppText.title_16_5
                                  : AppText.title_18_8,
                          maxLines: 2,
                        ),
                      ),
                      const SizedBox(height: 15.0),
                      Row(
                        children: [
                          Image.asset(
                            AppImages.lessons,
                          ),
                          const SizedBox(width: 5.0),
                          Text(
                            '$lessonCount ${AppString.lessons}',
                            style: const TextStyle(color: AppColors.frenchGrey),
                          ),
                          const SizedBox(width: 15.0),
                          if (!AppCustomResponsive.isTabletMedium(context))
                            if (hasCertificate == 'Yes')
                              Row(
                                children: [
                                  Image.asset(
                                    AppImages.certificateIcon,
                                  ),
                                  const SizedBox(width: 5.0),
                                  const Text(
                                    AppString.certificate,
                                    style:
                                        TextStyle(color: AppColors.frenchGrey),
                                  ),
                                ],
                              ),
                        ],
                      ),
                      if (AppCustomResponsive.isTabletMedium(context))
                        if (hasCertificate == 'Yes')
                          Column(
                            children: [
                              const SizedBox(height: 3.0),
                              Row(
                                children: [
                                  Image.asset(
                                    AppImages.certificateIcon,
                                  ),
                                  const SizedBox(width: 5.0),
                                  const Text(
                                    AppString.certificate,
                                    style:
                                        TextStyle(color: AppColors.frenchGrey),
                                  ),
                                ],
                              ),
                            ],
                          )
                        else
                          const SizedBox(height: 25.0),
                      SizedBox(height: !isMobileTab ? 30.0 : 10.0),
                      Center(
                        child: Container(
                          width: 500,
                          height: 40,
                          margin: const EdgeInsets.only(top: 15),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                              color: buttonBackground,
                              borderRadius: BorderRadius.circular(30)),
                          child: InkWell(
                            onTap: onPressed,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                child: Text(
                                  buttonTextValue,
                                  style: AppText.title_14_4
                                      .copyWith(color: buttonTextFontColor),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
