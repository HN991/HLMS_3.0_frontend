import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        AppString,
        CourseApi,
        CourseProvider,
        CourseWidget;

class MostPopularCoursesPage extends StatelessWidget {
  final void Function(int, String?) onTapped;

  const MostPopularCoursesPage({super.key, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final courseProvider = Provider.of<CourseProvider>(context);
            final ScrollController scrollController = ScrollController();
            // print(courseProvider.courses);
            return AppFutureBuilder(
              fetchData: () async {
                await courseProvider.fetchCourseData(
                  api: CourseApi.blockIomadCompanyAdminGetPopularCourses,
                );
              },
              successBuilder: () {
                if (courseProvider.courses.isNotEmpty) {
                  return GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      scrollController.jumpTo(
                        scrollController.offset - details.delta.dx,
                      );
                    },
                    child: ListView.builder(
                      controller: scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: courseProvider.courses.length,
                      itemBuilder: (context, index) {
                        final course = courseProvider.courses[index];
                        final int courseId = course.id;
                        final String? fullName = course.fullname;
                        // final courseDueDate = course.enddate;
                        // final deadline =
                        //     _convertTimestampToReadableDate(courseDueDate);

                        // final durationToEnd = DateTime.parse('2024-06-10')
                        //     .difference(DateTime.now());
                        return CourseWidget(
                          imageUrl: course.courseimage!,
                          title: course.fullname!,
                          category: course.coursecategory!,

                          // percentage: course.percentage,
                          progress: course.progress!.toDouble(),
                          // durationToEnd: durationToEnd,
                          onTapped: () => onTapped(courseId, fullName),
                        );
                      },
                    ),
                  );
                } else {
                  return const Center(
                    child: Text(AppString.noDataAvailable),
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
