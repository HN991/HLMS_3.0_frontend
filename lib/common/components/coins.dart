import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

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
          child: const Icon(
            Icons.diamond_rounded,
            size: 24,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          coins,
          style: AppText.title_14_7.copyWith(color: AppColors.spaceCadet),
        )
      ],
    );
  }
}
