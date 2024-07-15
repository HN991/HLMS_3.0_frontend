import '../../common/config/app_packages.dart' show LeaderboardModel;

abstract class LeaderboardService {
  Future<List<LeaderboardModel>> fetchLeaderboardXps({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
