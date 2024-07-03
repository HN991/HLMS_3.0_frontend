import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show ContentModuleProgress, ContentModuleName;

class ContentList extends StatelessWidget {
  final int totalCompleted;
  final int totalContent;
  final int moduleId;
  final String moduleName;

  const ContentList({
    super.key,
    required this.totalCompleted,
    required this.totalContent,
    required this.moduleId,
    required this.moduleName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ContentModuleProgress(
          totalCompleted: totalCompleted,
          totalContent: totalContent,
        ),
        const SizedBox(
          width: 30,
        ),
        Expanded(
          child: ContentModuleName(
            moduleId: moduleId,
            moduleName: moduleName,
          ),
        ),
      ],
    );
  }
}
