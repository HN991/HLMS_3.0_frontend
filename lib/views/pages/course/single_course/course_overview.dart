import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AboutTheCourse,
        AppColors,
        AppFutureBuilderWithReturn,
        AppResponsive,
        Certification,
        CompanyProvider,
        CoursePageResponsive,
        HowLearningHapeens;

class CourseOverview extends StatelessWidget {
  final List<Map<String, dynamic>> courseOverviewSampleData;
  final String courseOverviewDescription;
  final int courseId;

  const CourseOverview({
    super.key,
    required this.courseOverviewDescription,
    required this.courseOverviewSampleData,
    required this.courseId,
  });

  Future<Map<String, dynamic>> _fetchCourseDetails(
      BuildContext context, int courseId) async {
    int? lessonCount = 0;
    String? hasCertificate = 'No';

    final companyCourseProvider =
        Provider.of<CompanyProvider>(context, listen: false);

    await companyCourseProvider.fetchCompanyData();
    if (companyCourseProvider.allCourses.isNotEmpty) {
      for (final course in companyCourseProvider.allCourses) {
        if (course.id == courseId) {
          lessonCount = course.lessonCount!;
          hasCertificate = course.hasCertificate!;
          break;
        }
      }
    }

    return {
      'lessonCount': lessonCount,
      'hasCertificate': hasCertificate,
    };
  }

  @override
  Widget build(BuildContext context) {
    final companyCourseProvider =
        Provider.of<CompanyProvider>(context, listen: false);

    final EdgeInsets courseOverviewPadding =
        CoursePageResponsive().getCourseOverviewPadding(context);
    bool isDesktop = AppResponsive.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.antiflashWhite,
      body: Padding(
        padding: courseOverviewPadding,
        child: SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Builder(builder: (context) {
                      return AppFutureBuilderWithReturn<Map<String, dynamic>>(
                        fetchData: () => _fetchCourseDetails(context, courseId),
                        successBuilder: (data) {
                          if (companyCourseProvider.allCourses.isNotEmpty) {
                            return AboutTheCourse(
                              noOfLessons: data['lessonCount'].toString(),
                              courseOverviewDescription:
                                  courseOverviewDescription,
                              hasCertificate: data['hasCertificate'],
                            );
                          } else {
                            return AboutTheCourse(
                              noOfLessons: '',
                              courseOverviewDescription:
                                  courseOverviewDescription,
                              hasCertificate: 'No',
                            );
                          }
                        },
                        errorBuilder: (error) =>
                            Center(child: Text('Error: $error')),
                        loadingIndicatorHeight:
                            AppResponsive.isDesktop(context) ? 258 : 200,
                      );
                    }),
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
                    padding: const EdgeInsets.only(left: 20.0),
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
