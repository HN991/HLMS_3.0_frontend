import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFonts,
        AppRoutes,
        AppString,
        SessionController,
        SessionWrapper;

void main() {
  runApp(const SessionWrapper());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppString.title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppFonts.satoshiFontFamily,
        scaffoldBackgroundColor: AppColors.antiflashWhite,
      ),
      //home: const SessionWrapper(),
      //initialRoute: hasSession ? AppRoutes.main : AppRoutes.login,
      //routes: AppRoutes.pages,
    );
  }
}
