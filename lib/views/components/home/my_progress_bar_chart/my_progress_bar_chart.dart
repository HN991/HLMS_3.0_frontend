import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        MonthlyCompletion,
        UserProgressProvider;

class MyProgressBarChart extends StatelessWidget {
  const MyProgressBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 680,
        child: Builder(
          builder: (context) {
            final userProgressProvider =
                Provider.of<UserProgressProvider>(context);

            return AppFutureBuilder(
              fetchData: () => userProgressProvider.fetchUserProgress(),
              successBuilder: () {
                if (userProgressProvider.userProgress.isNotEmpty) {
                  final userProgress = userProgressProvider.userProgress.first;
                  final barData =
                      _generateBarData(userProgress.monthlyCompletion);
                  final a =
                      userProgressProvider.userProgress.first.monthlyCompletion;

                  //get max value of completed
                  final maxValue = a
                      .reduce((curr, next) =>
                          curr.completed > next.completed ? curr : next)
                      .completed;
                  // If maxValue is 0, set it to 10
                  final adjustedMaxValue = maxValue == 0 ? 10 : maxValue;
                  return BarChart(
                    BarChartData(
                      barGroups: barData,
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        show: true,
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            interval: adjustedMaxValue / 4,
                            showTitles: true,
                            reservedSize: 50,
                          ),
                        ),
                        rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          axisNameWidget: const Text(AppString.month),
                          sideTitles: SideTitles(
                              reservedSize: 50,
                              showTitles: true,
                              getTitlesWidget: getBottomTitles),
                        ),
                      ),
                      gridData: FlGridData(
                        horizontalInterval: adjustedMaxValue / 4,
                        show: true,
                        drawVerticalLine: false,
                      ),
                      barTouchData: BarTouchData(
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipColor: (BarChartGroupData group) =>
                              AppColors.white,
                          maxContentWidth: 166,
                          // tooltipBgColor: AppColors
                          //     .white, // Background color of the tooltip
                          tooltipRoundedRadius: 8,
                          tooltipBorder: const BorderSide(
                            color: AppColors.blue,
                            width: 2,
                          ),
                          // Padding of the tooltip
                          tooltipPadding: const EdgeInsets.only(
                            // Padding of the tooltip
                            left: 10,
                            right: 10,
                            top: 15,
                          ),

                          // tooltipMargin: 20,
                          getTooltipItem: getToolTipData,
                        ),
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
          },
        ),
      ),
    );
  }

  List<BarChartGroupData> _generateBarData(List<MonthlyCompletion> progress) {
    final maxValue = progress
        .reduce((curr, next) => curr.completed > next.completed ? curr : next)
        .completed;
    // If maxValue is 0, set it to 10
    final adjustedMaxValue = maxValue == 0 ? 10 : maxValue;

    // print(adjustedMaxValue);
    return progress.map((item) {
      return BarChartGroupData(
        x: item.month - 1, // x value starts from 0
        barRods: [
          BarChartRodData(
            toY: item.completed.toDouble(),
            color: AppColors.blue,
            width: 10,
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: adjustedMaxValue.toDouble(),
              color: AppColors.white,
            ),
          ),
        ],
      );
    }).toList();
  }

  String getMonthName(int month) {
    switch (month) {
      case 1:
        return AppString.jan;
      case 2:
        return AppString.feb;
      case 3:
        return AppString.mar;
      case 4:
        return AppString.apr;
      case 5:
        return AppString.may;
      case 6:
        return AppString.jun;
      case 7:
        return AppString.jul;
      case 8:
        return AppString.aug;
      case 9:
        return AppString.sep;
      case 10:
        return AppString.oct;
      case 11:
        return AppString.nov;
      case 12:
        return AppString.dec;
      default:
        return '';
    }
  }

  int getMonthNumber(int month) {
    switch (month) {
      case 1:
        return 1;
      case 2:
        return 2;
      case 3:
        return 3;
      case 4:
        return 4;
      case 5:
        return 5;
      case 6:
        return 6;
      case 7:
        return 7;
      case 8:
        return 8;
      case 9:
        return 9;
      case 10:
        return 10;
      case 11:
        return 11;
      case 12:
        return 12;
      default:
        return 0;
    }
  }

  Widget getBottomTitles(double value, TitleMeta meta) {
    final monthName =
        getMonthName(value.toInt() + 1); // +1 because value is zero-based
    final monthNumber =
        getMonthNumber(value.toInt() + 1); // +1 because value is zero-based

    return Builder(
      builder: (context) {
        final text = AppResponsive.isMobile(context)
            ? Text(
                monthNumber.toString(),
                style: AppText.title_12_4,
              )
            : Text(
                monthName,
                style: AppText.title_12_4,
              );

        return SideTitleWidget(axisSide: meta.axisSide, child: text);
      },
    );
  }

  BarTooltipItem? getToolTipData(BarChartGroupData group, int groupIndex,
      BarChartRodData rod, int rodIndex) {
    final monthName =
        getMonthName(group.x.toInt() + 1); // +1 because value is zero-based
    final progress = rod.toY;

    return BarTooltipItem(
        '$monthName\n$progress ${AppString.completedLessons}',
        AppText.title_14_7.apply(
          color: AppColors.black,
        ),
        textAlign: TextAlign.left);
  }
}
