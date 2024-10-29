import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, SocialwallModel, SocialwallService;

class SocialwallServiceImpl implements SocialwallService {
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
}
