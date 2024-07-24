import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppDateTimeFormats,
        AppFutureBuilder,
        AppResponsive,
        AppString,
        AppText,
        PreviousSummaryHeaders,
        QuizSubApi,
        QuizSubProvider;

class PreviousAttemptsSummary extends StatelessWidget {
  final String highestGrade;
  final String gradingMethod;
  final double overallGrade;
  final double totalMarks;
  final int quizId;
  final void Function(int previousAttemptId, double? sumGrade) onPressed;

  const PreviousAttemptsSummary({
    super.key,
    required this.highestGrade,
    required this.quizId,
    required this.onPressed,
    required this.overallGrade,
    required this.totalMarks,
    required this.gradingMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10.0, 15.0, 10.0, 15.0),
        child: Column(
          children: [
            Text(
              AppString.summaryOfYourPreviousAttempts,
              style: AppResponsive.isDesktop(context)
                  ? AppText.title_24_7.copyWith(color: AppColors.black)
                  : AppText.title_18_7.copyWith(color: AppColors.black),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 20.0,
            ),
            Text(
              '$gradingMethod : $highestGrade / ${overallGrade.toStringAsFixed(1)}',
              style: AppResponsive.isDesktop(context)
                  ? AppText.title_16_4.copyWith(color: AppColors.spaceCadet)
                  : AppText.title_14_4.copyWith(color: AppColors.spaceCadet),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(
              height: 15.0,
            ),
            SizedBox(
              height: 235.0,
              child: Column(
                children: [
                  // Table headers
                  PreviousSummaryHeaders(
                      overallGrade: overallGrade, totalMarks: totalMarks),

                  // Table rows
                  Builder(builder: (context) {
                    final quizSummaryProvider =
                        Provider.of<QuizSubProvider>(context);

                    return AppFutureBuilder(
                      fetchData: () async {
                        await quizSummaryProvider.fetchQuizData(
                          quizId: quizId,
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
                                columnWidths: const {
                                  0: FlexColumnWidth(0.9),
                                  1: FlexColumnWidth(3.1),
                                  2: FlexColumnWidth(1),
                                  3: FlexColumnWidth(1),
                                  4: FlexColumnWidth(1.4),
                                  // 5: FlexColumnWidth(3),
                                },
                                children: [
                                  ...quiz.map((attempt) {
                                    final calculatedGrade =
                                        attempt.sumgrades != null &&
                                                attempt.sumgrades != 0
                                            ? attempt.sumgrades! /
                                                totalMarks *
                                                overallGrade
                                            : 0;

                                    final previousAttemptId = attempt.id;

                                    final sumGrade = attempt.sumgrades;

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
                                          padding: const EdgeInsets.all(10.0),
                                          child: Center(
                                            child: Text(
                                              '${attempt.attempt}',
                                              style: AppText.title_16_1
                                                  .copyWith(
                                                      color:
                                                          AppColors.spaceCadet),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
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
                                                style: AppText.title_16_1
                                                    .copyWith(
                                                        color: AppColors
                                                            .spaceCadet),
                                              ),
                                              if (attempt.state != 'inprogress')
                                                Text(
                                                  '${AppString.submitted} ${AppDateTimeFormats.formatTimestampToReadableDateTime(attempt.timefinish!, AppDateTimeFormats.dateTimeEEEEDMMMMYYYY)}',
                                                  style: AppText.title_16_1
                                                      .copyWith(
                                                          color: AppColors
                                                              .spaceCadet),
                                                ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Center(
                                            child: Text(
                                              attempt.state == 'inprogress'
                                                  ? '-'
                                                  : '$sumGrade',
                                              style: AppText.title_16_1
                                                  .copyWith(
                                                      color:
                                                          AppColors.spaceCadet),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Center(
                                            child: Text(
                                              attempt.state == 'inprogress'
                                                  ? '-'
                                                  : calculatedGrade
                                                      .toStringAsFixed(1),
                                              style: AppText.title_16_1
                                                  .copyWith(
                                                      color:
                                                          AppColors.spaceCadet),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Center(
                                              child: attempt.state !=
                                                      'inprogress'
                                                  ? TextButton(
                                                      onPressed: () => onPressed(
                                                          previousAttemptId!,
                                                          sumGrade),
                                                      child: const Text(
                                                        AppString.review,
                                                        style: TextStyle(
                                                          color: Colors.blue,
                                                          fontSize: 16.0,
                                                        ),
                                                      ),
                                                    )
                                                  : Text(
                                                      '-',
                                                      style: AppText.title_16_1
                                                          .copyWith(
                                                              color: AppColors
                                                                  .spaceCadet),
                                                    )),
                                        ),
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
                                  }).toList(),
                                ],
                              ),
                            ),
                          );
                        } else {
                          return const Center(
                            child: Text(AppString.noDataAvailable),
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
}
