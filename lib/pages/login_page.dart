import 'package:flutter/material.dart';
import 'package:hslms/config/app_routes.dart';
import 'package:hslms/config/app_string.dart';
import 'package:hslms/style/app_colors.dart';
import 'package:hslms/style/app_text.dart';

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
            backgroundColor: AppColors.blue,
          ),
          child: Text(
            AppString.login,
            style: AppText.title16_2.copyWith(
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
