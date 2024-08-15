import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppResponsive,
        AppString,
        ContentListWithTilesPage,
        CourseApi,
        CoursePageResponsive,
        CourseProvider;

class ContentListPage extends StatefulWidget {
  final int courseId;
  final String? fullName;
  final void Function(int, int, int, String, String, String, String, String,
      Future<void> Function()) onPressed;

  const ContentListPage({
    super.key,
    required this.courseId,
    this.fullName,
    required this.onPressed,
  });

  @override
  State<ContentListPage> createState() => _ContentListPageState();
}

class _ContentListPageState extends State<ContentListPage> {
  late Future<void> _fetchActivityListDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchActivityListDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final activityListProvider =
        Provider.of<CourseProvider>(context, listen: false);
    await activityListProvider.fetchCourseData(
        courseId: widget.courseId,
        api: CourseApi.coreCourseGetContents,
        forceFetch: true);
  }

  @override
  Widget build(BuildContext context) {
    final double listWidth =
        CoursePageResponsive().getContentListWidth(context);

    return Row(
      mainAxisAlignment: AppResponsive.isDesktop(context)
          ? MainAxisAlignment.start
          : MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //content list section
        Container(
          padding: AppResponsive.isDesktop(context)
              ? const EdgeInsets.all(16)
              : null,
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
              color: AppColors.white,
            ),
            borderRadius: AppResponsive.isDesktop(context)
                ? BorderRadius.circular(20)
                : null,
            color: AppColors.white,
          ),
          height: AppResponsive.isDesktop(context) ? 1000 : 400,
          width: listWidth,
          child: SizedBox(
            child: Consumer<CourseProvider>(
              builder: (context, courseProvider, _) {
                return AppFutureBuilder(
                  fetchData: () => _fetchActivityListDataFuture,
                  successBuilder: () {
                    if (courseProvider.courses.isNotEmpty) {
                      return ListView.builder(
                        itemCount: courseProvider.courses.length,
                        itemBuilder: (BuildContext context, int index) {
                          final courseModule = courseProvider.courses[index];
                          final totalContent =
                              _calculateTotalContent(courseModule.modules);
                          final totalCompleted =
                              _calculateTotalCompleted(courseModule.modules);
                          final token = courseProvider.getToken();

                          return ContentListWithTilesPage(
                            moduleId: courseModule.id,
                            moduleName: courseModule.name!,
                            totalContent: totalContent,
                            totalCompleted: totalCompleted,
                            modules: courseModule.modules!,
                            onPressed: (moduleId,
                                activityId,
                                courseId,
                                activityName,
                                activityDescription,
                                activityIdentification,
                                activityMimetype,
                                activityUrl) {
                              widget.onPressed(
                                moduleId,
                                activityId,
                                courseId,
                                activityName,
                                activityDescription,
                                activityIdentification,
                                activityMimetype,
                                activityUrl,
                                _fetchData,
                              );
                            },
                            courseId: widget.courseId,
                            token: token,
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
        if (!AppResponsive.isMobile(context))
          const SizedBox(
            width: 16,
          ),
      ],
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
