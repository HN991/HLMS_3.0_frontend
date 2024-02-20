import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:hslms/common/config/app_packages.dart' show AppApi, UserModel;

class UserApiService {
  final String apiEndpoint;

  UserApiService(this.apiEndpoint);

  Future<List<UserModel>> fetchUser() async {
    try {
      // print('Fetching user data from API');

      final url = AppApi.getFullUrl(apiEndpoint);
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      final body = response.body;
      final json = jsonDecode(body);

      if (response.statusCode == 200) {
        // Handle logic based on API response structure
        if (json is List<dynamic>) {
          return parseUserList(json);
        } else if (json.containsKey('users')) {
          final usersJson = json['users'] as List<dynamic>;
          return parseUserList(usersJson);
        } else {
          throw Exception('Invalid API response format');
        }
      } else {
        throw Exception(
            'API request failed with status code: ${response.statusCode}');
      }
    } catch (error) {
      // print('Error fetching users from API: $error');
      rethrow;
    }
  }

  List<UserModel> parseUserList(List<dynamic> usersJson) {
    if (usersJson.isNotEmpty) {
      return usersJson
          .map<UserModel>((e) => UserModel(
                id: e['id'],
                username: e['username'],
                firstname: e['firstname'],
                lastname: e['lastname'],
                fullname: e['fullname'],
                email: e['email'],
                department: e['department'],
                institution: e['institution'],
                firstaccess: e['firstaccess'],
                lastaccess: e['lastaccess'],
                auth: e['auth'],
                suspended: e['suspended'],
                confirmed: e['confirmed'],
                lang: e['lang'],
                theme: e['theme'],
                timezone: e['timezone'],
                mailformat: e['mailformat'],
                description: e['description'],
                descriptionformat: e['descriptionformat'],
                profileimageurlsmall: e['profileimageurlsmall'],
                profileimageurl: e['profileimageurl'],
              ))
          .toList();
    } else {
      throw Exception('No users in the API response');
    }
  }
}
