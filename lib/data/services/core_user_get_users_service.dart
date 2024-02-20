import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:hslms/common/config/app_packages.dart'
    show AppApi, CoreUserGetUsersModel;

class CoreUserGetUsersService {
  Future<List<CoreUserGetUsersModel>> fetchCoreUserGetUsers() async {
    try {
      // print('Fetching user data from API');

      final url = AppApi.getFullUrl(AppApi.coreUserGetUsers);
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      final body = response.body;
      final json = jsonDecode(body);
      final results = json['users'] as List<dynamic>;

      if (results.isNotEmpty) {
        final coreUserGetUsersList = results
            .map<CoreUserGetUsersModel>((e) => CoreUserGetUsersModel(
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

        return coreUserGetUsersList;
      } else {
        throw Exception('Invalid API response');
      }
    } catch (error) {
      // print('Error fetching users from API');
      rethrow;
    }
  }
}
