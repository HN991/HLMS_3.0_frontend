import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AboutTheCourse,
        HowLearningHapeens,
        Certification;

class CourseOverview extends StatelessWidget {
  final List<Map<String, dynamic>> courseOverviewSampleData;
  final String noOfLessons;
  final String courseOverviewDescription;
  final int courseId;

  const CourseOverview({
    Key? key,
    required this.noOfLessons,
    required this.courseOverviewDescription,
    required this.courseOverviewSampleData,
    required this.courseId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isDesktop = AppResponsive.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 20.0),
        child: SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AboutTheCourse(
                      noOfLessons: noOfLessons,
                      courseOverviewDescription: courseOverviewDescription,
                    ),
                    const SizedBox(height: 16),
                    HowLearningHapeens(
                      courseOverviewSampleData: courseOverviewSampleData,
                    ),
                    const SizedBox(height: 16),
                    if (!isDesktop)
                      Certification(
                        courseId: courseId,
                      )
                  ],
                ),
              ),

              // Second Column
              if (isDesktop)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Certification(courseId: courseId),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
