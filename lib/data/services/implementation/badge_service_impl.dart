import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:hslms/common/config/app_packages.dart'
    show AppApi, BadgeModel, BadgeService, ErrorModel;

class BadgeServiceImpl implements BadgeService {
  @override
  Future<List<BadgeModel>> fetchBadge({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    final uri = AppApi.getUrl(
      token: token,
      wsFunction: wsFunction,
      parameters: parameters,
    );
    final url = Uri.parse(uri);
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Handle logic based on API response structure
      if (data is List<dynamic>) {
        return parseBadgeList(data);
      } else if (data.containsKey('badges')) {
        final badgeJson = data['badges'] as List<dynamic>;
        return parseBadgeList(badgeJson);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<BadgeModel> parseBadgeList(List<dynamic> badgeJson) {
    if (badgeJson.isNotEmpty) {
      return badgeJson
          .map<BadgeModel>((badge) => BadgeModel.fromJson(badge))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
