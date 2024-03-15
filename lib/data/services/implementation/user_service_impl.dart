import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show UserModel, UserService;

class UserServiceImpl implements UserService {
  final String domain = "https://hslmsnew.headstartcloud.com";

  @override
  Future<List<UserModel>> fetchUser(
      String endpoint, String userId, String token) async {
    String param =
        'wstoken=$token&moodlewsrestformat=json&wsfunction=core_user_get_users&criteria[0][key]=id&criteria[0][value]=$userId';
    final url = Uri.parse("$domain/$endpoint$param");
    final response = await http.get(
      url,
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Handle logic based on API response structure
      if (json is List<dynamic>) {
        return parseUserList(data);
      } else if (data.containsKey('users')) {
        final usersJson = data['users'] as List<dynamic>;
        return parseUserList(usersJson);
      } else {
        throw Exception('Invalid API response format');
      }
    } else {
      throw Exception(
          'API request failed with status code: ${response.statusCode}');
    }
  }

  List<UserModel> parseUserList(List<dynamic> usersJson) {
    if (usersJson.isNotEmpty) {
      //UserModel.fromJSon(usersJson);
      return usersJson
          .map<UserModel>((user) => UserModel.fromJSon(user))
          .toList();
    } else {
      throw Exception('No users in the API response');
    }
  }
}
