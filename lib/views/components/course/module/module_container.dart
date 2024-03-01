import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppText,
        AppColors,
        AppString,
        AppImages,
        ModuleDefaultButton,
        BadgePercentage;

class ModuleContainer extends StatelessWidget {
  final List<Map<String, dynamic>> courseModuleSampleData;
  final int totalModuleCount;
  final int noOfLockLessons;

  const ModuleContainer({
    Key? key,
    required this.courseModuleSampleData,
    required this.totalModuleCount,
    required this.noOfLockLessons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: courseModuleSampleData.map((item) {
        int completedModuleCount = item['completedModuleCount'] ?? 0;
        String moduleDisplayText;
        Color moduleTextColor;
        Color moduleButtonColor;
        Color moduleButtonBorderColor;
        Color moduleContainerColor;
        String moduleImagePath;

        if (completedModuleCount == totalModuleCount) {
          moduleDisplayText = AppString.rePass;
          moduleTextColor = AppColors.black;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.mainBlue;
          moduleContainerColor = AppColors.white;
          moduleImagePath = AppImages.badgeFour;
        } else if (completedModuleCount >= 1 &&
            completedModuleCount < totalModuleCount) {
          moduleDisplayText = AppString.continuous;
          moduleTextColor = AppColors.commonBlue;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.commonBlue;
          moduleContainerColor = AppColors.commonBlue;
          moduleImagePath = AppImages.defaultBadge;
        } else if (completedModuleCount == 0) {
          if (item['moduleId'] == AppString.testing) {
            moduleDisplayText = AppString.unlock;
            moduleTextColor = AppColors.white;
            moduleButtonColor = AppColors.summerSkyBlue;
            moduleButtonBorderColor = AppColors.commonBlue;
            moduleContainerColor = AppColors.commonBlue;
            moduleImagePath = AppImages.defaultBadge;
          } else {
            moduleDisplayText = AppString.startLearning;
            moduleTextColor = AppColors.bodyText;
            moduleButtonColor = AppColors.white;
            moduleButtonBorderColor = AppColors.frenchGrey;
            moduleContainerColor = AppColors.white;
            moduleImagePath = AppImages.defaultBadge;
          }
        } else {
          moduleDisplayText = AppString.unlock;
          moduleTextColor = AppColors.commonBlue;
          moduleButtonColor = AppColors.white;
          moduleButtonBorderColor = AppColors.commonBlue;
          moduleContainerColor = AppColors.commonBlue;
          moduleImagePath = AppImages.defaultBadge;
        }

        TextStyle moduleIdTextStyle = AppText.title_14_4.copyWith(
          color: (moduleDisplayText == AppString.continuous ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
        );
        TextStyle moduleTitleTextStyle = AppText.title_18_7.copyWith(
          color: (moduleDisplayText == AppString.continuous ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
        );
        TextStyle moduleSubTitleTextStyle = AppText.title_16_5.copyWith(
          color: (moduleDisplayText == AppString.continuous ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
        );
        TextStyle moduleDescriptionTextStyle = AppText.title_16_4.copyWith(
          color: (moduleDisplayText == AppString.continuous ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
        );
        TextStyle moduleCountTextStyle = AppText.title_18_7.copyWith(
          color: (moduleDisplayText == AppString.continuous ||
                  moduleDisplayText == AppString.unlock)
              ? AppColors.white
              : AppColors.bodyText,
        );

        double percentage = (completedModuleCount / totalModuleCount) * 100;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
          child: Center(
            child: Column(
              children: [
                Container(
                  width: 1268,
                  height: 226,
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
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    BadgePercentage(
                                      badgeProgress: percentage,
                                      badgeImage: moduleImagePath,
                                      badgeWidth: 186,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(8),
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
                        child: Container(
                          padding: const EdgeInsets.only(right: 42),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              ModuleDefaultButton(
                                commonButtonText: moduleDisplayText,
                                textColor: moduleTextColor,
                                buttonColor: moduleButtonColor,
                                borderColor: moduleButtonBorderColor,
                                onPressed: () {},
                                style: AppText.title_16_5.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                            ],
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
