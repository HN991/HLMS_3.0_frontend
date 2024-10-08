import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppFonts,
        AppFutureBuilder,
        AppResponsive,
        AppString,
        AppText,
        PreviousSummaryHeaders,
        QuizSubApi,
        QuizSubProvider;

class PreviousAttemptsSummary extends StatefulWidget {
  final String highestGrade;
  final String gradingMethod;
  final double overallGrade;
  final double totalMarks;
  final int quizId;
  final int? reviewAttempt;
  final int quizClosesTime;
  final void Function(int previousAttemptId, double? sumGrade) onPressed;

  const PreviousAttemptsSummary({
    super.key,
    required this.highestGrade,
    required this.quizId,
    required this.onPressed,
    required this.overallGrade,
    required this.totalMarks,
    required this.gradingMethod,
    this.reviewAttempt,
    required this.quizClosesTime,
  });

  @override
  State<PreviousAttemptsSummary> createState() =>
      _PreviousAttemptsSummaryState();
}

class _PreviousAttemptsSummaryState extends State<PreviousAttemptsSummary> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: AppResponsive.isDesktop(context)
            ? const EdgeInsets.fromLTRB(10.0, 15.0, 10.0, 15.0)
            : const EdgeInsets.fromLTRB(5.0, 15.0, 5.0, 15.0),
        child: Column(
          children: [
            Text(
              AppResponsive.isDesktop(context)
                  ? AppString.summaryOfYourPreviousAttempts
                  : AppString.summaryOfPreviousAttempts,
              style: AppResponsive.isDesktop(context)
                  ? AppText.title_24_7.copyWith(color: AppColors.black)
                  : AppText.title_17_7.copyWith(color: AppColors.black),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(
              height: AppResponsive.isDesktop(context) ? 20.0 : 10.0,
            ),
            Text(
              '${widget.gradingMethod} : ${widget.highestGrade} / ${widget.overallGrade.toStringAsFixed(1)}',
              style: AppResponsive.isDesktop(context)
                  ? AppText.title_16_4.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_13_4.copyWith(color: AppColors.spaceCadet),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 15.0,
            ),
            SizedBox(
              height: AppResponsive.isDesktop(context) ? 235.0 : 190.0,
              child: Column(
                children: [
                  // Table headers
                  PreviousSummaryHeaders(
                      overallGrade: widget.overallGrade,
                      totalMarks: widget.totalMarks),

                  // Table rows
                  Builder(builder: (context) {
                    final quizSummaryProvider =
                        Provider.of<QuizSubProvider>(context);

                    return AppFutureBuilder(
                      fetchData: () async {
                        await quizSummaryProvider.fetchQuizData(
                          quizId: widget.quizId,
                          api: QuizSubApi.modQuizGetUserAttempts,
                          attemptStatus: 'all',
                        );
                      },
                      successBuilder: () {
                        if (quizSummaryProvider.userAttempts.isNotEmpty) {
                          final quiz = quizSummaryProvider.userAttempts;

                          return Expanded(
                            child: SingleChildScrollView(
                              physics: const ClampingScrollPhysics(),
                              child: Table(
                                columnWidths: AppResponsive.isDesktop(context)
                                    ? const {
                                        0: FlexColumnWidth(0.9),
                                        1: FlexColumnWidth(3.1),
                                        2: FlexColumnWidth(1),
                                        3: FlexColumnWidth(1),
                                        4: FlexColumnWidth(1.4),
                                        // 5: FlexColumnWidth(3),
                                      }
                                    : const {
                                        0: FlexColumnWidth(1.4),
                                        1: FlexColumnWidth(2),
                                        2: FlexColumnWidth(1.5),
                                        3: FlexColumnWidth(2.1),
                                      },
                                children: [
                                  ...quiz.map((attempt) {
                                    final calculatedGrade =
                                        attempt.sumgrades != null &&
                                                attempt.sumgrades != 0
                                            ? attempt.sumgrades! /
                                                widget.totalMarks *
                                                widget.overallGrade
                                            : 0;

                                    final previousAttemptId = attempt.id;

                                    final sumGrade = attempt.sumgrades;

                                    final String sumGradeText =
                                        (sumGrade != null)
                                            ? sumGrade.toString()
                                            : AppString.pending;

                                    final attemptFinishTime =
                                        DateTime.fromMillisecondsSinceEpoch(
                                            attempt.timefinish! * 1000);

                                    final currentTime = DateTime.now();

                                    // Calculate the difference in milliseconds
                                    final differenceInMilliseconds = currentTime
                                        .difference(attemptFinishTime)
                                        .inMilliseconds;
                                    final differenceInSeconds =
                                        differenceInMilliseconds / 1000;
                                    final reviewBeforeTwoMin =
                                        differenceInSeconds > 120;
                                    final reviewAfterTwoMin =
                                        differenceInSeconds < 120;

                                    final reviewAvailableTime = widget
                                                .quizClosesTime !=
                                            0
                                        ? AppDateTimeFormats
                                            .formatTimestampToReadableDateTime(
                                                widget.quizClosesTime,
                                                AppDateTimeFormats
                                                    .dateTimeDDMMYY)
                                        : '';

                                    return TableRow(
                                      decoration: const BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                            color: AppColors.backgroundGrey,
                                            width: 1.0,
                                          ),
                                        ),
                                      ),
                                      children: [
                                        Padding(
                                          padding:
                                              AppResponsive.isDesktop(context)
                                                  ? const EdgeInsets.all(10.0)
                                                  : const EdgeInsets.all(6.0),
                                          child: Center(
                                            child: Text(
                                              '${attempt.attempt}',
                                              style: AppResponsive.isDesktop(
                                                      context)
                                                  ? AppText.title_16_1.copyWith(
                                                      color:
                                                          AppColors.spaceCadet)
                                                  : AppText.title_12_3.copyWith(
                                                      color:
                                                          AppColors.spaceCadet),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              AppResponsive.isDesktop(context)
                                                  ? const EdgeInsets.all(10.0)
                                                  : const EdgeInsets.all(6.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                attempt.state == 'finished'
                                                    ? AppString.finished
                                                    : attempt.state ==
                                                            'inprogress'
                                                        ? AppString.inProgress
                                                        : attempt.state ?? '-',
                                                style: AppResponsive.isDesktop(
                                                        context)
                                                    ? AppText.title_16_1
                                                        .copyWith(
                                                            color: AppColors
                                                                .spaceCadet)
                                                    : AppText.title_12_3
                                                        .copyWith(
                                                            color: AppColors
                                                                .spaceCadet),
                                              ),
                                              if (AppResponsive.isDesktop(
                                                  context))
                                                if (attempt.state !=
                                                    'inprogress')
                                                  Text(
                                                    '${AppString.submitted} ${AppDateTimeFormats.formatTimestampToReadableDateTime(attempt.timefinish!, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)}',
                                                    style: AppText.title_14_1
                                                        .copyWith(
                                                            color: AppColors
                                                                .spaceCadet),
                                                  ),
                                            ],
                                          ),
                                        ),
                                        if (AppResponsive.isDesktop(context))
                                          Padding(
                                            padding:
                                                AppResponsive.isDesktop(context)
                                                    ? const EdgeInsets.all(10.0)
                                                    : const EdgeInsets.all(6.0),
                                            child: Center(
                                              child: attempt.state ==
                                                      'inprogress'
                                                  ? Text(
                                                      '-',
                                                      style: AppText.title_16_1
                                                          .copyWith(
                                                              color: AppColors
                                                                  .spaceCadet),
                                                    )
                                                  : RichText(
                                                      text: TextSpan(
                                                        children: [
                                                          TextSpan(
                                                            text: sumGradeText,
                                                            style: AppText
                                                                .title_16_1
                                                                .copyWith(
                                                              color: sumGradeText ==
                                                                      AppString
                                                                          .pending
                                                                  ? AppColors
                                                                      .ceruleanBlue
                                                                  : AppColors
                                                                      .spaceCadet,
                                                              fontFamily: AppFonts
                                                                  .satoshiFontFamily,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                            ),
                                          ),

                                        Padding(
                                          padding:
                                              AppResponsive.isDesktop(context)
                                                  ? const EdgeInsets.all(10.0)
                                                  : const EdgeInsets.all(6.0),
                                          child: Center(
                                            child: Text(
                                              attempt.state == 'inprogress'
                                                  ? '-'
                                                  : calculatedGrade
                                                      .toStringAsFixed(1),
                                              style: AppResponsive.isDesktop(
                                                      context)
                                                  ? AppText.title_16_1.copyWith(
                                                      color:
                                                          AppColors.spaceCadet)
                                                  : AppText.title_12_3.copyWith(
                                                      color:
                                                          AppColors.spaceCadet),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              AppResponsive.isDesktop(context)
                                                  ? const EdgeInsets.all(10.0)
                                                  : const EdgeInsets.all(6.0),
                                          child: Center(
                                            child: attempt.state != 'inprogress'
                                                ? _buildReviewWidget(
                                                    widget.reviewAttempt!,
                                                    previousAttemptId!,
                                                    sumGrade ?? 0.0,
                                                    reviewBeforeTwoMin,
                                                    reviewAfterTwoMin,
                                                    reviewAvailableTime,
                                                  )
                                                : Text(
                                                    '-',
                                                    style:
                                                        AppResponsive.isDesktop(
                                                                context)
                                                            ? AppText.title_16_1
                                                                .copyWith(
                                                                color: AppColors
                                                                    .spaceCadet,
                                                              )
                                                            : AppText.title_12_3
                                                                .copyWith(
                                                                color: AppColors
                                                                    .spaceCadet,
                                                              ),
                                                  ),
                                          ),
                                        )
                                        // Padding(
                                        //   padding: const EdgeInsets.all(10.0),
                                        //   child: Text(
                                        //     attempt['state'] == 'inprogress'
                                        //         ? '-'
                                        //         : '${attempt['feedback']}',
                                        //     style: AppText.title_16_1
                                        //         .copyWith(color: AppColors.spaceCadet),
                                        //   ),
                                        // ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return Center(
                            child: Text(
                              AppString.noDataAvailable,
                              style: AppResponsive.isDesktop(context)
                                  ? AppText.title_14_7
                                      .copyWith(color: AppColors.spaceCadet)
                                  : AppText.title_12_7.copyWith(
                                      color: AppColors.spaceCadet,
                                    ),
                            ),
                          );
                        }
                      },
                      errorBuilder: (error) => Text('Error: $error'),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewWidget(
    int? reviewAttempt,
    int? previousAttemptId,
    double? sumGrade,
    bool? reviewBeforeTwoMin,
    bool? reviewAfterTwoMin,
    String? reviewAvailableTime,
  ) {
    // Review options
    final noOptionEnabled = reviewAttempt == 65536;

    final noReviewCode = reviewAttempt == 0;

    final immediateAfterAttemptAfterTwo =
        (reviewAttempt == 69632) && reviewBeforeTwoMin == true;

    final immediateAfterAttemptBeforeTwo =
        (reviewAttempt == 69632) && reviewBeforeTwoMin == false;

    final afterQuizClosed = reviewAttempt == 65552;

    final laterWithOthersAfterTwo =
        (reviewAttempt == 65792 || reviewAttempt == 65808) &&
            reviewAfterTwoMin == false;

    final laterWithOthersBeforeTwo =
        (reviewAttempt == 65792 || reviewAttempt == 65808) &&
            reviewAfterTwoMin == true;

    final immediateWithLater = reviewAttempt == 69888;

    final allOptionsEnabled = reviewAttempt == 69904;

    final immediateWithAfterClosedAfterTwo =
        (reviewAttempt == 69632 || reviewAttempt == 69648) &&
            reviewBeforeTwoMin == true;

    final immediateWithAfterClosedBeforeTwo =
        (reviewAttempt == 69632 || reviewAttempt == 69648) &&
            reviewBeforeTwoMin == false;

    if (noOptionEnabled ||
        immediateAfterAttemptAfterTwo ||
        laterWithOthersBeforeTwo) {
      return Center(
        child: Text(
          AppString.notPermitted,
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_1.copyWith(color: AppColors.unselectedGrey)
              : AppText.title_12_3.copyWith(color: AppColors.unselectedGrey),
        ),
      );
    } else if (afterQuizClosed || immediateWithAfterClosedAfterTwo) {
      return RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppResponsive.isDesktop(context)
              ? AppText.title_14_1.copyWith(
                  color: AppColors.unselectedGrey,
                  fontFamily: AppFonts.satoshiFontFamily,
                )
              : AppText.title_11_3.copyWith(
                  color: AppColors.unselectedGrey,
                  fontFamily: AppFonts.satoshiFontFamily,
                ),
          children: [
            const TextSpan(
              text: '${AppString.available}\n',
            ),
            TextSpan(
              text: reviewAvailableTime,
            ),
          ],
        ),
      );
    } else if (noReviewCode ||
        immediateAfterAttemptBeforeTwo ||
        laterWithOthersAfterTwo ||
        immediateWithLater ||
        allOptionsEnabled ||
        immediateWithAfterClosedBeforeTwo) {
      return TextButton(
        style: TextButton.styleFrom(
            minimumSize: const Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsetsDirectional.symmetric(vertical: 0.0)),
        onPressed: () => widget.onPressed(
          previousAttemptId!,
          sumGrade ?? 0.0,
        ),
        child: Text(
          AppString.review,
          style: AppResponsive.isDesktop(context)
              ? AppText.title_16_1.copyWith(color: AppColors.blue)
              : AppText.title_12_3.copyWith(color: AppColors.blue),
        ),
      );
    } else {
      return Container();
    }
  }
}
