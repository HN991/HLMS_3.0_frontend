import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show CoreUserGetUsersService;

class CoreUserGetUsersProvider extends ChangeNotifier {
  final CoreUserGetUsersService apiService = CoreUserGetUsersService();
  late String firstName = ''; // Initialize a default value
  late String fullName = 'Name'; // Initialize a default value
  late String email = 'Email'; // Initialize a default value

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchCoreUserGetUsersData() async {
    if (!_isDataLoaded) {
      try {
        final user = await apiService.fetchCoreUserGetUsers();
        if (user.isNotEmpty) {
          firstName = user[0].firstname;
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
