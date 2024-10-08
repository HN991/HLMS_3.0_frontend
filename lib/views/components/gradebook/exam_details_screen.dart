import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppString, AppText;

class ExamDetailsScreen extends StatelessWidget {
  final String courseTitle;
  final List<dynamic> courseExamData;

  const ExamDetailsScreen({
    super.key,
    required this.courseTitle,
    required this.courseExamData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 490,
      height: courseExamData.isEmpty
          ? AppCustomResponsive.isMobileLarge(context) ||
                  AppCustomResponsive.isTabletSmall(context)
              ? 466
              : 566
          : AppCustomResponsive.isMobileLarge(context) ||
                  AppCustomResponsive.isTabletSmall(context)
              ? 600
              : 800,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Text(
                  courseTitle,
                  style:
                      AppText.title_18_7.copyWith(color: AppColors.spaceCadet),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close),
                color: AppColors.frenchGrey,
                iconSize: 27,
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                alignment: Alignment.topRight,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                '${AppString.exams} (${courseExamData.length})',
                style: AppText.title_16_7.copyWith(color: AppColors.spaceCadet),
              ),
            ],
          ),
          const SizedBox(height: 16),
          courseExamData.isEmpty
              ? Container(
                  width: 480.0,
                  height: 100.0,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.antiflashWhite),
                    color: AppColors.antiflashWhite,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        // '📚 No Exams for this course',
                        AppString.noExamsToThisCourse,
                        style: AppText.title_16_7
                            .copyWith(color: AppColors.spaceCadet),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  child: SizedBox(
                    width: 480.0,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.antiflashWhite,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 10.0, top: 15.0, bottom: 15.0),
                            child: Text(
                              AppString.examResults,
                              style: AppText.title_14_5
                                  .copyWith(color: AppColors.spaceCadet),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ListView.builder(
                              itemCount: courseExamData.length,
                              itemBuilder: (context, index) {
                                final exam = courseExamData[index];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      exam['name'] ?? AppString.noName,
                                      style: AppText.title_16_4.copyWith(
                                          color: AppColors.spaceCadet),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      exam['grade'] ?? AppString.noName,
                                      style: AppText.title_16_7.copyWith(
                                        color: exam['status'] == 'finished'
                                            ? AppColors.mediumGreen
                                            : AppColors.spaceCadet,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    const Divider(
                                      height: 2,
                                      color: AppColors.lavanderLight,
                                    ),
                                    const SizedBox(height: 8),
                                  ],
                                );
                              },
                            ),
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
}
