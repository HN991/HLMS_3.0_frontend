import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, GoToPreviousModule, AppColors;

class GoToPreviousModulePage extends StatelessWidget {
  final String? fullName;
  final VoidCallback onPressed;

  const GoToPreviousModulePage({
    super.key,
    this.fullName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColors.white,
        boxShadow: const [
          BoxShadow(
            color: AppColors.grey,
            blurRadius: 15,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          if (!AppResponsive.isMobile(context))
            //back arrow
            Expanded(
              child: Container(
                color: AppColors.white,
                child: Center(
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 30,
                    ),
                    onPressed: onPressed,
                  ),
                ),
              ),
            ),
          //previos module info
          Expanded(
            flex: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.blue,
              ),
              height: AppResponsive.isDesktop(context) ? 122 : 78,
              child: GoToPreviousModule(
                fullName: fullName,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
