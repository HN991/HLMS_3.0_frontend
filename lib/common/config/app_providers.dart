
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart' show CoreUserGetCourseUserProfilesProvider, CoreUserGetUsersProvider, UserServiceImpl;

class AppProviders {
  static List<ChangeNotifierProvider> getAppProviders() {
    return [
      // user related
      ChangeNotifierProvider<CoreUserGetCourseUserProfilesProvider>(
        create: (_) => CoreUserGetCourseUserProfilesProvider(UserServiceImpl()),
      ),
      ChangeNotifierProvider<CoreUserGetUsersProvider>(
        create: (_) => CoreUserGetUsersProvider(UserServiceImpl()),
      ),
      // Add more providers as needed
    ];
  }
}
