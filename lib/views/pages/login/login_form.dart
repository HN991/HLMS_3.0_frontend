import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppRoutes,
        AppString,
        AppText,
        AuthApiServiceImpl,
        AuthController,
        DefaultButton,
        DefaultTextField,
        RoundButton;

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _controllerUsername = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  bool? isCheck = false;
  final AuthController _authController = AuthController(AuthApiServiceImpl());

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            AppString.login_,
            style: AppText.title_26_7,
          ),
        ),
        DefaultTextField(
          fieldName: AppString.username,
          textEditingController: _controllerUsername,
          padding: 25,
        ),
        DefaultTextField(
          fieldName: AppString.password,
          textEditingController: _controllerPassword,
          obscure: true,
          padding: 15,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {},
                child: const Text(
                  AppString.forgotPassword,
                  style: AppText.title_12_3,
                ),
              )
            ],
          ),
        ),
        DefaultButton(
          txtName: AppString.login,
          btnPadding: 25,
          btnColor: AppColors.mediumRedViolet,
          onPressed: () async {
            try {
              final auth = await _authController.checkAuthentication(
                _controllerUsername.text.toString(),
                _controllerPassword.text.toString(),
              );

              auth == true
                  ? Navigator.of(context).pushReplacementNamed(AppRoutes.main)
                  : null;
              // Handle successful login (e.g., navigate to another page)
            } on Exception catch (ex) {
              // Handle login errors (e.g., display error message)
            }
          },
          // () {
          //   loginAuth(_controllerUsername.text.toString(),
          //       _controllerPassword.text.toString());
          // },
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          AppString.or,
          style: AppText.title_16_4.copyWith(
            color: AppColors.black,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  RoundButton(
                    imageUrl: AppImages.google,
                    onTap: () {},
                    size: 30,
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  RoundButton(
                    imageUrl: AppImages.facebook,
                    onTap: () {},
                    size: 30,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // loginAuth(String username, String password) {
  //   _authController.checkAuthentication(username, password);
  // }
}
