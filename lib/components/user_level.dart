import 'package:flutter/material.dart';
import 'package:hslms/style/app_colors.dart';
import 'package:hslms/style/app_text.dart';

class UserLevel extends StatelessWidget {
  final double sides;
  final String level;
  final double size;
  const UserLevel({
    super.key,
    required this.sides,
    required this.level,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: ShapeDecoration(
        shape: StarBorder.polygon(
          pointRounding: 0.3,
          sides: sides,
          side: const BorderSide(
            color: Colors.white,
            width: 1,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
        ),
        gradient: AppColors.linearGradient3,
      ),
      child: Center(
        child: FittedBox(
          alignment: Alignment.center,
          fit: BoxFit.scaleDown,
          child: Text(
            level,
            style: AppText.title_12_1.copyWith(
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
