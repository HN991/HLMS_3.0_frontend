import 'package:hslms/common/config/app_packages.dart' show LoginPage, MainPage;

class AppRoutes {
  static final pages = {
    '': (context) => const LoginPage(),
    'home': (context) => const MainPage(),
  };

  static const login = '';
  static const main = 'home';
  
}
