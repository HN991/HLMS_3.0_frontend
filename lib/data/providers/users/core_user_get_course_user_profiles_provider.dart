import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show Enrolledcourse, SessionProvider, UserService;

class CoreUserGetCourseUserProfilesProvider extends ChangeNotifier {
  final UserService userService;

  CoreUserGetCourseUserProfilesProvider(this.userService);

  late String fullName = 'Name'; // Initialize a default value
  late String email = 'Email'; // Initialize a default value
  List<Enrolledcourse> enrolledCourses = []; // List to hold enrolled courses

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchUserData(String courseId) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        final parameters = {
          'userlist[0][userid]': userId,
          'userlist[0][courseid]': courseId,
        };

        final users = await userService.fetchUser(
          userId: userId,
          token: token,
          wsFunction: 'core_user_get_course_user_profiles',
          parameters: parameters,
        );

        if (users.isNotEmpty) {
          fullName = users[0].fullname;
          email = users[0].email;
          enrolledCourses = users[0].enrolledcourses ?? [];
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
