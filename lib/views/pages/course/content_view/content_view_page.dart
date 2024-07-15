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
  bool loadActivityWindow = false;
  bool initialDataLoaded = false;
  int? moduleId;
  int? activityId;
  int? courseId;
  String? activityName;
  String? activityDescription;
  String? activityIdentification;
  String? activityMimetype;
  String? activityUrl;

  void toggleLoadActivityWindow() {
    setState(() {
      loadActivityWindow = !loadActivityWindow;
    });
  }

  void setInitialDataLoaded() {
    setState(() {
      initialDataLoaded = true;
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
                    onPressed: (moduleId,
                        activityId,
                        courseId,
                        activityName,
                        activityDescription,
                        activityIdentification,
                        activityMimetype,
                        activityUrl) {
                      if (!initialDataLoaded) {
                        setInitialDataLoaded();
                      }
                      toggleLoadActivityWindow();

                      setState(() {
                        this.moduleId = moduleId;
                        this.activityId = activityId;
                        courseId = courseId;
                        this.activityName = activityName;
                        this.activityDescription = activityDescription;
                        this.activityIdentification = activityIdentification;
                        this.activityMimetype = activityMimetype;
                        this.activityUrl = activityUrl;
                      });
                    },
                  ),
                  if (!AppResponsive.isMobile(context))
                    const SizedBox(
                      width: 16,
                    ),
                  //content view section
                  // Load IntroContentViewSectionPage only at the first time
                  initialDataLoaded
                      ? (loadActivityWindow
                          ? ContentViewSectionPage(
                              courseId: widget.courseId,
                              fullName: widget.fullName,
                              moduleId: moduleId!,
                              activityId: activityId!,
                              activityName: activityName,
                              activityDescription: activityDescription,
                              activityIdentification: activityIdentification,
                              activityMimetype: activityMimetype,
                              activityUrl: activityUrl,
                            )
                          : ContentViewSectionPage(
                              courseId: widget.courseId,
                              fullName: widget.fullName,
                              moduleId: moduleId!,
                              activityId: activityId!,
                              activityName: activityName,
                              activityDescription: activityDescription,
                              activityIdentification: activityIdentification,
                              activityMimetype: activityMimetype,
                              activityUrl: activityUrl,
                            ))
                      : const IntroContentViewSectionPage(),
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
