import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, UserModel, UserService;

class UserServiceImpl implements UserService {
  @override
  Future<List<UserModel>> fetchUser({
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
        return parseUserList(data);
      } else if (data.containsKey('users')) {
        final usersJson = data['users'] as List<dynamic>;
        return parseUserList(usersJson);
      } else {
        throw Exception('Invalid API response format');
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }

  List<UserModel> parseUserList(List<dynamic> usersJson) {
    if (usersJson.isNotEmpty) {
      return usersJson
          .map<UserModel>((user) => UserModel.fromJson(user))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }
}
