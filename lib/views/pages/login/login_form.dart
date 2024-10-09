import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppRoutes,
        AppString,
        AppText,
        AuthApiServiceImpl,
        AuthProvider,
        DefaultButton,
        DefaultTextField,
        ErrorCodeManager,
        ErrorModel,
        RoundButton,
        SiteInfoServiceImpl;

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _controllerUsername = TextEditingController();
  final TextEditingController _controllerPassword = TextEditingController();
  String _errorMessage = '';
  bool _isVisible = false;
  final AuthProvider _authProvider =
      AuthProvider(AuthApiServiceImpl(), SiteInfoServiceImpl());

  void _changeErrorMessage(String errorCode) {
    setState(() {
      _errorMessage = ErrorCodeManager.authErrorDecoder(errorCode);
      _isVisible = true;
    });
  }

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
        Visibility(
          visible: _isVisible,
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _errorMessage,
                  style: AppText.title_15_6.copyWith(color: AppColors.red),
                ),
              ],
            ),
          ),
        ),
        DefaultButton(
          txtName: AppString.login,
          btnPadding: 25,
          btnColor: AppColors.mediumRedViolet,
          onPressed: () async {
            try {
              final auth = await _authProvider.checkAuthentication(
                _controllerUsername.text.toString(),
                _controllerPassword.text.toString(),
              );

              if (auth == true) {
                setState(() {
                  _isVisible = false;
                });
                Navigator.of(context).pushReplacementNamed(AppRoutes.main);
              } else {
                _changeErrorMessage((auth as ErrorModel).errorcode);
              }
            } on Exception {
              // Handle login errors (e.g., display error message)
            }
          },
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
                    imageUrl: 'https://i.postimg.cc/zXhyFyXN/google.png',
                    onTap: () {},
                    size: 30,
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  RoundButton(
                    imageUrl: 'https://i.postimg.cc/ZKQLCBsh/facebook.png',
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
}
