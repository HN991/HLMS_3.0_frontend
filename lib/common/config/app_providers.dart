import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show EnrolProvider, EnrolServiceImpl, UserProvider, UserServiceImpl;

class AppProviders {
  static List<ChangeNotifierProvider> getAppProviders() {
    return [
      ChangeNotifierProvider<UserProvider>(
        create: (_) => UserProvider(UserServiceImpl()),
      ),
      ChangeNotifierProvider<EnrolProvider>(
        create: (_) => EnrolProvider(EnrolServiceImpl()),
      ),
    ];
  }
}
