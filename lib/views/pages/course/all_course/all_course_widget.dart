import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppString,
        AppText,
        Course,
        CourseBanner,
        CourseModel;

class AllCourseWidget extends StatelessWidget {
  final dynamic courseData;
  final VoidCallback onPressed;

  const AllCourseWidget({
    super.key,
    required this.courseData,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final String? fullname = _getFullName(courseData);
    // final int courseId = _getCourseId(courseData);

    // print('Course ID: $courseId');

    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: AppColors.white,
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CourseBanner(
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
                          fullname ?? '',
                          style: AppText.title_18_8,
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
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(30)),
                          child: InkWell(
                            onTap: onPressed,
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

  // int _getCourseId(dynamic data) {
  //   if (data is CourseModel) {
  //     return data.id;
  //   } else if (data is Course) {
  //     return data.id;
  //   }
  //   return 0;
  // }
}
