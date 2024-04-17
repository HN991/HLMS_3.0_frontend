import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        ContentListPage,
        ContentViewSectionPage,
        GoToNextModulePage,
        GoToPreviousModulePage;

class ContentViewPage extends StatelessWidget {
  final int courseId;
  final String? fullName;

  const ContentViewPage({super.key, required this.courseId, this.fullName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              //previous section
              const Column(
                children: [GoToPreviousModulePage()],
              ),
              const SizedBox(
                height: 20,
              ),
              //content list and content view -video
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ContentListPage(courseId: courseId, fullName: fullName),
                  if (!AppResponsive.isMobile(context))
                    const SizedBox(
                      width: 16,
                    ),
                  //content view section
                  const ContentViewSectionPage(),
                ],
              ),

              //goto next module section
              const Row(
                children: [
                  GoToNextModulePage(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
