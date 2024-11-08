import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, GetstreamModel, GetstreamService;

class GetstreamServiceImpl implements GetstreamService {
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

        if (data.containsKey('results')) {
          final postsJson = data['results'] as List<dynamic>;
          return parsePostList(postsJson);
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

  List<GetstreamModel> parsePostList(List<dynamic>? postsJson) {
    if (postsJson?.isNotEmpty == true) {
      return postsJson!
          .map<GetstreamModel>((post) => GetstreamModel.fromJson(post))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
