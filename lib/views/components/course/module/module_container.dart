import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppText,
        AppColors,
        AppString,
        ModuleDefaultButton,
        CoursePageResponsive,
        AppCustomResponsive,
        MyCompletedModuleProgress,
        MyCurrentModuleProgress,
        ModuleProgressIcon;

class ModuleContainer extends StatelessWidget {
  final VoidCallback onPressed;
  final List<Map<String, dynamic>> courseModuleSampleData;
  final int totalModuleCount;
  final int noOfLockLessons;

  const ModuleContainer({
    Key? key,
    required this.courseModuleSampleData,
    required this.totalModuleCount,
    required this.noOfLockLessons,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isMobileLarge = AppCustomResponsive.isMobileLarge(context);

    final double height =
        CoursePageResponsive().getModuleContainerHeight(context);
    final double width =
        CoursePageResponsive().getModuleContainerWidth(context);

    return Column(
      children: courseModuleSampleData.map((item) {
        int completedModuleCount = item['completedModuleCount'] ?? 0;
        String moduleDisplayText;
        Color moduleTextColor;
        Color moduleButtonColor;
        Color moduleButtonBorderColor;
        Color moduleContainerColor;

        Widget badgeWidget;

        if (completedModuleCount == totalModuleCount) {
          moduleDisplayText = AppString.rePass;
          moduleTextColor = AppColors.black;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.ceruleanBlue;
          moduleContainerColor = AppColors.white;
          badgeWidget = const MyCompletedModuleProgress();
        } else if (completedModuleCount >= 1 &&
            completedModuleCount < totalModuleCount) {
          moduleDisplayText = AppString.continues;
          moduleTextColor = AppColors.blue;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.blue;
          moduleContainerColor = AppColors.blue;
          badgeWidget = MyCurrentModuleProgress(
              totalModuleCount: totalModuleCount,
              completedModuleCount: completedModuleCount);
        } else if (completedModuleCount == 0) {
          if (item['moduleId'] == AppString.testing) {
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
        TextStyle moduleDescriptionTextStyle = AppText.title_16_4.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.011 : width * 0.013,
        );
        TextStyle moduleCountTextStyle = AppText.title_18_7.copyWith(
          color: (moduleDisplayText == AppString.continues ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
          fontSize: isMobileLarge ? width * 0.012 : width * 0.014,
        );

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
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
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(40, 0, 12, 0),
                                child: Center(
                                  child: badgeWidget,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.only(left: 24),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item['moduleId'],
                                        style: moduleIdTextStyle),
                                    const SizedBox(height: 6),
                                    Text(item['moduleTitle'],
                                        style: moduleTitleTextStyle),
                                    const SizedBox(height: 6),
                                    Text(item['moduleSubTitle'],
                                        style: moduleSubTitleTextStyle),
                                    const SizedBox(height: 6),
                                    Text(item['moduleDescription'],
                                        style: moduleDescriptionTextStyle),
                                    const SizedBox(height: 6),
                                    if (item['moduleId'] != AppString.testing)
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          (completedModuleCount == 0)
                                              ? const Icon(Icons.lock)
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
                          ],
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            padding: const EdgeInsets.only(right: 42),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                ModuleDefaultButton(
                                  commonButtonText: moduleDisplayText,
                                  fontSize: isMobileLarge
                                      ? width * 0.008
                                      : width * 0.014,
                                  textColor: moduleTextColor,
                                  buttonColor: moduleButtonColor,
                                  borderColor: moduleButtonBorderColor,
                                  onPressed: onPressed,
                                  style: AppText.title_16_5.copyWith(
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
}
