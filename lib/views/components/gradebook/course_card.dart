import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFonts,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        GradebookPageResponsive,
        ProgressBar;

class CourseCard extends StatefulWidget {
  final String courseModules;
  final String completeModules;
  final String courseTitle;
  final String timeSpent;
  final String exams;
  final String courseImage;
  final List<dynamic> courseExamSampleData;
  final String certificateButtonText;

  const CourseCard({
    Key? key,
    required this.courseModules,
    required this.completeModules,
    required this.courseTitle,
    required this.timeSpent,
    required this.exams,
    required this.courseImage,
    required this.courseExamSampleData,
    required this.certificateButtonText,
  }) : super(key: key);

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  bool isExpanded = false;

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

    double completionPercentage = (double.parse(widget.completeModules) /
            double.parse(widget.courseModules)) *
        100;

    bool isMobile = AppResponsive.isMobile(context);

    return Container(
      width: width,
      // height: isExpanded ? 600.0 : 336.0,
      height: isMobile
          ? (isExpanded ? (widget.exams == '0' ? 380.0 : 608.0) : 485.0)
          : (isExpanded ? (widget.exams == '0' ? 380.0 : 608.0) : 336.0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (!AppResponsive.isMobile(context)) ...[
            Row(
              children: [
                // First Column
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: widthDetails,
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
                                widget.courseImage,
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
                                    widget.courseTitle,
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
                                            '${widget.courseModules} ${AppString.modules}',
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
                                        widget.timeSpent,
                                        style: AppText.title_14_5.copyWith(
                                          color: AppColors.spaceCadet,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16.0),
                                  ProgressBar(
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
                                              style:
                                                  AppText.title_14_4.copyWith(
                                                color: AppColors.frenchGrey,
                                              ),
                                            ),
                                            const SizedBox(width: 4.0),
                                            Text(
                                              '${completionPercentage.toInt()}%',
                                              style:
                                                  AppText.title_14_5.copyWith(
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
                                              text: widget.completeModules
                                                  .toString(),
                                              style:
                                                  AppText.title_14_5.copyWith(
                                                color: AppColors.bodyText,
                                                fontFamily:
                                                    AppFonts.satoshiFontFamily,
                                              ),
                                            ),
                                            TextSpan(
                                              text: '/',
                                              style:
                                                  AppText.title_14_4.copyWith(
                                                color: AppColors.frenchGrey,
                                              ),
                                            ),
                                            TextSpan(
                                              text: widget.courseModules
                                                  .toString(),
                                              style:
                                                  AppText.title_14_4.copyWith(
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
                                  backgroundColor:
                                      widget.certificateButtonText ==
                                              AppString.downloadCertificate
                                          ? AppColors.blue
                                          : AppColors.backgroundGrey,
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      AppImages.certificateIcon,
                                      width: 20.0,
                                      height: 20.0,
                                      color: widget.certificateButtonText ==
                                              AppString.downloadCertificate
                                          ? AppColors.white
                                          : AppColors.frenchGrey,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      widget.certificateButtonText,
                                      style: AppText.title_14_5.copyWith(
                                        color: widget.certificateButtonText ==
                                                AppString.downloadCertificate
                                            ? AppColors.white
                                            : AppColors.frenchGrey,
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
                            widget.certificateButtonText ==
                                    AppString.downloadCertificate
                                ? AppImages.linkedInBlue
                                : AppImages.linkedInGrey,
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
            Container(
              width: widthExam,
              // height: isExpanded ? 328.0 : 56.0,
              height: isExpanded ? (widget.exams == '0' ? 100.0 : 328.0) : 56.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.lavanderLight),
              ),
              child: SingleChildScrollView(
                child: ExpansionTile(
                  onExpansionChanged: (expanded) {
                    setState(() {
                      isExpanded = expanded;
                    });
                  },
                  initiallyExpanded: isExpanded,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: AppColors.white,
                  title: Text(
                    '${AppString.exams} (${widget.exams})',
                    style: AppText.title_18_5.copyWith(
                      color: AppColors.spaceCadet,
                    ),
                  ),
                  children: [
                    widget.exams == '0'
                        ? Center(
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
                                          AppString.noExamsToThisCourse,
                                          style: AppText.title_16_7.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : Center(
                            child: Table(
                              children: [
                                TableRow(
                                  decoration: const BoxDecoration(
                                      color: AppColors.antiflashWhite),
                                  children: [
                                    TableCell(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          AppString.examName,
                                          style: AppText.title_16_7.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                      ),
                                    ),
                                    TableCell(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          AppString.marks,
                                          style: AppText.title_16_7.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                // Generate exam rows dynamically from courseExamSampleData
                                for (var exam in widget.courseExamSampleData)
                                  TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          exam['examName'],
                                          style: AppText.title_16_1.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            48, 10, 0, 10),
                                        child: Text(
                                          exam['marks'],
                                          style: AppText.title_16_7.copyWith(
                                            color: exam['marks'] == 'Completed'
                                                ? AppColors.mediumGreen
                                                : AppColors.spaceCadet,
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
              ),
            ),
          ],
          if (AppResponsive.isMobile(context)) ...[
            SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.asset(
                      widget.courseImage,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 186.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        // Allows text to wrap onto multiple lines if needed
                        flex: 2,
                        child: Text(
                          widget.courseTitle,
                          style: AppText.title_16_5.copyWith(
                            color: AppColors.spaceCadet,
                          ),
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                      Flexible(
                        // Ensures button does not stretch excessively
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () {
                            // Display exam details in a bottom sheet
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return FractionallySizedBox(
                                  heightFactor: widget.exams == '0' ? 0.5 : 1.8,
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Center(
                                      child: ExamDetailsScreen(
                                        courseTitle: widget.courseTitle,
                                        exams: widget.exams,
                                        courseExamSampleData:
                                            widget.courseExamSampleData,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blue,
                            elevation: 0,
                          ),
                          child: Text(
                            '${AppString.exams} (${widget.exams})',
                            style: AppText.title_12_5.copyWith(
                              color: AppColors.antiflashWhite,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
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
                            '${widget.courseModules} ${AppString.modules}',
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
                        widget.timeSpent,
                        style: AppText.title_14_5.copyWith(
                          color: AppColors.spaceCadet,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16.0),
                  ProgressBar(
                    progressBarWidth: progressBarWidth,
                    progressBarHeight: 12,
                    percentage: completionPercentage,
                    progressColor: AppColors.green,
                    progressBackgroundColor: AppColors.antiflashWhite,
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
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
                              text: widget.completeModules.toString(),
                              style: AppText.title_14_5.copyWith(
                                color: AppColors.bodyText,
                                fontFamily: AppFonts.satoshiFontFamily,
                              ),
                            ),
                            TextSpan(
                              text: '/',
                              style: AppText.title_14_4.copyWith(
                                color: AppColors.frenchGrey,
                              ),
                            ),
                            TextSpan(
                              text: widget.courseModules.toString(),
                              style: AppText.title_14_4.copyWith(
                                color: AppColors.frenchGrey,
                                fontFamily: AppFonts.satoshiFontFamily,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 380.0,
                        height: 48.0,
                        child: ElevatedButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return FractionallySizedBox(
                                  heightFactor: 0.4,
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Center(
                                      child: GetCertificateScreen(
                                        exams: widget.exams,
                                        isCertificatePending:
                                            widget.exams == '0',
                                        courseTitle: widget.courseTitle,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: widget.certificateButtonText ==
                                    AppString.downloadCertificate
                                ? AppColors.blue
                                : AppColors.backgroundGrey,
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppImages.certificateIcon,
                                width: 20.0,
                                height: 20.0,
                                color: widget.certificateButtonText ==
                                        AppString.downloadCertificate
                                    ? AppColors.white
                                    : AppColors.frenchGrey,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                widget.certificateButtonText,
                                style: AppText.title_14_5.copyWith(
                                  color: widget.certificateButtonText ==
                                          AppString.downloadCertificate
                                      ? AppColors.white
                                      : AppColors.frenchGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Image.asset(
                        widget.certificateButtonText ==
                                AppString.downloadCertificate
                            ? AppImages.linkedInBlue
                            : AppImages.linkedInGrey,
                        width: 48.0,
                        height: 48.0,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ExamDetailsScreen extends StatelessWidget {
  final String courseTitle;
  final String exams;
  final List<dynamic> courseExamSampleData;

  const ExamDetailsScreen({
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

class GetCertificateScreen extends StatelessWidget {
  final String exams;
  final bool isCertificatePending;
  final String courseTitle;
  const GetCertificateScreen(
      {Key? key,
      required this.exams,
      required this.isCertificatePending,
      required this.courseTitle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 390,
      width: 480,
      height: 218,
      decoration: BoxDecoration(
        color: AppColors.antiflashWhite,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                // 'Get Certificate',
                // AppString.getCertificate,
                isCertificatePending
                    ? AppString.certificatePending
                    : AppString.getCertificate,
                style: AppText.title_18_7.copyWith(color: AppColors.spaceCadet),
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
          const SizedBox(height: 10),
          Text(
              // 'Unlock your certificate upon completion of all lessons. Keep learning to earn your certificate!',
              AppString.unlockYourCertificate,
              style: AppText.title_16_4.copyWith(color: AppColors.bodyText)),
          const SizedBox(height: 24),
          Container(
            width: 342.0,
            height: 48.0,
            color: AppColors.antiflashWhite,
            child: ElevatedButton(
              onPressed: () {
                // Handle button press
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.antiflashWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                  side: const BorderSide(color: AppColors.lavanderLight),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    // 'Got it',
                    AppString.gotIt,
                    style: AppText.title_14_5
                        .copyWith(color: AppColors.spaceCadet),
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
