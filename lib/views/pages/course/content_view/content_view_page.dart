import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        AppRoutes,
        ChapterHeader,
        ContentListPage,
        ContentViewSectionPage,
        GoToPreviousModulePage,
        IntroContentViewSectionPage,
        generateSlug;

class ContentViewPage extends StatefulWidget {
  final int courseId;
  final String? fullName;

  const ContentViewPage({
    super.key,
    required this.courseId,
    this.fullName,
  });

  @override
  State<ContentViewPage> createState() => _ContentViewPageState();
}

class _ContentViewPageState extends State<ContentViewPage> {
  bool initialDataLoaded = false;
  int? moduleId;
  int? activityId;
  int? courseId;
  String? activityName;
  String? activityDescription;
  String? activityIdentification;
  String? activityMimetype;
  String? activityUrl;

  void setInitialDataLoaded() {
    setState(() {
      initialDataLoaded = true;
    });
  }

  void updateActivityData(
    int moduleId,
    int activityId,
    int courseId,
    String activityName,
    String activityDescription,
    String activityIdentification,
    String activityMimetype,
    String activityUrl,
  ) {
    setState(() {
      this.moduleId = moduleId;
      this.activityId = activityId;
      this.courseId = courseId;
      this.activityName = activityName;
      this.activityDescription = activityDescription;
      this.activityIdentification = activityIdentification;
      this.activityMimetype = activityMimetype;
      this.activityUrl = activityUrl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: AppResponsive.isDesktop(context)
              ? const EdgeInsets.all(25.0)
              : EdgeInsets.fromLTRB(AppResponsive.isTablet(context) ? 10.0 : 12,
                  10.0, 12.0, 10.0),
          child: Column(
            children: [
              //previous section
              Column(
                children: [
                  GoToPreviousModulePage(
                    fullName: widget.fullName,
                    onPressed: () {
                      final slug =
                          generateSlug(widget.fullName!, widget.courseId);
                      context.go('${AppRoutes.course}/$slug',
                          extra: widget.fullName);
                    },
                  )
                ],
              ),
              SizedBox(
                height: AppResponsive.isDesktop(context) ? 20 : 15,
              ),
              //content list
              Row(
                mainAxisAlignment: AppResponsive.isDesktop(context)
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (AppResponsive.isDesktop(context)) buildContentList(),
                  if (AppResponsive.isDesktop(context))
                    const SizedBox(
                      width: 16,
                    ),
                  //content view section
                  // Load IntroContentViewSectionPage only at the first time
                  if (initialDataLoaded)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ContentViewSectionPage(
                            courseId: widget.courseId,
                            fullName: widget.fullName,
                            moduleId: moduleId ?? 0,
                            activityId: activityId ?? 0,
                            activityName: activityName ?? '',
                            activityDescription: activityDescription ?? '',
                            activityIdentification:
                                activityIdentification ?? '',
                            activityMimetype: activityMimetype ?? '',
                            activityUrl: activityUrl ?? '',
                          ),
                          if (!AppResponsive.isDesktop(context))
                            const ChapterHeader(
                              bottomMargin: 1.0,
                            ),
                          if (!AppResponsive.isDesktop(context))
                            Padding(
                              padding: AppResponsive.isTablet(context)
                                  ? const EdgeInsets.only(left: 14.0)
                                  : const EdgeInsets.only(left: 0),
                              child: buildContentList(),
                            ),
                        ],
                      ),
                    )
                  else
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const IntroContentViewSectionPage(),
                          if (!AppResponsive.isDesktop(context))
                            const ChapterHeader(
                              bottomMargin: 2.0,
                            ),
                          if (!AppResponsive.isDesktop(context))
                            Padding(
                              padding: AppResponsive.isTablet(context)
                                  ? const EdgeInsets.only(left: 14.0)
                                  : const EdgeInsets.only(left: 0),
                              child: buildContentList(),
                            ),
                        ],
                      ),
                    ),
                ],
              ),

              //goto next module section
              // const Row(
              //   children: [
              //     GoToNextModulePage(),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContentList() {
    return ContentListPage(
      courseId: widget.courseId,
      fullName: widget.fullName,
      onPressed: (
        int moduleId,
        int activityId,
        int courseId,
        String activityName,
        String activityDescription,
        String activityIdentification,
        String activityMimetype,
        String activityUrl,
        Future<void> Function() fetchData,
      ) async {
        if (!initialDataLoaded) {
          setInitialDataLoaded();
        }

        await fetchData();

        updateActivityData(
          moduleId,
          activityId,
          courseId,
          activityName,
          activityDescription,
          activityIdentification,
          activityMimetype,
          activityUrl,
        );
      },
    );
  }
}
