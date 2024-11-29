import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show NotificationModel, NotificationService, SessionProvider;

enum NotificationApi { messagePopupGetPopupNotifications }

class NotificationProvider extends ChangeNotifier {
  final NotificationService notificationService;

  NotificationProvider(this.notificationService);

  List<NotificationModel> notificationsl = [];
  List<NotificationModel> sendNotificationRead = [];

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
        // print('Error fetching data in provider notification: $error');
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

  Future<dynamic> notificationRead(int notificationID,
      {bool forceFetch = false}) async {
    if (!_isDataLoaded || forceFetch) {
      _isDataLoaded = false;
      try {
        final token = await SessionProvider.getToken();
        // final userId = await SessionProvider.getuserId();

        final params = <String, dynamic>{};
        params['wstoken'] = token;
        params['moodlewsrestformat'] = 'json';
        params['wsfunction'] = 'message_popup_read_popup_notification';
        // params['userid'] = userId.toString();
        params['id'] = notificationID.toString();

        sendNotificationRead =
            await notificationService.sendNotificationRead(params);
      } catch (error) {
        // print(
        //     'Error fetching qulearning Notification data in provider: $error');
      } finally {
        _isDataLoaded = true;
        notifyListeners();
      }
    }
  }
}
