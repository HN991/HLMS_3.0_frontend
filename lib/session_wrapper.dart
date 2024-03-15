import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppFonts, AppRoutes, AppString, SessionProvider;

class SessionWrapper extends StatefulWidget {
  const SessionWrapper({super.key});

  @override
  State<SessionWrapper> createState() => _SessionWrapperState();
}

class _SessionWrapperState extends State<SessionWrapper> {
  bool isSessionAvailable = false;

  @override
  void initState() {
    super.initState();

    _checkSessionAndNavigate();
  }

  Future<void> _checkSessionAndNavigate() async {
    final hasSession = await SessionProvider.checkSessionAvailability();

    setState(() => isSessionAvailable = hasSession);
  }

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
      initialRoute: isSessionAvailable ? AppRoutes.main : AppRoutes.login,
      routes: AppRoutes.pages,
    );
  }
}
