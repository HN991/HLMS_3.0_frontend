import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImages,
        AppImageUrlModifier,
        Enrolledcourse,
        SessionProvider,
        UserService;

enum UserApi {
  coreUserGetUsers,
  coreUserGetCourseUserProfiles,
}

class UserProvider extends ChangeNotifier {
  final UserService userService;

  UserProvider(this.userService);

  late String fullName = 'Full Name'; // Initialize a default value
  late String email = 'Email'; // Initialize a default value
  late String firstName; // Variable to store first name
  List<Enrolledcourse> enrolledCourses = []; // List to hold enrolled courses
  late String userPictureUrl = AppImages.defaultFemaleUser;

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchUserData({
    String? courseId,
    UserApi api = UserApi.coreUserGetUsers,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();
        firstName = (await SessionProvider.getFirstname()) ?? '';
        fullName = (await SessionProvider.getFullname()) ?? '';
        userPictureUrl = (await SessionProvider.getUserPictureUrl()) ?? '';

        userPictureUrl = AppImageUrlModifier.modifyUrl(userPictureUrl, token);

        late Map<String, String> parameters;

        switch (api) {
          case UserApi.coreUserGetUsers:
            parameters = {
              'criteria[0][key]': 'id',
              'criteria[0][value]': userId
            };
            break;
          case UserApi.coreUserGetCourseUserProfiles:
            parameters = {
              'userlist[0][userid]': userId,
              'userlist[0][courseid]': courseId!,
            };
            break;
        }

        final users = await userService.fetchUser(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );

        //index 0 user
        if (users.isNotEmpty) {
          email = users[0].email;
          enrolledCourses = api == UserApi.coreUserGetCourseUserProfiles
              ? users[0].enrolledcourses ?? []
              : [];
        }
      } catch (error) {
        // Handle error
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }

  String _getWSFunction(UserApi api) {
    switch (api) {
      case UserApi.coreUserGetUsers:
        return 'core_user_get_users';
      case UserApi.coreUserGetCourseUserProfiles:
        return 'core_user_get_course_user_profiles';
    }
  }
}
