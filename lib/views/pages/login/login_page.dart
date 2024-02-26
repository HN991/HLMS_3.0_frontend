import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, LoginForm;

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          if (!AppResponsive.isMobile(context))
            Expanded(
              flex: AppResponsive.isDesktop(context) ? 2 : 1,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                //color: Colors.white,
                decoration: const BoxDecoration(
                  gradient: AppColors.linearGradient6,
                ),
              ),
            ),
          Expanded(
            flex: AppResponsive.isDesktop(context) ? 1 : 3,
            child: Container(
              margin: const EdgeInsets.all(50),
              child: const LoginForm(),
            ),
          )
        ],
      ),
    );
  }
}
