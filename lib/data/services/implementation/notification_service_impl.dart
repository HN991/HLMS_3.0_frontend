import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart'
    show AppApi, ErrorModel, NotificationModel, NotificationService;

class NotificationServiceImpl implements NotificationService {
  @override
  Future<List<NotificationModel>> fetchNotifications({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  }) async {
    try {
      final uri = AppApi.getUrl(
        token: token,
        wsFunction: wsFunction,
        parameters: parameters,
      );
      final url = Uri.parse(uri);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // print("data fetch successful from api: $wsFunction");
        final data = jsonDecode(response.body);

        if (data is Map<String, dynamic>) {
          // print("Test two");
          return [NotificationModel.fromJson(data)];
        } else {
          throw ErrorModel.fromJSon(data);
        }
      } else {
        throw Exception("Failed to get data: ${response.statusCode}");
      }
    } catch (e) {
      // print("An error occurred in service: $e");
      rethrow;
    }
  }

  @override
  Future<dynamic> sendNotificationRead(Map<String, dynamic> data) async {
    final url = Uri.parse("${AppApi.domain}/${AppApi.restEndpoint}");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: data,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // print(data);
      if (data is List<dynamic>) {
        // print(data);
        return [NotificationModel.fromJson(data as Map<String, dynamic>)];
      } else {
        return ErrorModel.fromJSon(data);
      }
    } else {
      throw Exception("Failed to get data: ${response.statusCode}");
    }
  }
}
