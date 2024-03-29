import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppImages,
        AppProviders,
        CourseApi,
        CourseProvider,
        CourseWidget;

class MostPopularCoursesPage extends StatelessWidget {
  const MostPopularCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final courseProvider = Provider.of<CourseProvider>(context);
            // print(courseProvider.courses);
            return AppFutureBuilder(
              fetchData: () async {
                await courseProvider.fetchCourseData(
                  api: CourseApi.coreCourseGetRecentCourses,
                );
              },
              successBuilder: () {
                if (courseProvider.courses.isNotEmpty) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: courseProvider.courses.length,
                    itemBuilder: (context, index) {
                      final course = courseProvider.courses[index];
                      // final courseDueDate = course.enddate;
                      // final deadline =
                      //     _convertTimestampToReadableDate(courseDueDate);

                      final durationToEnd = DateTime.parse('2024-04-10')
                          .difference(DateTime.now());
                      return CourseWidget(
                        imageUrl: AppImages.banner,
                        title: course.fullname!,
                        category: course.coursecategory!,
                        deadline: '2024-04-10',
                        // // percentage: course.percentage,
                        progress: course.progress!.toDouble(),
                        durationToEnd: durationToEnd,
                      );
                    },
                  );
                } else {
                  return const Center(
                    child: Text(
                        'No data available'), // Not added to the AppString because this is a sample page
                  );
                }
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          },
        ),
      ),
    );
  }
}
