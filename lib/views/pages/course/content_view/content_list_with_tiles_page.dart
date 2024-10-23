import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImageUrlModifier,
        AppResponsive,
        ContentList,
        ContentTimeLineTile,
        Module;

class ContentListWithTilesPage extends StatelessWidget {
  final int courseId;
  final int moduleId;
  final String moduleName;
  final int totalContent;
  final int totalCompleted;
  final List<Module> modules;
  final void Function(int, int, int, String, String, String, String, String)
      onPressed;
  final String? token;

  const ContentListWithTilesPage({
    super.key,
    required this.moduleId,
    required this.moduleName,
    required this.totalContent,
    required this.totalCompleted,
    required this.modules,
    required this.onPressed,
    required this.courseId,
    this.token,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
            color: AppResponsive.isDesktop(context)
                ? AppColors.grey.withAlpha(200)
                : AppColors.white),
      ),
      margin: AppResponsive.isDesktop(context)
          ? const EdgeInsets.symmetric(vertical: 5)
          : const EdgeInsets.symmetric(vertical: 3),
      child: ExpansionTile(
        collapsedIconColor: Colors.black,
        shape: const RoundedRectangleBorder(side: BorderSide.none),
        title: ContentList(
          totalCompleted: totalCompleted,
          totalContent: totalContent,
          moduleId: moduleId,
          moduleName: moduleName,
        ),
        children: [
          Column(
            children: _buildModuleTiles(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildModuleTiles() {
    return modules.map<Widget>((module) {
      final isLastModule = modules.indexOf(module) == modules.length - 1;
      final activityName = _getActivityName([module]);
      final activityId = _getActivityId([module]);
      final completionState = _getCompletionState([module]);
      final activityDescription = _getActivityDescription([module]);
      final activityIdentification = _getActivityIdentification([module]);
      final activityMimetype = _getActivityMimetype([module]);
      final activityUrl = _getActivityUrl([module], token);

      return ContentTimeLineTile(
        isFirst: modules.indexOf(module) == 0,
        isLast: isLastModule,
        completionState: completionState,
        activityName: activityName,
        onPressed: () {
          onPressed(
            moduleId,
            activityId,
            courseId,
            activityName ?? '',
            activityDescription ?? '',
            activityIdentification ?? '',
            activityMimetype ?? '',
            activityUrl ?? '',
          );
        },
      );
    }).toList();
  }
}

String? _getActivityName(modules) {
  if (modules != null) {
    String activityName = '';
    for (var module in modules) {
      if (module.name != null) {
        activityName = module.name;
      }
    }
    return activityName;
  } else {
    return null;
  }
}

int _getCompletionState(modules) {
  if (modules != null) {
    int completionState = 0;
    for (var module in modules) {
      if ((module.completion == 2) &&
          (module.completionData?.state == 0 ||
              module.completionData?.state == 3) &&
          (module.completionData?.details.isNotEmpty) &&
          (module.completionData?.details.any((detail) =>
              detail.rulename == 'completionpassgrade' &&
              detail.rulevalue?.status == 3))) {
        completionState = 3;
      } else if ((module.completion == 1 || module.completion == 2) &&
          (module.completionData?.state == 1 ||
              module.completionData?.state == 2)) {
        completionState = 1;
      } else if (module.completion == 0) {
        completionState = 2;
      }
    }
    return completionState;
  } else {
    return 0;
  }
}

int _getActivityId(modules) {
  if (modules != null) {
    int activityId = 0;
    for (var module in modules) {
      if (module.id != null) {
        activityId = module.id;
      }
    }
    // print('activity Id: $activityId');
    return activityId;
  } else {
    return 0;
  }
}

String? _getActivityDescription(modules) {
  if (modules != null) {
    String activityDescription = '';
    for (var module in modules) {
      if (module.description != null) {
        activityDescription = module.description;
      }
    }
    return activityDescription;
  } else {
    return null;
  }
}

String? _getActivityIdentification(modules) {
  if (modules != null) {
    String activityIdentification = '';
    for (var module in modules) {
      if (module.modName != null) {
        activityIdentification = module.modName;
      }
    }
    return activityIdentification;
  } else {
    return null;
  }
}

String? _getActivityMimetype(modules) {
  if (modules != null) {
    String activityMimetype = '';
    for (var module in modules) {
      if (module.contents != null &&
          module.contents!.isNotEmpty &&
          module.contents!.first.mimeType != null) {
        activityMimetype = module.contents!.first.mimeType;
      }
    }
    return activityMimetype;
  } else {
    return null;
  }
}

String? _getActivityUrl(
  modules,
  String? token,
) {
  if (modules != null) {
    String activityUrl = '';
    for (var module in modules) {
      if (module.contents != null &&
          module.contents!.isNotEmpty &&
          module.contents!.first.fileUrl != null) {
        activityUrl = AppImageUrlModifier.modifyUrl(
          module.contents!.first.fileUrl,
          token ?? '',
        );
      }
    }
    return activityUrl;
  } else {
    return null;
  }
}
