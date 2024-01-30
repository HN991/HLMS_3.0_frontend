import 'package:hslms/pages/login_page.dart';
import 'package:hslms/pages/main_page.dart';

class AppRoutes {
  static final pages = {
    '': (context) => const LoginPage(),
    '/main': (context) => const MainPage(),
  };

  static const login = '';
  static const main = '/main';
}
