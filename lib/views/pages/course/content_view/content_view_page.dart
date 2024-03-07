import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        ContentListPage,
        ContentViewSectionPage,
        GoToNextModulePage,
        GoToPreviousModulePage;

class ContentViewPage extends StatelessWidget {
  const ContentViewPage({super.key});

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
                  const ContentListPage(),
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
