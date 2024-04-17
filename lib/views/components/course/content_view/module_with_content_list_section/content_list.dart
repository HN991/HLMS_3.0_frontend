import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, ContentModuleProgress, CourseModuleName;

class ContentList extends StatelessWidget {
  final int moduleId;
  final String moduleName;
  final int totalContent;
  final int totalCompleted;

  const ContentList({
    super.key,
    required this.moduleId,
    required this.moduleName,
    required this.totalContent,
    required this.totalCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.grey.withAlpha(200)),
      ),
      margin: AppResponsive.isDesktop(context)
          ? const EdgeInsets.symmetric(vertical: 5)
          : const EdgeInsets.symmetric(vertical: 3),
      child: ExpansionTile(
        collapsedIconColor: Colors.black,
        shape: const StarBorder(side: BorderSide.none),
        title: Row(
          children: [
            ContentModuleProgress(
              totalCompleted: totalCompleted,
              totalContent: totalContent,
            ),
            const SizedBox(
              width: 30,
            ),
            CourseModuleName(
              moduleId: moduleId,
              moduleName: moduleName,
            ),
          ],
        ),
        children: const [
          // ContentTimelineTile(modules: module['modules']),
        ],
      ),
    );
  }
}
