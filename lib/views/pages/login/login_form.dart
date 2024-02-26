import 'package:flutter/material.dart';

import 'package:hslms/common/components/default_text_field.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppRoutes, AppString, AppText, DefaultButton;

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  TextEditingController _controllerUsername = TextEditingController();
  TextEditingController _controllerPassword = TextEditingController();
  bool? isCheck = false;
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
        ElevatedButton(
          onPressed: () {
            //print('Test');
            Navigator.of(context).pushReplacementNamed(AppRoutes.main);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
          ),
          child: Text(
            AppString.login,
            style: AppText.title_16_6.copyWith(
              color: AppColors.white,
            ),
          ),
        ),
        DefaultButton(
          txtName: AppString.login,
          btnPadding: 25,
          onPressed: (){},
        ),
      ],
    );
  }

   void login(String username, String password) {
    print('ddd');
    print(password);
  }
}
