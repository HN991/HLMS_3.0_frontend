import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppImageUrlModifier,
        AppImages,
        AppString,
        AppText,
        Course,
        CourseBanner,
        CourseModel;

class AllCourseWidget extends StatelessWidget {
  final dynamic courseData;
  final void Function(int, String?) onPressed;
  final String? token;

  const AllCourseWidget({
    super.key,
    required this.courseData,
    required this.onPressed,
    this.token,
  });

  @override
  Widget build(BuildContext context) {
    final String? fullname = _getFullName(courseData);
    final int courseId = _getCourseId(courseData);
    // final int courseId = _getCourseId(courseData);
    final String? overviewfileUrl = _getOverviewFileUrl(courseData);

    // print('Course ID: $courseId');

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
                          : 135,
                  imageUrl: overviewfileUrl ?? AppImages.courseBanner,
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
                          fullname ?? 'Course Name',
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
                          const Text(
                            '7 ${AppString.lessons}',
                            //  '${courseData.lessonsCount} ${AppString.lessons}',
                            style: TextStyle(color: AppColors.frenchGrey),
                          ),

                          const SizedBox(width: 15.0),
                          // if (courseData.isCertificateAvailable)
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
                            onTap: () {
                              onPressed(courseId, fullname);
                            },
                            child: const Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.0),
                                child: Text(
                                  AppString.getStarted,
                                  // courseData.isStarted
                                  //     ? AppString.continues
                                  //     : AppString.getStarted,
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

  String? _getFullName(dynamic data) {
    if (data is CourseModel) {
      return data.fullname;
    } else if (data is Course) {
      return data.fullname;
    }
    return null;
  }

  int _getCourseId(dynamic data) {
    if (data is CourseModel) {
      return data.id;
    } else if (data is Course) {
      return data.id;
    }
    return 0;
  }

  String? _getOverviewFileUrl(dynamic courseData) {
    String? overviewfileUrl;

    if (courseData is CourseModel) {
      if (courseData.overviewfiles != null &&
          courseData.overviewfiles!.isNotEmpty) {
        overviewfileUrl = AppImageUrlModifier.modifyUrl(
          courseData.overviewfiles!.first.fileurl,
          token ?? '',
        );
      } else {
        overviewfileUrl = null;
      }
    } else if (courseData is Course) {
      overviewfileUrl = AppImages.courseBanner;
    } else {
      overviewfileUrl = null;
    }

    // Return the overviewfileUrl
    return overviewfileUrl;
  }
}
