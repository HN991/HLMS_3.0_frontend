import 'dart:convert';

import 'package:hslms/common/config/app_packages.dart'
    show AuthApiService, ErrorModel, TokenModel;
import 'package:http/http.dart' as http;

class AuthApiServiceImpl implements AuthApiService {
  final String domain = "https://hslmsnew.headstartcloud.com";

  @override
  Future<dynamic> login(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse("$domain/$endpoint");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: data,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is Map && data.containsKey("token")) {
        return TokenModel(
          data['token'],
          data['privatetoken'],
        );
      } else {
        return ErrorModel(
          data['error'],
          data['errorcode'],
          data['stacktrace'],
          data['debuginfo'],
          data['reproductionlink'],
        );
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }
}
