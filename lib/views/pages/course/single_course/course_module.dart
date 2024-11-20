import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppString,
        CourseApi,
        CoursePageResponsive,
        ModuleContainer,
        CourseProvider;

class CourseModule extends StatelessWidget {
  final VoidCallback onPressed;
  final int courseId;
  final String? fullName;
  const CourseModule(
      {super.key,
      required this.onPressed,
      required this.courseId,
      this.fullName});

  @override
  Widget build(BuildContext context) {
    final double width =
        CoursePageResponsive().getModuleContainerWidth(context);
    final double moduleContainerPaddingVertical =
        CoursePageResponsive().getModuleContainerPaddingVertical(context);
    final double moduleContainerPaddingHorizontal =
        CoursePageResponsive().getModuleContainerPaddingHorizontal(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        backgroundColor: AppColors.antiflashWhite,
        body: Padding(
          padding: EdgeInsets.symmetric(
              vertical: moduleContainerPaddingVertical,
              horizontal: moduleContainerPaddingHorizontal),
          child: Container(
            width: width,
            color: AppColors.antiflashWhite,
            child: Builder(
              builder: (context) {
                final courseProvider = Provider.of<CourseProvider>(context);
                return AppFutureBuilder(
                  fetchData: () async {
                    await courseProvider.fetchCourseData(
                      courseId: courseId,
                      api: CourseApi.coreCourseGetContents,
                    );
                  },
                  successBuilder: () {
                    if (courseProvider.courses.isNotEmpty) {
                      return ListView.builder(
                        itemCount: courseProvider.courses.length,
                        itemBuilder: (BuildContext context, int index) {
                          final courseModule = courseProvider.courses[index];

                          final totalModuleContent =
                              _calculateTotalContent(courseModule.modules);
                          final totalCompleted =
                              _calculateTotalCompleted(courseModule.modules);
                          final modulesWithoutActivityStatus =
                              _getModulesWithoutActivityStatus(
                                  courseModule.modules);
                          final noOfLockLessons =
                              _calculateNoOfLockLessons(courseModule.modules);

                          return ModuleContainer(
                            onPressed: onPressed,
                            modules: [courseModule],
                            totalModuleCount: totalModuleContent,
                            totalCompleted: totalCompleted,
                            noOfLockLessons: noOfLockLessons,
                            moduleId: courseModule.id,
                            moduleTitle: courseModule.name!,
                            modulesWithoutActivityStatus:
                                modulesWithoutActivityStatus,
                            summary: courseModule.summary,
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
        ),
      ),
    );
  }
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

int _getModulesWithoutActivityStatus(List<dynamic>? modules) {
  if (modules == null || modules.isEmpty) {
    int modulesWithoutActivityStatus = 0;
    return modulesWithoutActivityStatus;
  } else {
    return 1;
  }
}

int _calculateNoOfLockLessons(List<dynamic>? modules) {
  if (modules != null && modules.isNotEmpty) {
    int noOfLockLessons = 0;
    for (var module in modules) {
      if ((module.completion == 1 || module.completion == 2) &&
          module.completionData?.state == 0) {
        noOfLockLessons++;
      }
    }
    return noOfLockLessons;
  } else {
    return 0;
  }
}
