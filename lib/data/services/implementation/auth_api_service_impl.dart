import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, AuthApiService, ErrorModel, TokenModel;

class AuthApiServiceImpl implements AuthApiService {
  @override
  Future<dynamic> login(String endpoint, Map<String, dynamic> data) async {
    final url = Uri.parse("${AppApi.domain}/$endpoint");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: data,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data.containsKey("token")) {
        return TokenModel.fromJSon(data);
      } else {
        return ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }
}
