import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, NotificationProvider;

import 'package:provider/provider.dart';

class NotificationBar extends StatefulWidget {
  final int notificationsCount;
  final List<Map<String, dynamic>> notifications;

  const NotificationBar({
    super.key,
    required this.notificationsCount,
    required this.notifications,
  });

  @override
  State<NotificationBar> createState() => _NotificationsState();
}

class _NotificationsState extends State<NotificationBar> {
  late List<Map<String, dynamic>> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = widget.notifications;
  }

  Future<void> _notificationData(BuildContext context, int id) async {
    final notificationProvider =
        Provider.of<NotificationProvider>(context, listen: false);

    await notificationProvider.notificationRead(forceFetch: true, id);

    // Find the notification and mark it as read
    setState(() {
      final notification =
          _notifications.firstWhere((notif) => notif['id'] == id);
      notification['read'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PopupMenuButton<int>(
          color: AppColors.white,
          offset: const Offset(150, 50),
          onSelected: (id) {
            _notificationData(context, id);
          },
          itemBuilder: (context) => _notifications
              .map(
                (notification) => PopupMenuItem<int>(
                  value: notification['id'],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            if (notification['read'] == false)
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                notification['subject'],
                                style: AppText.title_14_7.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notification['text']
                              .replaceAll(RegExp(r'<[^>]*>'), ''),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.title_14_4.copyWith(
                            color: AppColors.unselectedGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
          child: Icon(
            Icons.notifications_rounded,
            size: !AppResponsive.isMobile(context) ? 30 : 35,
            color: !AppResponsive.isMobile(context)
                ? null
                : AppColors.unselectedGrey,
          ),
        ),
        if (!AppResponsive.isMobile(context))
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: widget.notificationsCount == 0 ? null : AppColors.red,
                shape: BoxShape.circle,
              ),
              child: FittedBox(
                alignment: Alignment.center,
                child: Text(
                  widget.notificationsCount.toString(),
                  style: AppText.title_14_7.copyWith(color: AppColors.white),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
