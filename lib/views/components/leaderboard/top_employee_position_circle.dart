import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class TopEmployeePositionCircle extends StatelessWidget {
  final String positionLevel;
  final dynamic color;

  const TopEmployeePositionCircle(
      {super.key, required this.positionLevel, required this.color});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer white circle
        ClipRRect(
          borderRadius: BorderRadius.circular(100.0),
          child: Container(
            height: 37.0,
            width: 37.0,
            color: AppColors.white,
          ),
        ),

        // Inner gradient circle
        ClipRRect(
          borderRadius: BorderRadius.circular(100.0),
          child: Container(
            height: 29.0,
            width: 29.0,
            decoration: BoxDecoration(
              gradient: color is Gradient ? color : null,
              color: color is Color ? color : null,
            ),
            child: Center(
              child: Text(
                positionLevel,
                style: AppText.title_16_6.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
