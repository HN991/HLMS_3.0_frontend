import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppFonts, AppRoutes, AppString, AppColors;

void main() {
  runApp(const MyApp());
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
      initialRoute: AppRoutes.login,
      routes: AppRoutes.pages,
    );
  }
}
