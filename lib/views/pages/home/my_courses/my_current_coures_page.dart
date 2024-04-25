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
  const MyCurrentCouresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final enrolProvider = Provider.of<EnrolProvider>(context);
            // print(courseProvider.courses);
            return AppFutureBuilder(
              fetchData: () => enrolProvider.fetchEnrolData(),
              successBuilder: () {
                if (enrolProvider.enrols.isNotEmpty) {
                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: enrolProvider.enrols.length,
                    itemBuilder: (context, index) {
                      final enrol = enrolProvider.enrols[index];
                      final enrolDueDate = enrol.deadline;
                      final overviewFiles = enrol.overviewfiles[0];
                      final deadline =
                          AppDateTimeFormats.formatTimestampToReadableDate(
                              enrolDueDate);
                      final durationToEnd =
                          DateTime.parse(deadline).difference(DateTime.now());
                      String imageUrl;

                      imageUrl = overviewFiles.fileurl;

                      return CourseWidget(
                        imageUrl: imageUrl,
                        title: enrol.fullname,
                        category: enrol.category.toString(),
                        deadline: deadline,
                        progress: enrol.progress.toDouble(),
                        durationToEnd: durationToEnd,
                      );
                    },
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
