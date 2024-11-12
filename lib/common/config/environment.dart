import 'dart:js_interop';

@JS('updatePageTitle')
external void updatePageTitle(String title);

@JS('updatePageFavicon')
external void updatePageFavicon(String favicon);

final class Environment {
  static const apiKey = String.fromEnvironment('apiKey');
  static const appLogo = String.fromEnvironment('appLogo');
  static const category = String.fromEnvironment('mainCategory');
  static const domain = String.fromEnvironment('domain');
  static const favicon = String.fromEnvironment('favicon');
  static const getStreamUrl = String.fromEnvironment('getStreamUrl');
  static const loginLogo = String.fromEnvironment('loginLogo');
  static const title = String.fromEnvironment('title');
  static const token = String.fromEnvironment('companyAdminToken');

  static void updateTitle() {
    if (title.isNotEmpty) {
      updatePageTitle(title);
    }
  }

  static void updateFavicon() {
    if (favicon.isNotEmpty) {
      updatePageFavicon(favicon);
    }
  }

  static String getLoginLogo() {
    return loginLogo.isNotEmpty
        ? loginLogo
        : 'assets/logos/headstart/headstart_logo.png';
  }

  static String getAppLogo() {
    return appLogo.isNotEmpty
        ? appLogo
        : 'assets/logos/headstart/headstart_logo.png';
  }
}
