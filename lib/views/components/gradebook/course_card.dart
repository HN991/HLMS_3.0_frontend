import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFonts,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        ExamDetailsScreen,
        GetCertificateScreen,
        GradebookPageResponsive,
        ProgressBar;

class CourseCard extends StatefulWidget {
  final String courseModules;
  final String completeModules;
  final String courseTitle;
  final String timeSpent;
  final String exams;
  final String courseImage;
  final double completionPercentage;
  final List<dynamic> courseExamData;
  final String certificateButtonText;
  final String hasCertificate;

  const CourseCard({
    super.key,
    required this.courseModules,
    required this.completeModules,
    required this.courseTitle,
    required this.timeSpent,
    required this.exams,
    required this.courseImage,
    required this.completionPercentage,
    required this.courseExamData,
    required this.certificateButtonText,
    required this.hasCertificate,
  });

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
    final double certificateBtnWidth =
        GradebookPageResponsive().getCertificateBtnWidth(context);
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Container(
      width: width,
      // height: isExpanded ? 600.0 : 336.0,
      height: isMobileTab
          ? (isExpanded ? (widget.exams == '0' ? 380.0 : 608.0) : 392.0)
          : (isExpanded ? (widget.exams == '0' ? 333.0 : 560.0) : 290.0),
      padding: !isMobileTab
          ? const EdgeInsets.symmetric(horizontal: 20, vertical: 13)
          : const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (!isMobileTab) ...[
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
                              width: AppCustomResponsive.isTabletMedium(context)
                                  ? 170
                                  : 212.0,
                              height: 170.0,
                              child: Image.network(
                                widget.courseImage,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: AppCustomResponsive.isTabletMedium(context)
                                ? 5
                                : 25,
                          ),
                          // Text Container
                          Expanded(
                            child: Container(
                              padding:
                                  const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 55.5,
                                    child: Text(
                                      widget.courseTitle,
                                      style: AppText.title_20_7.copyWith(
                                        color: AppColors.spaceCadet,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.clip,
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
                                      if (widget.hasCertificate == 'Yes')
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
                                              style:
                                                  AppText.title_12_4.copyWith(
                                                color: AppColors.frenchGrey,
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  // Row(
                                  //   children: [
                                  //     Text(
                                  //       AppString.totalTimeSpent,
                                  //       style: AppText.title_14_4.copyWith(
                                  //         color: AppColors.frenchGrey,
                                  //       ),
                                  //     ),
                                  //     const SizedBox(width: 4.0),
                                  //     Text(
                                  //       widget.timeSpent,
                                  //       style: AppText.title_14_5.copyWith(
                                  //         color: AppColors.spaceCadet,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                  const SizedBox(height: 27.0),
                                  ProgressBar(
                                    progressBarWidth: progressBarWidth,
                                    progressBarHeight: 12,
                                    percentage: widget.completionPercentage,
                                    progressColor: AppColors.green,
                                    progressBackgroundColor:
                                        AppColors.antiflashWhite,
                                    horizontalPadding: 0,
                                  ),
                                  const SizedBox(height: 10.0),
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
                                              '${widget.completionPercentage}%',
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
                                              text: ' / ',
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
                SizedBox(
                  width: AppCustomResponsive.isTabletMedium(context) ? 5 : 32,
                ),
                Container(
                  width: 1,
                  height: 182,
                  color: AppColors.lavanderLight,
                ),
                SizedBox(
                  width: AppCustomResponsive.isTabletMedium(context) ? 5 : 32,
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
                          SizedBox(
                            width: certificateBtnWidth,
                            height: 48.0,
                            child: ElevatedButton(
                              onPressed: widget.hasCertificate == "Yes" &&
                                      widget.completionPercentage == 100
                                  ? () => {}
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.blue,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                shadowColor: Colors.transparent,
                                elevation: 0,
                              ).copyWith(
                                backgroundColor:
                                    WidgetStateProperty.resolveWith<Color>(
                                  (Set<WidgetState> states) {
                                    if (states.contains(WidgetState.disabled)) {
                                      return AppColors.backgroundGrey;
                                    }
                                    return AppColors.blue;
                                  },
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(AppImages.certificateIcon,
                                      width: 20.0,
                                      height: 20.0,
                                      color: widget.certificateButtonText ==
                                              AppString.downloadCertificate
                                          ? AppColors.white
                                          : AppColors.frenchGrey),
                                  const SizedBox(width: 5),
                                  Text(
                                    widget.certificateButtonText,
                                    style: AppText.title_14_5.copyWith(
                                        color: widget.certificateButtonText ==
                                                AppString.downloadCertificate
                                            ? AppColors.white
                                            : AppColors.frenchGrey),
                                  ),
                                ],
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
                              columnWidths: const {
                                0: FractionColumnWidth(0.7),
                                1: FractionColumnWidth(0.3),
                              },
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
                                // Generate exam rows dynamically from courseExamData
                                for (var exam in widget.courseExamData)
                                  TableRow(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          exam['name'] ?? AppString.noName,
                                          style: AppText.title_16_1.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Text(
                                          exam['grade'] ?? AppString.noName,
                                          style: AppText.title_16_7.copyWith(
                                            color: exam['status'] == 'finished'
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
          //for mobile view
          if (isMobileTab) ...[
            SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: Image.network(
                      widget.courseImage,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 132.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        flex: 2,
                        child: SizedBox(
                          height: 45.0,
                          child: Text(
                            widget.courseTitle,
                            style: AppText.title_16_5.copyWith(
                              color: AppColors.spaceCadet,
                            ),
                            softWrap: true,
                            maxLines: 2,
                            overflow: TextOverflow.clip,
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 1,
                        child: SizedBox(
                          height: 31.0,
                          child: ElevatedButton(
                            onPressed: () {
                              // Display exam details in a bottom sheet
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: AppColors.white,
                                builder: (BuildContext context) {
                                  return FractionallySizedBox(
                                    heightFactor: widget.exams == '0'
                                        ? AppCustomResponsive.isMobileLarge(
                                                    context) ||
                                                AppCustomResponsive
                                                    .isTabletSmall(context)
                                            ? 0.698
                                            : 0.8
                                        : AppCustomResponsive.isMobileLarge(
                                                    context) ||
                                                AppCustomResponsive
                                                    .isTabletSmall(context)
                                            ? 1.0
                                            : 1.08,
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Center(
                                        child: ExamDetailsScreen(
                                          courseTitle: widget.courseTitle,
                                          courseExamData: widget.courseExamData,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.exams == '0'
                                  ? AppColors.white
                                  : AppColors.blue,
                              elevation: 0,
                              side: widget.exams == '0'
                                  ? const BorderSide(
                                      color: AppColors.frenchGrey, width: 1)
                                  : BorderSide.none,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 13.0,
                              ),
                            ),
                            child: Text(
                              '${AppString.exams} (${widget.exams})',
                              style: AppText.title_12_5.copyWith(
                                color: widget.exams == '0'
                                    ? AppColors.spaceCadet
                                    : AppColors.antiflashWhite,
                              ),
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
                  const SizedBox(height: 7.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ProgressBar(
                        progressBarWidth: progressBarWidth,
                        progressBarHeight: 10,
                        percentage: widget.completionPercentage,
                        progressColor: AppColors.green,
                        progressBackgroundColor: AppColors.antiflashWhite,
                        horizontalPadding: 0,
                      ),
                    ],
                  ),
                  const SizedBox(height: 7.0),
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
                              '${widget.completionPercentage.toInt()}%',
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
                              text: ' / ',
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
                  const SizedBox(height: 23),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: certificateBtnWidth,
                        height: 48.0,
                        child: ElevatedButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: AppColors.white,
                              builder: (BuildContext context) {
                                return FractionallySizedBox(
                                  heightFactor:
                                      AppCustomResponsive.isMobileLarge(
                                                  context) ||
                                              AppCustomResponsive.isTabletSmall(
                                                  context)
                                          ? 0.605
                                          : 0.85,
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Center(
                                      child: GetCertificateScreen(
                                        isCertificatePending:
                                            widget.exams == '0',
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
                              SizedBox(
                                  width: AppCustomResponsive.isMobileLarge(
                                              context) ||
                                          AppCustomResponsive.isTabletSmall(
                                              context)
                                      ? 8
                                      : 2),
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
