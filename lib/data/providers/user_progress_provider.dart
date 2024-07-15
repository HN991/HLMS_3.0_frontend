import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show SessionProvider, UserProgressModel, UserProgressService;

enum UserProgressApi { blockIomadCompanyAdminGetUsersProgress }

class UserProgressProvider extends ChangeNotifier {
  final UserProgressService userProgressService;

  UserProgressProvider(this.userProgressService);

  List<UserProgressModel> userProgress = []; // List to hold gradebookls

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchUserProgress({
    UserProgressApi api =
        UserProgressApi.blockIomadCompanyAdminGetUsersProgress,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();

        late Map<String, String> parameters;

        switch (api) {
          case UserProgressApi.blockIomadCompanyAdminGetUsersProgress:
            parameters = {
              'userid': userId,
            };
            break;
        }

        userProgress = await userProgressService.fetchUserProgress(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
      } catch (error) {
        // Handle error
        // print('Error: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(UserProgressApi api) {
    switch (api) {
      case UserProgressApi.blockIomadCompanyAdminGetUsersProgress:
        return 'block_iomad_company_admin_get_users_progress';
    }
  }
}
