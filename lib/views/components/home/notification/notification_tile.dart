import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class NotificationTile extends StatelessWidget {
  final String notificationTitle;
  final String notificationBody;
  final bool isNewStatus;

  const NotificationTile({
    super.key,
    required this.notificationTitle,
    required this.notificationBody,
    required this.isNewStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 1, color: AppColors.backgroundGrey),
        ),
        child: ListTile(
          leading: Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.blue,
                ),
                child: const Center(
                  child: Icon(
                    Icons.notifications,
                    color: AppColors.white,
                  ),
                ),
              ),
              if (isNewStatus == true)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.red,
                    ),
                  ),
                ),
            ],
          ),
          title: Text(
            notificationTitle,
            style: AppText.title_12_4,
          ),
          subtitle: Text(
            notificationBody,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.keyboard_arrow_right_outlined),
        ),
      ),
    );
  }
}
