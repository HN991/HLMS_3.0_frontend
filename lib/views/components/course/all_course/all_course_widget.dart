import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AllCourseData,
        AppColors,
        AppCustomResponsive,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        CourseBanner;

class AllCourseWidget extends StatelessWidget {
  final AllCourseData courseData;
  final VoidCallback onPressed;

  const AllCourseWidget(
      {Key? key, required this.courseData, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        surfaceTintColor: AppColors.white,
        color: AppColors.white,
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CourseBanner(
                  imageHeight: AppCustomResponsive.isLaptopSmall(context)
                      ? 75
                      : AppCustomResponsive.isTabletLarge(context)
                          ? 100
                          : 100,
                  imageUrl: AppImages.banner,
                ),
                const SizedBox(height: 8.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Text(
                          courseData.title,
                          style: AppCustomResponsive.isLaptopSmall(context)
                              ? AppText.title_12_4
                              : AppCustomResponsive.isTabletLarge(context)
                                  ? AppText.title_14_8
                                  : AppText.title_18_8,
                          maxLines: 2,
                        ),
                      ),
                      const SizedBox(height: 10.0),
                      Row(
                        children: [
                          Image.asset(
                            AppImages.lessons,
                          ),
                          const SizedBox(width: 5.0),
                          Text(
                            '${courseData.lessonsCount} ${AppString.lessons}',
                            style: const TextStyle(color: AppColors.frenchGrey),
                          ),
                          // Text('categoryID: ${courseData.categoryID}'),
                          const SizedBox(width: 15.0),
                          if (courseData.isCertificateAvailable)
                            Row(
                              children: [
                                Image.asset(
                                  AppImages.certificateIcon,
                                ),
                                const SizedBox(width: 5.0),
                                const Text(
                                  AppString.certificate,
                                  style: TextStyle(color: AppColors.frenchGrey),
                                ),
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 10.0),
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
                              color: AppColors.antiflashWhite,
                              borderRadius: BorderRadius.circular(30)),
                          child: InkWell(
                            onTap: onPressed,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20.0),
                                child: Text(
                                  courseData.isStarted
                                      ? AppString.continues
                                      : AppString.getStarted,
                                  style: AppText.title_14_4,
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
