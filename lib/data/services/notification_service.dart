import '../../common/config/app_packages.dart' show NotificationModel;

abstract class NotificationService {
  Future<List<NotificationModel>> fetchNotifications({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });

  Future<dynamic> sendNotificationRead(Map<String, dynamic> data);
}
