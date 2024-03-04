import 'package:hslms/common/config/app_packages.dart'
    show AuthApiService, TokenModel;

class AuthController {
  final AuthApiService authApiService;

  AuthController(
    this.authApiService,
  );

  Future<bool> checkAuthentication(String username, String password) async {
    const String endpoint = 'login/token.php';
    final data = <String, dynamic>{};
    data['username'] = username;
    data['password'] = password;
    data['service'] = 'App_API';

    var loginResponse = await authApiService.login(endpoint, data);

    return loginResponse.runtimeType == TokenModel ? true : false;
  }
}
