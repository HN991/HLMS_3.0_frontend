import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, AppText;

class CourseCardExamDetailsScreen extends StatelessWidget {
  final String courseTitle;
  final String exams;
  final List<dynamic> courseExamSampleData;

  const CourseCardExamDetailsScreen({
    Key? key,
    required this.courseTitle,
    required this.exams,
    required this.courseExamSampleData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 490,
      height: exams == '0' ? 266 : 600,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                color: AppColors.spaceCadet,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                '${AppString.exams} ($exams)',
                style: AppText.title_16_7.copyWith(color: AppColors.spaceCadet),
              ),
            ],
          ),
          const SizedBox(height: 16),
          exams == '0'
              ? Container(
                  width: 480.0,
                  height: 100.0,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.lavanderLight),
                    color: AppColors.lavanderLight,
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
              : Container(
                  width: 480.0,
                  height: 450.0,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // 'Exam results',
                        AppString.examResults,
                        style: AppText.title_14_8
                            .copyWith(color: AppColors.spaceCadet),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: ListView.builder(
                          itemCount: courseExamSampleData.length,
                          itemBuilder: (context, index) {
                            final exam = courseExamSampleData[index];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  exam['examName'],
                                  style: AppText.title_16_4
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  exam['marks'],
                                  style: AppText.title_16_7.copyWith(
                                    color: exam['marks'] == 'Completed'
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
                    ],
                  ),
                ),
        ],
      ),
    );
  }
}
