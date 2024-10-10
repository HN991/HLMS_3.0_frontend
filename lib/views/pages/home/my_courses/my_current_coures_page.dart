import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppDateTimeFormats,
        AppFutureBuilder,
        AppProviders,
        AppString,
        CourseWidget,
        EnrolProvider;

class MyCurrentCouresPage extends StatelessWidget {
  final void Function(int, String?) onTapped;

  const MyCurrentCouresPage({super.key, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final enrolProvider = Provider.of<EnrolProvider>(context);
            final ScrollController scrollController = ScrollController();
            // print(courseProvider.courses);
            return AppFutureBuilder(
              fetchData: () => enrolProvider.fetchEnrolData(),
              successBuilder: () {
                if (enrolProvider.enrols.isNotEmpty) {
                  return GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      scrollController.jumpTo(
                        scrollController.offset - details.delta.dx,
                      );
                    },
                    child: ListView.builder(
                      controller: scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: enrolProvider.enrols.length,
                      itemBuilder: (context, index) {
                        final enrol = enrolProvider.enrols[index];
                        final int courseId = enrol.id;
                        final String fullName = enrol.fullname;
                        final enrolDueDate = enrol.deadline;
                        final deadline =
                            AppDateTimeFormats.formatTimestampToReadableDate(
                                enrolDueDate);
                        final durationToEnd =
                            DateTime.parse(deadline).difference(DateTime.now());
                        final String imageUrl = enrol.overviewfiles.isNotEmpty
                            ? enrol.overviewfiles[0].fileurl
                            : 'https://i.postimg.cc/bvm0fZtM/course-banner.jpg';

                        final progress = enrol.progress != null
                            ? double.parse(enrol.progress!.toStringAsFixed(2))
                            : 0.0;

                        return CourseWidget(
                          imageUrl: imageUrl,
                          title: enrol.fullname,
                          category: enrol.category.toString(),
                          deadline: deadline,
                          progress: progress,
                          durationToEnd: durationToEnd,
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
