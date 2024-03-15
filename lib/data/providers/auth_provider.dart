import 'package:hslms/common/config/app_packages.dart'
    show
        AuthApiService,
        SessionProvider,
        SiteInfoModel,
        SiteInfoService,
        TokenModel;

class AuthProvider {
  final AuthApiService authApiService;
  final SiteInfoService siteInfoService;

  AuthProvider(
    this.authApiService,
    this.siteInfoService,
  );

  Future<dynamic> checkAuthentication(String username, String password) async {
    const String loginEndpoint = 'login/token.php';
    const String getSiteInfoEndpoint = 'webservice/rest/server.php?';
    final data = <String, dynamic>{};
    data['username'] = username;
    data['password'] = password;
    data['service'] = 'App_API';
    var loginResponse = await authApiService.login(loginEndpoint, data);

    if (loginResponse.runtimeType == TokenModel) {
      var siteInfo = await siteInfoService.getSiteInfo(
          getSiteInfoEndpoint, (loginResponse as TokenModel).token);

      if (siteInfo.runtimeType == SiteInfoModel) {
        await SessionProvider.storeSession(loginResponse, siteInfo);
        return true;
      } else {
        return siteInfo;
      }
    } else {
      return loginResponse;
    }
  }
}
