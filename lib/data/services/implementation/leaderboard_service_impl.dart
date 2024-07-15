import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, LeaderboardModel, LeaderboardService;

class LeaderboardServiceImpl implements LeaderboardService {
  @override
  Future<List<LeaderboardModel>> fetchLeaderboardXps({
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
        // Handle logic based on API response structure
        if (data is List<dynamic>) {
          return parseLeaderboardXpList(data);
        } else {
          throw ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      // print("An error occurred in service: $e");
      rethrow;
    }
  }

  List<LeaderboardModel> parseLeaderboardXpList(
      List<dynamic> leaderboardXpsJson) {
    if (leaderboardXpsJson.isNotEmpty) {
      return leaderboardXpsJson
          .map<LeaderboardModel>(
              (leaderboardXps) => LeaderboardModel.fromJson(leaderboardXps))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
