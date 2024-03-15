import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SessionProvider, UserService;

class UserProvider extends ChangeNotifier {
  final UserService userService;

  UserProvider(this.userService);

  late String firstName = ''; // Initialize a default value
  late String fullName = 'Name'; // Initialize a default value
  late String email = 'Email'; // Initialize a default value

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchUserData() async {
    const String endpoint = 'webservice/rest/server.php?';
    if (!_isDataLoaded) {
      try {
        final user = await userService.fetchUser(
            endpoint,
            await SessionProvider.getuserId(),
            await SessionProvider.getToken());

        if (user.isNotEmpty) {
          user[0].firstname != null
              ? firstName = user[0].firstname.toString()
              : null;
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
