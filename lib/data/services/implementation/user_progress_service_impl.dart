import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, UserProgressModel, UserProgressService;

class UserProgressServiceImpl implements UserProgressService {
  @override
  Future<List<UserProgressModel>> fetchUserProgress({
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
        return parseUserProgressList(data);
      } else {
        throw ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<UserProgressModel> parseUserProgressList(
      List<dynamic> userProgressJson) {
    if (userProgressJson.isNotEmpty) {
      return userProgressJson
          .map<UserProgressModel>(
              (userProgress) => UserProgressModel.fromJson(userProgress))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
