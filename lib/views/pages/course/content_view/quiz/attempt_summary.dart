import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppText, AttemptSummaryHeaders, AttemptSummaryInfo;

class AttemptSummary extends StatelessWidget {
  final String timeLimit;
  final int attemptFinishTime;
  final String closesTime;

  const AttemptSummary({
    super.key,
    required this.timeLimit,
    required this.attemptFinishTime,
    required this.closesTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AttemptSummaryInfo(
          timeLimit: timeLimit,
          attemptFinishTime: attemptFinishTime,
          closesTime: closesTime,
        ),
        SizedBox(
          height: 362.0,
          child: Column(
            children: [
              // Table headers
              const AttemptSummaryHeaders(),

              // Table rows
              Expanded(
                  child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(3),
                  },
                  children: [
                    TableRow(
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
                                '1',
                                style: AppText.title_16_1
                                    .copyWith(color: AppColors.spaceCadet),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Center(
                              child: Text(
                                'Answer saved',
                                style: AppText.title_16_1
                                    .copyWith(color: AppColors.spaceCadet),
                              ),
                            ),
                          ),
                        ])
                  ],
                ),
              ))
            ],
          ),
        ),
      ],
    );
  }
}
