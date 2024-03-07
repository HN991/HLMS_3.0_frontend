import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, GoToNextModule;

class GoToNextModulePage extends StatelessWidget {
  const GoToNextModulePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Container(
        color: AppColors.white,
        height: 100,
        child: const GoToNextModule(),
      ),
    );
  }
}
