import 'dart:convert';

import 'package:hslms/data/models/notification_model.dart';
import 'package:hslms/data/services/notification_service.dart';
import 'package:http/http.dart' as http;
import 'package:hslms/common/config/app_packages.dart' show AppApi, ErrorModel;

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
        // print(data);
        // Handle logic based on API response structure
        // if (data is List<dynamic>) {
        //   print("Test on3e");
        //   return parseNotificationList(data);
        // }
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

  List<NotificationModel> parseNotificationList(
      List<dynamic> notificationsJson) {
    if (notificationsJson.isNotEmpty) {
      return notificationsJson
          .map<NotificationModel>(
              (notifications) => NotificationModel.fromJson(notifications))
          .toList();
    } else {
      throw Exception('No data in the API response');
    }
  }

  // List<NotificationModel> parseNotification(Map<String, dynamic> data) {
  //   final unreadcount = data['unreadcount'];
  //   final notificationsJson = data['notifications'] as Map<String, dynamic>;

  //   List<NotificationModel> notificationDetials = [];

  //   // QuizModel object from notifications data and set the unreadcount
  //   final notificationsModel =
  //       NotificationModel.fromJson(notificationsJson).unreadcount = unreadcount;
  //   notificationDetials.add(notificationsModel);
  //   notificationDetials.addAll(parseNotificationList(questionsJson));

  //   return notificationDetials;
  // }
}
