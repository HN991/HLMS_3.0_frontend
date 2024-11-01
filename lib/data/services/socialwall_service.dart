import '../../common/config/app_packages.dart' show SocialwallModel;

abstract class SocialwallService {
  Future<List<SocialwallModel>> fetchPosts({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });

  Future<dynamic> fetchGetStream(String getStreamToken, String userNode);
}
