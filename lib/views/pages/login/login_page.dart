import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppRoutes, AppString, AppColors, AppText;

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(AppRoutes.main);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.commonBlue,
          ),
          child: Text(
            AppString.login,
            style: AppText.title_16_6.copyWith(
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
