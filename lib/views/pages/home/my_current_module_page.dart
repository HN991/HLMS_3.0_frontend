import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppResponsive,
        AppString,
        CourseApi,
        CourseProvider,
        EnrolProvider,
        MyCurrentModuleTitle,
        MyCurrentModuleWidget;

class MyCurrentModulePage extends StatefulWidget {
  const MyCurrentModulePage({super.key});

  @override
  State<MyCurrentModulePage> createState() => _MyCurrentModulePageState();
}

class _MyCurrentModulePageState extends State<MyCurrentModulePage> {
  late Future<dynamic> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = _fetchData(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const MyCurrentModuleTitle(),

        // My current modules list
        SizedBox(
          height: AppResponsive.isDesktop(context) ? 700 : 600,
          child: Builder(
            builder: (context) {
              final courseProvider = Provider.of<CourseProvider>(context);
              return AppFutureBuilder(
                fetchData: () => _futureData,
                successBuilder: () {
                  if (courseProvider.courses.isNotEmpty) {
                    return ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: courseProvider.courses.length,
                      itemBuilder: (context, index) {
                        final myCurrentModule = courseProvider.courses[index];
                        final totalModuleContent =
                            _calculateTotalContent(myCurrentModule.modules);
                        final totalCompleted =
                            _calculateTotalCompleted(myCurrentModule.modules);
                        return MyCurrentModuleWidget(
                          moduleId: myCurrentModule.id,
                          moduleBadgeName: myCurrentModule.name!,
                          title: myCurrentModule.summary!,
                          totalModuleCount: totalModuleContent,
                          completedModuleCount: totalCompleted,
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
      ],
    );
  }

  Future<void> _fetchData(context, {bool forceFetch = false}) async {
    final enrolProvider = Provider.of<EnrolProvider>(context, listen: false);
    final moduleProvider = Provider.of<CourseProvider>(context, listen: false);
    final courseId = await _fetchMainAPI(enrolProvider, forceFetch: forceFetch);
    if (courseId != 0) {
      await Future.wait([
        _fetchSecondAPI(moduleProvider, courseId, forceFetch: forceFetch),
      ]);
    }
    // Sort courses after fetching
    _sortCourses(moduleProvider);
  }

  Future<int> _fetchMainAPI(EnrolProvider provider,
      {bool forceFetch = false}) async {
    await provider.fetchEnrolData();

    int courseId = 0;
    int latestLastAccess = 0;

    if (provider.enrols.isNotEmpty) {
      try {
        for (var enrol in provider.enrols) {
          if (enrol.lastaccess != null && enrol.lastaccess > latestLastAccess) {
            latestLastAccess = enrol.lastaccess;
            courseId = enrol.id;
          }
        }
      } catch (e) {
        // Handle error
      }
    }
    return courseId;
  }

  Future<void> _fetchSecondAPI(CourseProvider provider, int courseId,
      {bool forceFetch = false}) async {
    if (courseId == 0) {
      return;
    }
    await provider.fetchCourseData(
      courseId: courseId,
      api: CourseApi.coreCourseGetContents,
    );
  }

  void _sortCourses(CourseProvider provider) {
    provider.courses.sort((a, b) {
      final totalA = _calculateTotalContent(a.modules);
      final completedA = _calculateTotalCompleted(a.modules);
      final totalB = _calculateTotalContent(b.modules);
      final completedB = _calculateTotalCompleted(b.modules);

      if (completedA == totalA && completedB != totalB) {
        return 1;
      } else if (completedB == totalB && completedA != totalA) {
        return -1;
      } else {
        return 0;
      }
    });
  }

  int _calculateTotalContent(List<dynamic>? modules) {
    if (modules != null && modules.isNotEmpty) {
      return modules.length;
    } else {
      return 0;
    }
  }

  int _calculateTotalCompleted(List<dynamic>? modules) {
    if (modules != null && modules.isNotEmpty) {
      int totalCompleted = 0;
      for (var module in modules) {
        if ((module.completion == 1 || module.completion == 2) &&
            (module.completionData?.state == 1 ||
                module.completionData?.state == 2)) {
          totalCompleted++;
        }
      }
      return totalCompleted;
    } else {
      return 0;
    }
  }
}
