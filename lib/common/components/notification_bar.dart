import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText;

class NotificationBar extends StatelessWidget {
  final int notificationsCount;
  final List<Map<String, dynamic>> notifications;
  final Future<void> Function(BuildContext context, int id) onNotificationRead;

  const NotificationBar({
    super.key,
    required this.notificationsCount,
    required this.notifications,
    required this.onNotificationRead,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PopupMenuButton<int>(
          color: AppColors.white,
          offset: const Offset(150, 50),
          onSelected: (id) {
            onNotificationRead(context, id);
          },
          itemBuilder: (context) => notifications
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
                            if (!notification['read'])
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
                color: notificationsCount == 0 ? null : AppColors.red,
                shape: BoxShape.circle,
              ),
              child: FittedBox(
                alignment: Alignment.center,
                child: Text(
                  notificationsCount.toString(),
                  style: AppText.title_14_7.copyWith(color: AppColors.white),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
