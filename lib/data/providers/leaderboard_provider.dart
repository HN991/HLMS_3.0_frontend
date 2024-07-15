import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppImageUrlModifier,
        LeaderboardModel,
        LeaderboardService,
        SessionProvider;

enum LeaderboardApi { blockXpGetUserLevelsInfo }

class LeaderboardProvider extends ChangeNotifier {
  final LeaderboardService leaderboardService;
  String? _userId;
  String? _userPic;
  String? _userName;
  String? _token;

  LeaderboardProvider(this.leaderboardService);

  String? getUserId() {
    return _userId;
  }

  String? getUserPictureUrl() {
    return _userPic;
  }

  String? getUserName() {
    return _userName;
  }

  String? getToken() {
    return _token;
  }

  List<LeaderboardModel> leaderboardXps = []; // List to hold data

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchLeaderboardData({
    LeaderboardApi api = LeaderboardApi.blockXpGetUserLevelsInfo,
    bool forceFetch = false,
  }) async {
    if (!_isDataLoaded || forceFetch) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();
        final companyId = await SessionProvider.getCompanyId();
        final userPic = await SessionProvider.getUserPictureUrl();
        final userName = await SessionProvider.getFullname();

        _userId = userId;
        _userPic = AppImageUrlModifier.modifyUrl(userPic!, token);
        _userName = userName;
        _token = token;

        late Map<String, String> parameters;

        switch (api) {
          case LeaderboardApi.blockXpGetUserLevelsInfo:
            parameters = {
              'courseid': '1',
              'companyid': companyId.toString(),
            };
            break;
        }

        leaderboardXps = await leaderboardService.fetchLeaderboardXps(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
      } catch (error) {
        // print('Error fetching data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }

  String _getWSFunction(LeaderboardApi api) {
    switch (api) {
      case LeaderboardApi.blockXpGetUserLevelsInfo:
        return 'block_xp_get_user_levels_info';
    }
  }
}
