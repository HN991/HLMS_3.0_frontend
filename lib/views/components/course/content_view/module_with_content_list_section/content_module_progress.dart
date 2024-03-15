import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, ProgressCircularPercentIndicator;

class ContentModuleProgress extends StatelessWidget {
  final double totalContent;
  final double totalCompleted;
  const ContentModuleProgress({
    super.key,
    required this.totalContent,
    required this.totalCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ProgressCircularPercentIndicator(
        radius: AppResponsive.isDesktop(context) ? 20 : 20,
        lineWidth: 3,
        percent: totalCompleted / totalContent,
        progressColor: totalCompleted / totalContent == 1
            ? AppColors.celadonGreen
            : AppColors.red,
        backgroundColor: totalCompleted / totalContent == 1
            ? AppColors.celadonGreen
            : AppColors.antiflashWhite,
        centerContainerHeight: AppResponsive.isDesktop(context) ? 35 : 35,
        centerContainerWidth: AppResponsive.isDesktop(context) ? 35 : 35,
        centerContainerColor: totalCompleted / totalContent == 1
            ? AppColors.celadonGreen
            : AppColors.antiflashWhite,
        centerChild: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: totalCompleted / totalContent == 1
                ? Icon(
                    Icons.done,
                    size: AppResponsive.isDesktop(context) ? 35 : 20,
                    color: AppColors.white,
                  )
                : totalCompleted / totalContent == 0
                    ? const Icon(
                        Icons.lock_outline,
                        size: 20,
                        color: AppColors.grey,
                      )
                    : Text('${(totalCompleted / totalContent * 100).toInt()}%',
                        style: AppText.title_12_7
                            .copyWith(color: AppColors.black)),
          ),
        ),
      ),
    );
  }
}
