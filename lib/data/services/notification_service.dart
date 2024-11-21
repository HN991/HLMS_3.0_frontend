// import '../../common/config/app_packages.dart' show LeaderboardModel;

import 'package:hslms/data/models/notification_model.dart';

abstract class NotificationService {
  Future<List<NotificationModel>> fetchNotifications({
    required String userId,
    required String token,
    required String wsFunction,
    Map<String, dynamic>? parameters,
  });
}
