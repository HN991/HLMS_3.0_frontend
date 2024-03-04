import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppRoutes,
        AppString,
        AppText,
        AuthApiServiceImpl,
        AuthController,
        DefaultButton,
        DefaultTextField;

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
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppString.welcomeBack,
          style: AppText.title_18_4,
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            AppString.loginToYourAccount,
            style: AppText.title_24_7,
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
          padding: const EdgeInsets.only(top: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(
                    value: isCheck,
                    onChanged: (value) {
                      setState(() {
                        isCheck = value;
                      });
                    },
                  ),
                  const Text(
                    AppString.rememberMe,
                    style: AppText.title_14_4,
                  ),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  AppString.forgotPassword,
                  style: AppText.title_14_4,
                ),
              )
            ],
          ),
        ),
        DefaultButton(
          txtName: AppString.login,
          btnPadding: 25,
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
      ],
    );
  }

  loginAuth(String username, String password) {
    _authController.checkAuthentication(username, password);
  }
}
