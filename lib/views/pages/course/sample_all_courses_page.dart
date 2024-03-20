import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppFutureBuilder, AppProviders, AppText, EnrolProvider;

class SampleAllCoursesPage extends StatelessWidget {
  const SampleAllCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        body: Column(
          children: [
            const Text(
              'Courses for testing purposes', // Not added to the AppString because this is a sample page
              style: AppText.title_24_7,
            ),
            SizedBox(
              width: 300,
              height: 500,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Builder(
                  builder: (context) {
                    final enrolProvider = Provider.of<EnrolProvider>(context);
                    return AppFutureBuilder(
                      fetchData: () => enrolProvider.fetchEnrolData(),
                      successBuilder: () {
                        if (enrolProvider.enrols.isNotEmpty) {
                          return ListView.builder(
                            itemCount: enrolProvider.enrols.length,
                            itemBuilder: (context, index) {
                              final enrolCourse = enrolProvider.enrols[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0, vertical: 4.0),
                                child: SizedBox(
                                  height: 100,
                                  child: Card(
                                    color: AppColors.denimBlue,
                                    child: InkWell(
                                      onTap: () {},
                                      child: ListTile(
                                        contentPadding:
                                            const EdgeInsets.all(8.0),
                                        title: Text(
                                            '${enrolCourse.fullname} (${enrolCourse.id})',
                                            style: AppText.title_14_7),
                                        subtitle: Text(enrolCourse.shortname),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        } else {
                          return const Center(
                            child: Text(
                                'No enrolled courses available'), // Not added to the AppString because this is a sample page
                          );
                        }
                      },
                      errorBuilder: (error) => Text('Error: $error'),
                      loadingIndicatorHeight: 40.0,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
