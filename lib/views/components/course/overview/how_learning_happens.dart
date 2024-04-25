import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        CoursePageResponsive,
        AppString,
        AppText,
        LearningCard,
        TitleName;

class HowLearningHapeens extends StatelessWidget {
  const HowLearningHapeens({
    Key? key,
    required this.courseOverviewSampleData,
  }) : super(key: key);

  final List<Map<String, dynamic>> courseOverviewSampleData;

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double width =
        CoursePageResponsive().getOverviewHowLearningWidth(context);
    final double height =
        CoursePageResponsive().getOverviewHowLearningHeight(context);
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8.0),
          TitleName(
              title: AppString.howLearningHappens,
              fontStyle: isLaptopLarge
                  ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_18_7.copyWith(
                      color: AppColors.spaceCadet,
                    )),
          const SizedBox(height: 20.0),
          Expanded(
            child: ListView.builder(
              itemCount: courseOverviewSampleData.length,
              itemBuilder: (context, index) {
                final item = courseOverviewSampleData[index];
                return LearningCard(
                  overviewTitle: item['overviewTitle'],
                  overviewContent: item['overviewContent'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
