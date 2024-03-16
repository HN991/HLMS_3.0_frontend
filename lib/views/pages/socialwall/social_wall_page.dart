import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppFutureBuilder, AppProviders, CoreUserGetCourseUserProfilesProvider;

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        body: Center(
          child: Builder(
            builder: (context) {
              final courseUserProvider =
                  Provider.of<CoreUserGetCourseUserProfilesProvider>(context);

              return AppFutureBuilder(
                fetchData: () async {
                  await courseUserProvider.fetchUserData('22'); // Manually passed the course id for testing
                },
                successBuilder: () {
                  return ListView.builder(
                    itemCount: courseUserProvider.enrolledCourses.length,
                    itemBuilder: (context, index) {
                      final course = courseUserProvider.enrolledCourses[index];
                      return ListTile(
                        title: Text('${course.fullname} (${course.id})'),
                        subtitle: Text(course.shortname),
                      );
                    },
                  );
                },
                errorBuilder: (error) => Text('Error: $error'),
                loadingIndicatorHeight: 42.0,
              );
            },
          ),
        ),
      ),
    );
  }
}
