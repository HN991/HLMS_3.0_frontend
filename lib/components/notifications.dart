import 'package:flutter/material.dart';
import 'package:hslms/style/app_colors.dart';
import 'package:hslms/style/app_text.dart';

class Notifications extends StatelessWidget {
  final String notificationsCount;
  const Notifications({
    super.key,
    required this.notificationsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Icon(Icons.notifications_rounded),
        Positioned(
          right: 0,
          top: 0,
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: AppColors.red,
              shape: BoxShape.circle,
            ),
            child: FittedBox(
              alignment: Alignment.center,
              child: Text(
                notificationsCount,
                style: AppText.title_14_1.copyWith(color: AppColors.white),
              ),
            ),
          ),
        )
      ],
    );
  }
}
