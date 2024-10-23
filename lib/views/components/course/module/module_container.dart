import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppResponsive,
        AppString,
        AppText,
        CoursePageResponsive,
        ModuleDefaultButton,
        ModuleProgressIcon,
        MyCompletedModuleProgress,
        MyCurrentModuleProgress;

class ModuleContainer extends StatelessWidget {
  final VoidCallback onPressed;
  final List<dynamic> modules;
  final int totalModuleCount;
  final int totalCompleted;
  final int noOfLockLessons;
  final String moduleTitle;
  final int modulesWithoutActivityStatus;
  final String? summary;
  final int moduleId;

  const ModuleContainer({
    super.key,
    required this.totalModuleCount,
    required this.noOfLockLessons,
    required this.onPressed,
    required this.moduleTitle,
    required this.modules,
    required this.totalCompleted,
    required this.modulesWithoutActivityStatus,
    this.summary,
    required this.moduleId,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileLarge = AppCustomResponsive.isMobileLarge(context);

    final double height =
        CoursePageResponsive().getModuleContainerHeight(context);
    final double width =
        CoursePageResponsive().getModuleContainerWidth(context);
    final double radius = CoursePageResponsive().getModuleRadius(context);
    final double centerContainerSize =
        CoursePageResponsive().getModuleCenterContainerSize(context);
    final double centerIconSize =
        CoursePageResponsive().getModuleCenterIconSize(context);
    final TextStyle myCurrentModuleTextStyle =
        CoursePageResponsive().getMyCurrentModuleTextStyle(context);

    return Column(
      children: modules.map((item) {
        int completedModuleCount = totalCompleted;
        String moduleDisplayText;
        Color moduleTextColor;
        Color moduleButtonColor;
        Color moduleButtonBorderColor;
        Color moduleContainerColor;

        Widget badgeWidget;

        if (completedModuleCount == totalModuleCount &&
            modulesWithoutActivityStatus == 1) {
          moduleDisplayText = AppString.rePass;
          moduleTextColor = AppColors.black;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.ceruleanBlue;
          moduleContainerColor = AppColors.white;
          badgeWidget = MyCompletedModuleProgress(
            completedModuleCount: completedModuleCount,
            radius: radius,
            centerContainerSize: centerContainerSize,
            lineWidth: 5.0,
            iconSize: centerIconSize,
          );
        } else if (completedModuleCount >= 1 &&
            completedModuleCount < totalModuleCount) {
          moduleDisplayText = AppString.continues;
          moduleTextColor = AppColors.blue;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.blue;
          moduleContainerColor = AppColors.blue;
          badgeWidget = MyCurrentModuleProgress(
            totalModuleCount: totalModuleCount,
            completedModuleCount: completedModuleCount,
            radius: radius,
            centerContainerSize: centerContainerSize,
            myCurrentModuleTextStyle: myCurrentModuleTextStyle,
          );
        } else if (completedModuleCount == 0) {
          if (modulesWithoutActivityStatus == 0) {
            moduleDisplayText = AppString.unlock;
            moduleTextColor = AppColors.white;
            moduleButtonColor = AppColors.summerSkyBlue;
            moduleButtonBorderColor = AppColors.blue;
            moduleContainerColor = AppColors.blue;
            badgeWidget = ModuleProgressIcon(
              totalModuleCount: totalModuleCount,
              completedModuleCount: completedModuleCount,
              backgroundColor: AppColors.white,
              iconColor: AppColors.white,
              centerContainerColor: AppColors.white.withOpacity(0.1),
              iconUsage: 'unlock',
              radius: radius,
              centerContainerSize: centerContainerSize,
              iconSize: centerIconSize,
            );
          } else {
            moduleDisplayText = AppString.startLearning;
            moduleTextColor = AppColors.bodyText;
            moduleButtonColor = AppColors.white;
            moduleButtonBorderColor = AppColors.frenchGrey;
            moduleContainerColor = AppColors.white;
            badgeWidget = ModuleProgressIcon(
              totalModuleCount: totalModuleCount,
              completedModuleCount: completedModuleCount,
              backgroundColor: AppColors.grey,
              iconColor: AppColors.grey,
              centerContainerColor: AppColors.grey.withOpacity(0.2),
              radius: radius,
              centerContainerSize: centerContainerSize,
              iconSize: centerIconSize,
            );
          }
        } else {
          moduleDisplayText = AppString.unlock;
          moduleTextColor = AppColors.blue;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.blue;
          moduleContainerColor = AppColors.blue;
          badgeWidget = ModuleProgressIcon(
            totalModuleCount: totalModuleCount,
            completedModuleCount: completedModuleCount,
            backgroundColor: AppColors.white,
            iconColor: AppColors.white,
            centerContainerColor: AppColors.white.withOpacity(0.1),
            radius: radius,
            centerContainerSize: centerContainerSize,
            iconSize: centerIconSize,
          );
        }

        TextStyle moduleIdTextStyle = AppText.title_14_4.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.008 : width * 0.010,
        );
        TextStyle moduleTitleTextStyle = AppText.title_18_7.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.012 : width * 0.014,
        );
        TextStyle moduleSubTitleTextStyle = AppText.title_16_5.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.010 : width * 0.012,
        );
        TextStyle moduleCountTextStyle = AppText.title_18_7.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.012 : width * 0.014,
        );

        return Container(
          padding: AppResponsive.isMobile(context)
              ? const EdgeInsets.symmetric(vertical: 3.0, horizontal: 10.0)
              : const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
          child: Center(
            child: Column(
              children: [
                Container(
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: moduleContainerColor,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [badgeWidget],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 5,
                        child: Container(
                          padding: const EdgeInsets.only(left: 0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${AppString.module} $moduleId',
                                  style: moduleIdTextStyle),
                              const SizedBox(height: 6),
                              Text(moduleTitle, style: moduleTitleTextStyle),
                              const SizedBox(height: 6),
                              Text(
                                summary != null && summary!.isNotEmpty
                                    ? stripHtmlTags(summary!)
                                    : AppString.noDescriptionAvailable,
                                style: moduleSubTitleTextStyle,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 6),
                              const SizedBox(height: 6),
                              if (modulesWithoutActivityStatus == 1)
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (completedModuleCount == 0)
                                        ? Icon(
                                            Icons.lock,
                                            size: AppCustomResponsive
                                                    .isMobileSmall(context)
                                                ? 10
                                                : 23.0,
                                          )
                                        : const SizedBox.shrink(),
                                    Text(
                                      (completedModuleCount != 0)
                                          ? '$completedModuleCount/$totalModuleCount'
                                          : '$noOfLockLessons ${noOfLockLessons == 1 ? AppString.lesson : AppString.lessons}',
                                      style: moduleCountTextStyle,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            padding: const EdgeInsets.only(right: 0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                ModuleDefaultButton(
                                  commonButtonText: moduleDisplayText,
                                  fontSize: AppResponsive.isMobile(context)
                                      ? !AppCustomResponsive.isMobileSmall(
                                              context)
                                          ? width * 0.008
                                          : width * 0.015
                                      : AppCustomResponsive.isTabletSmall(
                                              context)
                                          ? width * 0.0113
                                          : width * 0.014,
                                  textColor: moduleTextColor,
                                  buttonColor: moduleButtonColor,
                                  borderColor: moduleButtonBorderColor,
                                  onPressed: onPressed,
                                  style: AppText.title_14_5.copyWith(
                                    color: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  String stripHtmlTags(String htmlText) {
    RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(exp, '');
  }
}
