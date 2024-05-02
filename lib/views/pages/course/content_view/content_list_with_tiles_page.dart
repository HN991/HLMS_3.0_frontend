import 'package:flutter/material.dart';

import 'package:timeline_tile/timeline_tile.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImageUrlModifier,
        AppResponsive,
        AppText,
        ContentModuleProgress,
        ContentName,
        CourseModuleName,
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

      return SizedBox(
        height: 50,
        child: TimelineTile(
          isFirst: modules.indexOf(module) == 0,
          isLast: isLastModule,
          alignment: TimelineAlign.manual,
          lineXY: 0.1,
          beforeLineStyle: LineStyle(
            color: completionState == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
          ),
          afterLineStyle: LineStyle(
            color: completionState == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
          ),
          indicatorStyle: IndicatorStyle(
            color: completionState == 1
                ? AppColors.green
                : AppColors.antiflashWhite,
            width: 25,
            padding: const EdgeInsets.all(8),
            iconStyle: IconStyle(
              iconData: completionState == 1 ? Icons.done : Icons.lock,
              color: completionState == 1 ? AppColors.white : AppColors.grey,
            ),
          ),
          endChild: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ContentName(
              name: TextButton(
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
                child: Text(
                  activityName ?? '',
                  style: AppText.title_16_4.copyWith(color: AppColors.black),
                ),
              ),
            ),
          ),
        ),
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
      if ((module.completion == 1 || module.completion == 2) &&
          (module.completionData?.state == 1 ||
              module.completionData?.state == 2)) {
        completionState = 1;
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
