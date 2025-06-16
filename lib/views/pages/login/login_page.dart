import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        AppRoutes,
        LoginForm,
        SessionProvider;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

Future<bool> _checkSessionAndNavigate() async {
  return SessionProvider.checkSessionAvailability();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<bool>(
        future: _checkSessionAndNavigate(),
        builder: (context, snapshot) {
          if (snapshot.data == true) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go(AppRoutes.home);
            });
            return const SizedBox.shrink();
          } else {
            return Row(
              children: [
                if (!AppResponsive.isMobile(context))
                  Expanded(
                    flex: AppResponsive.isDesktop(context) ? 2 : 1,
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      //color: Colors.white,
                      decoration: const BoxDecoration(
                        //gradient: AppColors.linearGradient9,
                        color: AppColors.silverGray,
                        image: DecorationImage(
                          image: AssetImage(AppImages.backgroundImg_1),
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  flex: AppResponsive.isDesktop(context) ? 1 : 3,
                  child: Container(
                    margin: const EdgeInsets.all(50),
                    child: Column(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Image.asset(AppImages.loginLogo, width: 250),
                        ),
                        const Expanded(
                          flex: 3,
                          child: LoginForm(),
                        ),
                        //Image.asset(AppImages.appLogo),
                        //const LoginForm(),
                      ],
                    ),
                  ),
                )
              ],
            );
          }
        },
      ),
    );
  }
}
