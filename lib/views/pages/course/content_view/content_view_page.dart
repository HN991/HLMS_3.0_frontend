import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        ContentListPage,
        ContentViewSectionPage,
        GoToPreviousModulePage,
        IntroContentViewSectionPage;

class ContentViewPage extends StatefulWidget {
  final int courseId;
  final String? fullName;

  const ContentViewPage({super.key, required this.courseId, this.fullName});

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
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              //previous section
              Column(
                children: [
                  GoToPreviousModulePage(
                    fullName: widget.fullName,
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              //content list
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ContentListPage(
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
                  ),
                  if (!AppResponsive.isMobile(context))
                    const SizedBox(
                      width: 16,
                    ),
                  //content view section
                  // Load IntroContentViewSectionPage only at the first time
                  if (initialDataLoaded)
                    ContentViewSectionPage(
                      courseId: widget.courseId,
                      fullName: widget.fullName,
                      moduleId: moduleId ?? 0,
                      activityId: activityId ?? 0,
                      activityName: activityName ?? '',
                      activityDescription: activityDescription ?? '',
                      activityIdentification: activityIdentification ?? '',
                      activityMimetype: activityMimetype ?? '',
                      activityUrl: activityUrl ?? '',
                    )
                  else
                    const IntroContentViewSectionPage(),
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
}
