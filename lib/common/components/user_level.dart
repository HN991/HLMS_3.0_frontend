import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors;

class UserLevel extends StatelessWidget {
  final double sides;
  final String level;
  final double size;
  final double? shapeBoarderWidth;
  final TextStyle fontSize;
  const UserLevel({
    super.key,
    required this.sides,
    required this.level,
    required this.size,
    required this.fontSize,
    this.shapeBoarderWidth,
  });

  @override
  Widget build(BuildContext context) {
    if (level.isNotEmpty) {
      return Container(
        height: size,
        width: size,
        decoration: ShapeDecoration(
          shape: StarBorder.polygon(
            pointRounding: 0.3,
            sides: sides,
            side: BorderSide(
              color: AppColors.white,
              width: shapeBoarderWidth!,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
          gradient: AppColors.linearGradient2,
        ),
        child: Center(
          child: FittedBox(
            alignment: Alignment.center,
            fit: BoxFit.scaleDown,
            child: Text(level, style: fontSize),
          ),
        ),
      );
    } else {
      return Container(
        height: size,
        width: size,
        decoration: ShapeDecoration(
            shape: StarBorder.polygon(
              pointRounding: 0.3,
              sides: sides,
              side: const BorderSide(
                color: Colors.white,
                width: 1.5,
                strokeAlign: BorderSide.strokeAlignOutside,
              ),
            ),
            color: AppColors.linkWater),
      );
    }
  }
}
