import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show SessionProvider;
import 'package:hslms/data/models/notification_model.dart';
import 'package:hslms/data/services/notification_service.dart';

enum NotificationApi { messagePopupGetPopupNotifications }

class NotificationProvider extends ChangeNotifier {
  final NotificationService notificationService;

  NotificationProvider(this.notificationService);

  List<NotificationModel> notificationsl = [];

  bool _isDataLoaded = false;
  bool get isDataLoaded => _isDataLoaded;

  Future<void> fetchNotificationData({
    api = NotificationApi.messagePopupGetPopupNotifications,
  }) async {
    if (!_isDataLoaded) {
      try {
        final userId = await SessionProvider.getuserId();
        final token = await SessionProvider.getToken();
        late Map<String, String> parameters;

        switch (api) {
          case NotificationApi.messagePopupGetPopupNotifications:
            parameters = {
              'useridto': userId,
            };
            break;
        }
        notificationsl = await notificationService.fetchNotifications(
          userId: userId,
          token: token,
          wsFunction: _getWSFunction(api),
          parameters: parameters,
        );
      } catch (error) {
        print('Error fetching data in provider notification: $error');
      } finally {
        _isDataLoaded = true;
      }

      notifyListeners();
    }
  }

  String _getWSFunction(NotificationApi api) {
    switch (api) {
      case NotificationApi.messagePopupGetPopupNotifications:
        return 'message_popup_get_popup_notifications';
    }
  }
}
