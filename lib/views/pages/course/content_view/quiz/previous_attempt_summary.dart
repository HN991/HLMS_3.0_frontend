import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText, quizAttemptsSampleData;

class PreviousAttemptsSummary extends StatelessWidget {
  final String highestGrade;

  const PreviousAttemptsSummary({
    super.key,
    required this.highestGrade,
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
              '${AppString.highestGrade} : $highestGrade / 100',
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
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(0.9),
                      1: FlexColumnWidth(3.1),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1),
                      4: FlexColumnWidth(1.4),
                      5: FlexColumnWidth(3),
                    },
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(
                            color: AppColors.antiflashWhite),
                        children: [
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Center(
                                child: Text(
                                  AppString.attempt,
                                  style: AppText.title_16_7
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                AppString.state,
                                style: AppText.title_16_7
                                    .copyWith(color: AppColors.spaceCadet),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Center(
                                child: Text(
                                  '${AppString.marks} / 3',
                                  style: AppText.title_16_7
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Center(
                                child: Text(
                                  '${AppString.grade} / 100',
                                  style: AppText.title_16_7
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Center(
                                child: Text(
                                  AppString.review,
                                  style: AppText.title_16_7
                                      .copyWith(color: AppColors.spaceCadet),
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                AppString.feedback,
                                style: AppText.title_16_7
                                    .copyWith(color: AppColors.spaceCadet),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Table rows
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Table(
                        columnWidths: const {
                          0: FlexColumnWidth(0.9),
                          1: FlexColumnWidth(3.1),
                          2: FlexColumnWidth(1),
                          3: FlexColumnWidth(1),
                          4: FlexColumnWidth(1.4),
                          5: FlexColumnWidth(3),
                        },
                        children: [
                          ...quizAttemptsSampleData.map((attempt) {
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
                                      '${attempt['attempt']}',
                                      style: AppText.title_16_1.copyWith(
                                          color: AppColors.spaceCadet),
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
                                        '${attempt['state']}',
                                        style: AppText.title_16_1.copyWith(
                                            color: AppColors.spaceCadet),
                                      ),
                                      if (attempt['state'] != 'inprogress')
                                        Text(
                                          '${AppString.submitted} ${attempt['timefinish']}',
                                          style: AppText.title_16_1.copyWith(
                                              color: AppColors.spaceCadet),
                                        ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Center(
                                    child: Text(
                                      attempt['state'] == 'inprogress'
                                          ? '-'
                                          : '${attempt['marks']}',
                                      style: AppText.title_16_1.copyWith(
                                          color: AppColors.spaceCadet),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Center(
                                    child: Text(
                                      attempt['state'] == 'inprogress'
                                          ? '-'
                                          : '${attempt['grade']}',
                                      style: AppText.title_16_1.copyWith(
                                          color: AppColors.spaceCadet),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Center(
                                      child: attempt['state'] != 'inprogress'
                                          ? TextButton(
                                              onPressed: () {},
                                              child: const Text(
                                                'Review',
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
                                                      color:
                                                          AppColors.spaceCadet),
                                            )),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Text(
                                    attempt['state'] == 'inprogress'
                                        ? '-'
                                        : '${attempt['feedback']}',
                                    style: AppText.title_16_1
                                        .copyWith(color: AppColors.spaceCadet),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
