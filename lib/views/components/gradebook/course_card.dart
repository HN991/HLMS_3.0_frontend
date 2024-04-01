import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFonts,
        AppImages,
        AppString,
        AppText,
        GradebookPageResponsive,
        ProgressBar,
        firstCourseSampleData;

class CourseCard extends StatelessWidget {
  final String courseModules;
  final String completeModules;
  final String courseTitle;
  final String timeSpent;
  final String exams;
  final String courseImage;
  final String? courseExamText;

  const CourseCard({
    Key? key,
    required this.courseModules,
    required this.completeModules,
    required this.courseTitle,
    required this.timeSpent,
    required this.exams,
    required this.courseImage,
    this.courseExamText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width =
        GradebookPageResponsive().getGradebookCourseCardWidth(context);
    final double widthDetails =
        GradebookPageResponsive().getGradebookCourseCardDetailsWidth(context);
    final double widthCertificate =
        GradebookPageResponsive().GradebookCourseCardCertificateWidth(context);
    final double widthExam =
        GradebookPageResponsive().getGradebookCourseCardExamWidth(context);
    final double progressBarWidth = GradebookPageResponsive()
        .getGradebookCourseCardProgressBarWidth(context);
    final double heightDetails =
        GradebookPageResponsive().getGradebookCourseCardDetailsHeight(context);

    double completionPercentage =
        (double.parse(completeModules) / double.parse(courseModules)) * 100;

    return Container(
      // width: 1260,
      width: width,
      // height: 364.0,
      height: exams == '0' ? 380 : (exams == '12' ? 635 : 336),

      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              // First Column
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    // width: 734,
                    width: widthDetails,
                    // height: 210.0,
                    height: heightDetails,
                    color: AppColors.white,
                    child: Row(
                      children: [
                        // Image Container
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: SizedBox(
                            width: 212.0,
                            height: 186.0,
                            child: Image.asset(
                              courseImage,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 32,
                        ),
                        // Text Container
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  courseTitle,
                                  style: AppText.title_20_7.copyWith(
                                    color: AppColors.spaceCadet,
                                  ),
                                ),
                                const SizedBox(height: 8.0),
                                // Options Row
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    // First Option
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImages.lessons,
                                          width: 20.0,
                                          height: 20.0,
                                        ),
                                        const SizedBox(width: 4.0),
                                        Text(
                                          '$courseModules ${AppString.modules}',
                                          style: AppText.title_12_4.copyWith(
                                            color: AppColors.frenchGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 20),
                                    // Second Option
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImages.certificateIcon,
                                          width: 20.0,
                                          height: 20.0,
                                        ),
                                        const SizedBox(width: 4.0),
                                        Text(
                                          AppString.certificate,
                                          style: AppText.title_12_4.copyWith(
                                            color: AppColors.frenchGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Text(
                                      AppString.totalTimeSpent,
                                      style: AppText.title_14_4.copyWith(
                                        color: AppColors.frenchGrey,
                                      ),
                                    ),
                                    const SizedBox(width: 4.0),
                                    Text(
                                      timeSpent,
                                      style: AppText.title_14_5.copyWith(
                                        color: AppColors.spaceCadet,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16.0),
                                ProgressBar(
                                  // progressBarWidth: 474,
                                  progressBarWidth: progressBarWidth,
                                  progressBarHeight: 12,
                                  percentage: completionPercentage,
                                  progressColor: AppColors.green,
                                  progressBackgroundColor:
                                      AppColors.antiflashWhite,
                                ),
                                const SizedBox(height: 16.0),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            AppString.completed,
                                            style: AppText.title_14_4.copyWith(
                                              color: AppColors.frenchGrey,
                                            ),
                                          ),
                                          const SizedBox(width: 4.0),
                                          Text(
                                            '${completionPercentage.toInt()}%',
                                            style: AppText.title_14_5.copyWith(
                                              color: AppColors.bodyText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: completeModules.toString(),
                                            style: AppText.title_14_5.copyWith(
                                              color: AppColors.bodyText,
                                              fontFamily:
                                                  AppFonts.satoshiFontFamily,
                                            ),
                                          ),
                                          TextSpan(
                                            text: '/',
                                            style: AppText.title_14_4.copyWith(
                                              color: AppColors.frenchGrey,
                                            ),
                                          ),
                                          TextSpan(
                                            text: courseModules.toString(),
                                            style: AppText.title_14_4.copyWith(
                                              color: AppColors.frenchGrey,
                                              fontFamily:
                                                  AppFonts.satoshiFontFamily,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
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
              const SizedBox(
                width: 32,
              ),
              Container(
                width: 1,
                height: 182,
                color: AppColors.lavanderLight,
              ),
              const SizedBox(
                width: 32,
              ),
              // Second Column
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    // width: 320,
                    width: widthCertificate,
                    height: 186.0,
                    padding: const EdgeInsets.all(8),
                    color: AppColors.white,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppString.courseCertificate,
                          style: AppText.title_16_5.copyWith(
                            color: AppColors.spaceCadet,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: SizedBox(
                            width: 320.0,
                            height: 48.0,
                            child: ElevatedButton(
                              onPressed: () {
                                // Handle button press
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.backgroundGrey,
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppImages.certificateIcon,
                                    width: 20.0,
                                    height: 20.0,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    AppString.getCertificate,
                                    style: AppText.title_14_5.copyWith(
                                      color: AppColors.frenchGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          AppString.share,
                          style: AppText.title_14_4.copyWith(
                            color: AppColors.spaceCadet,
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Image.asset(
                          AppImages.linkedIn,
                          width: 48.0,
                          height: 48.0,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (exams == '0')
            Container(
              // width: 1212,
              width: widthExam,
              height: 100.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.lavanderLight),
              ),
              child: ExpansionTile(
                initiallyExpanded: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: AppColors.white,
                title: Text(
                  '${AppString.exams} ($exams)',
                  style: AppText.title_18_5.copyWith(
                    color: AppColors.spaceCadet,
                  ),
                ),
                children: [
                  Center(
                    child: Table(
                      children: [
                        TableRow(
                          decoration: const BoxDecoration(
                            color: AppColors.antiflashWhite,
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(13.0),
                              child: Center(
                                child: Text(
                                  courseExamText!,
                                  style: AppText.title_16_7
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          else if (exams == '12')
            Container(
              // width: 1212.0,
              width: widthExam,
              height: 355.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.lavanderLight),
              ),
              child: SingleChildScrollView(
                child: ExpansionTile(
                  initiallyExpanded: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: AppColors.white,
                  title: Text(
                    '${AppString.exams} ($exams)',
                    style: AppText.title_18_5
                        .copyWith(color: AppColors.spaceCadet),
                  ),
                  children: [
                    Center(
                      child: Table(
                        children: [
                          TableRow(
                            decoration: const BoxDecoration(
                              color: AppColors.antiflashWhite,
                            ),
                            children: [
                              TableCell(
                                child: SizedBox(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      AppString.examName,
                                      style: AppText.title_16_7.copyWith(
                                          color: AppColors.spaceCadet),
                                    ),
                                  ),
                                ),
                              ),
                              TableCell(
                                child: SizedBox(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      AppString.marks,
                                      style: AppText.title_16_7.copyWith(
                                          color: AppColors.spaceCadet),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          // Use ListView.builder to generate the rows dynamically
                          ...firstCourseSampleData.map((exam) => TableRow(
                                children: [
                                  TableCell(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(
                                        exam['examName'],
                                        style: AppText.title_16_1.copyWith(
                                            color: AppColors.spaceCadet),
                                      ),
                                    ),
                                  ),
                                  TableCell(
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          48, 10, 0, 10),
                                      child: Text(
                                        exam['marks'],
                                        style: AppText.title_16_7.copyWith(
                                            color: exam['marks'] == 'Completed'
                                                ? AppColors.mediumGreen
                                                : AppColors.spaceCadet),
                                      ),
                                    ),
                                  ),
                                ],
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Container(
              // width: 1212,
              width: widthExam,
              height: 56.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.lavanderLight),
              ),
              child: ExpansionTile(
                initiallyExpanded: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: AppColors.white,
                title: Text(
                  '${AppString.exams} ($exams)',
                  style: AppText.title_18_5.copyWith(
                    color: AppColors.spaceCadet,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
