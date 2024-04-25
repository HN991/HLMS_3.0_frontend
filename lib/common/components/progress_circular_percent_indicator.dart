import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show CircularPercentIndicator, CircularStrokeCap;

class ProgressCircularPercentIndicator extends StatelessWidget {
  final double radius;
  final double lineWidth;
  final double percent;
  final Color progressColor;
  final Color backgroundColor;
  final double centerContainerHeight;
  final double centerContainerWidth;
  final Color centerContainerColor;
  final Widget centerChild;

  const ProgressCircularPercentIndicator({
    Key? key,
    required this.radius,
    required this.lineWidth,
    required this.percent,
    required this.progressColor,
    required this.backgroundColor,
    required this.centerContainerHeight,
    required this.centerContainerWidth,
    required this.centerChild,
    required this.centerContainerColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: lineWidth,
      percent: percent,
      progressColor: progressColor,
      backgroundColor: backgroundColor,
      circularStrokeCap: CircularStrokeCap.round,
      backgroundWidth: 5,
      center: Container(
        height: centerContainerHeight,
        width: centerContainerWidth,
        decoration: BoxDecoration(
          color: centerContainerColor,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Center(child: centerChild),
      ),
    );
  }
}
