import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:hslms/common/config/app_packages.dart'
    show MyProgressBarData, AppColors, AppString, AppText;

class MyProgressBarGraph extends StatelessWidget {
  final List weeklyCompletedLessons;
  const MyProgressBarGraph({super.key, required this.weeklyCompletedLessons});

  @override
  Widget build(BuildContext context) {
    MyProgressBarData completedLeasonData = MyProgressBarData(
      monProgress: weeklyCompletedLessons[0],
      tueProgress: weeklyCompletedLessons[1],
      wedProgress: weeklyCompletedLessons[2],
      thrProgress: weeklyCompletedLessons[3],
      friProgress: weeklyCompletedLessons[4],
      satProgress: weeklyCompletedLessons[5],
      sunProgress: weeklyCompletedLessons[6],
    );

    completedLeasonData.initializeBarData();
    return BarChart(
      BarChartData(
        maxY: 100,
        minY: 0,
        gridData: const FlGridData(
          show: true,
          drawVerticalLine: false,
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          show: true,
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: getBottomTitles,
            ),
          ),
        ),
        barGroups: completedLeasonData.barData
            .map(
              (data) => BarChartGroupData(
                x: data.x,
                barRods: [
                  BarChartRodData(
                    toY: data.y,
                    color: AppColors.blue,
                    width: 10,
                    backDrawRodData: BackgroundBarChartRodData(
                      show: true,
                      toY: 100,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            )
            .toList(),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            maxContentWidth: 166,
            // tooltipBgColor: AppColors.white, // Background color of the tooltip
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
  }

//getWeekDay to bar chat
  String getWeekDay(int value) {
    switch (value) {
      case 0:
        return AppString.mon;
      case 1:
        return AppString.tue;
      case 2:
        return AppString.wed;
      case 3:
        return AppString.thu;
      case 4:
        return AppString.fri;
      case 5:
        return AppString.sat;
      case 6:
        return AppString.sun;
      default:
        return '';
    }
  }

  // getToolTipData
  BarTooltipItem? getToolTipData(group, groupIndex, rod, rodIndex) {
    final weekDay = getWeekDay(group.x.toInt());
    final progress = rod.toY;

    return BarTooltipItem(
      '$weekDay\n$progress ${AppString.completedLessons} ',
      AppText.title_14_7.apply(color: AppColors.black),
    );
  }

  // getBottomTitles widget
  Widget getBottomTitles(double value, TitleMeta meta) {
    final weekDay = getWeekDay(value.toInt());
    final text = Text(
      weekDay,
      style: AppText.title_12_4,
    );

    return SideTitleWidget(axisSide: meta.axisSide, child: text);
  }
}
