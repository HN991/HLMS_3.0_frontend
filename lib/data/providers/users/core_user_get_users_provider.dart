import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show SessionProvider, UserService;

class CoreUserGetUsersProvider extends ChangeNotifier {
  final UserService userService;

  CoreUserGetUsersProvider(this.userService);

  // late String firstName = '';
  late String fullName = 'Name'; // Initialize a default value
  late String email = 'Email'; // Initialize a default value

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchUserData(String courseId) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        final parameters = {
          'criteria[0][key]': 'id',
          'criteria[0][value]': userId
        };

        final user = await userService.fetchUser(
          userId: userId,
          token: token,
          wsFunction: 'core_user_get_users',
          parameters: parameters,
        );

        if (user.isNotEmpty) {
          // firstName = user[0].firstname ?? '';
          fullName = user[0].fullname;
          email = user[0].email;
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }
}
