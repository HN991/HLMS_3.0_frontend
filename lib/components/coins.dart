import 'package:flutter/material.dart';
import 'package:hslms/style/app_colors.dart';
import 'package:hslms/style/app_text.dart';

class Coins extends StatelessWidget {
  final String coins;
  const Coins({
    super.key,
    required this.coins,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) =>
              AppColors.linearGradient1.createShader(bounds),
          child: const Icon(Icons.diamond_rounded, size: 24,),
        ),
        const SizedBox(width: 4),
        Text(
          coins,
          style: AppText.title_14_1.copyWith(color: AppColors.spaceCadet),
        )
      ],
    );
  }
}
