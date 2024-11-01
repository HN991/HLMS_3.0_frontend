import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, SocialwallModel, SocialwallService;

class SocialwallServiceImpl implements SocialwallService {
  @override
  Future<List<SocialwallModel>> fetchPosts({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      final uri = AppApi.getUrl(
        token: token,
        wsFunction: wsFunction,
        parameters: parameters,
      );
      final url = Uri.parse(uri);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // print("data fetch successful from api: $wsFunction");
        final data = jsonDecode(response.body);
        // print("data content: $data");

        // Handle logic based on API response structure
        if (data is Map<String, dynamic>) {
          return [SocialwallModel.fromJson(data)];
        } else if (data is List) {
          List<SocialwallModel> socialwallModels = [];
          for (var item in data) {
            if (item is Map<String, dynamic>) {
              socialwallModels.addAll(parseLikeCommentList(item));
            }
          }
          return socialwallModels;
        } else if (data is List<dynamic>) {
          return parseSocialwallList(data);
        } else {
          throw ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      // print("An error occurred in first service: $e");
      rethrow;
    }
  }

  @override
  Future<dynamic> fetchGetStream(String getStreamToken, String userNode) async {
    try {
      final url = Uri.parse(
          "${AppApi.getStreamUrl}/enrich/feed/node/$userNode?api_key=${AppApi.apiKey}");

      final response = await http.get(
        url,
        headers: {
          "Authorization": getStreamToken,
          "Stream-Auth-Type": "jwt",
        },
      );

      if (response.statusCode == 200) {
        // print("data fetch successful from getstream");
        final data = jsonDecode(response.body);
        // print("data content: $data");
        if (data.containsKey('results')) {
          final socialwallsJson = data['results'] as List<dynamic>;
          return parseSocialwallList(socialwallsJson);
        } else {
          return ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      // print("An error occurred in service: $e");
      rethrow;
    }
  }

  List<SocialwallModel> parseSocialwallList(List<dynamic>? socialwallsJson) {
    if (socialwallsJson?.isNotEmpty == true) {
      return socialwallsJson!
          .map<SocialwallModel>(
              (socialwall) => SocialwallModel.fromJson(socialwall))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }

  List<SocialwallModel> parseLikeCommentList(Map<String, dynamic> data) {
    final likeCount = data['LikeCount'] is int ? data['LikeCount'] : 0;

    List<SocialwallModel> likeComments = [];

    likeComments.add(SocialwallModel(likeCount: likeCount));

    if (likeComments.isEmpty) {
      throw Exception('No data in the API response');
    }
    return likeComments;
  }
}
