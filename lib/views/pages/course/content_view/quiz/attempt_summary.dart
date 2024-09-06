import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppResponsive,
        AppString,
        AppText,
        AttemptSummaryHeaders,
        AttemptSummaryInfo,
        QuizMainApi,
        QuizMainProvider;

class AttemptSummary extends StatefulWidget {
  final int attemptId;
  final String timeLimit;
  final int attemptFinishTime;
  final String closesTime;

  const AttemptSummary({
    super.key,
    required this.timeLimit,
    required this.attemptFinishTime,
    required this.closesTime,
    required this.attemptId,
  });

  @override
  State<AttemptSummary> createState() => _AttemptSummaryState();
}

class _AttemptSummaryState extends State<AttemptSummary> {
  late Future<void> _fetchAttemptSummaryDataFuture;

  @override
  void initState() {
    super.initState();
    _fetchAttemptSummaryDataFuture = _fetchData();
  }

  Future<void> _fetchData() async {
    final quizAttemptSummaryProvider =
        Provider.of<QuizMainProvider>(context, listen: false);

    await quizAttemptSummaryProvider.fetchQuizData(
      attemptId: widget.attemptId,
      api: QuizMainApi.modQuizGetAttemptSummary,
      forceFetch: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AttemptSummaryInfo(
          timeLimit: widget.timeLimit,
          attemptFinishTime: widget.attemptFinishTime,
          closesTime: widget.closesTime,
        ),
        SizedBox(
          height: AppResponsive.isDesktop(context) ? 362.0 : 292.0,
          width: AppResponsive.isDesktop(context)
              ? MediaQuery.of(context).size.width * 0.4
              : MediaQuery.of(context).size.width * 0.7,
          child: Column(
            children: [
              // Table headers
              const AttemptSummaryHeaders(),

              // Table rows
              AppFutureBuilder(
                fetchData: () => _fetchAttemptSummaryDataFuture,
                successBuilder: () {
                  final quizAttemptSummaryProvider =
                      Provider.of<QuizMainProvider>(context, listen: false);

                  if (quizAttemptSummaryProvider.attemptSummary.isNotEmpty) {
                    final attempts = quizAttemptSummaryProvider.attemptSummary;
                    return Expanded(
                      child: SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: Table(
                          columnWidths: const {
                            0: FlexColumnWidth(1),
                            1: FlexColumnWidth(2),
                          },
                          children: [
                            ...attempts.map((attempt) {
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
                                        '${attempt.number}',
                                        style: AppResponsive.isDesktop(context)
                                            ? AppText.title_16_1.copyWith(
                                                color: AppColors.spaceCadet)
                                            : AppText.title_14_1.copyWith(
                                                color: AppColors.spaceCadet),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Center(
                                      child: Text(
                                        '${attempt.status}',
                                        style: AppResponsive.isDesktop(context)
                                            ? AppText.title_16_1.copyWith(
                                                color: AppColors.spaceCadet)
                                            : AppText.title_13_4.copyWith(
                                                color: AppColors.spaceCadet),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            })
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
              ),
            ],
          ),
        ),
      ],
    );
  }
}
