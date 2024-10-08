import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppResponsive,
        AppString,
        AppText,
        HomeResponsive,
        MyCompletedModuleProgress,
        MyCurrentModuleProgress;

class MyCurrentModuleWidget extends StatelessWidget {
  final int moduleId;
  final String moduleBadgeName;
  final String title;
  final String? subtitle;
  final int totalModuleCount;
  final int completedModuleCount;

  const MyCurrentModuleWidget({
    super.key,
    required this.moduleId,
    required this.moduleBadgeName,
    required this.title,
    this.subtitle,
    required this.totalModuleCount,
    required this.completedModuleCount,
  });

  @override
  Widget build(BuildContext context) {
    final summary = title.isNotEmpty
        ? stripHtmlTags(title)
        : AppString.noDescriptionAvailable;

    final double radius = HomeResponsive().getRadius(context);
    final double centerContainerSize =
        HomeResponsive().centerContainerSize(context);

    return Container(
      padding:
          AppResponsive.isDesktop(context) ? const EdgeInsets.all(20) : null,
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: AppColors.grey,
          width: 1.0,
        ),
        color:
            totalModuleCount == completedModuleCount ? AppColors.white : null,
        borderRadius: BorderRadius.circular(10),
        gradient: totalModuleCount != completedModuleCount
            ? AppColors.linearGradient9
            : null,
      ),
      child: Row(
        //my progress circal
        children: [
          if (totalModuleCount != completedModuleCount)
            MyCurrentModuleProgress(
              completedModuleCount: completedModuleCount,
              totalModuleCount: totalModuleCount,
              radius: radius,
              centerContainerSize: centerContainerSize,
            ),
          if (totalModuleCount == completedModuleCount)
            MyCompletedModuleProgress(
              completedModuleCount: completedModuleCount,
              radius: radius,
              centerContainerSize: centerContainerSize,
              lineWidth: 5.0,
              iconSize: 50.0,
            ),
          //my current module details
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.only(left: 10),
              height: 175,
              // color: AppColors.red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${AppString.module} $moduleId',
                    style: AppText.title_14_4.copyWith(
                      color: totalModuleCount != completedModuleCount
                          ? AppColors.white
                          : AppColors.black,
                    ),
                  ),
                  Text(
                    moduleBadgeName,
                    style: AppText.title_18_7.copyWith(
                      color: totalModuleCount != completedModuleCount
                          ? AppColors.white
                          : AppColors.black,
                    ),
                  ),
                  Tooltip(
                    message: summary,
                    child: Text(
                      summary,
                      style: AppText.title_16_5.copyWith(
                        color: totalModuleCount != completedModuleCount
                            ? AppColors.white
                            : AppColors.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    '$completedModuleCount/$totalModuleCount',
                    style: AppText.title_18_7.copyWith(
                      color: totalModuleCount != completedModuleCount
                          ? AppColors.white
                          : AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String stripHtmlTags(String htmlText) {
    RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(exp, '');
  }
}
