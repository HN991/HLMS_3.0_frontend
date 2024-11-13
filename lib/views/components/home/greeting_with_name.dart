import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppString, AppResponsive, AppText, AppColors;

class GreetingWithName extends StatelessWidget {
  final String firstName;
  const GreetingWithName({
    super.key,
    required this.firstName,
  });

//greeting fuction
  String getGreeting() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return AppString.goodMorning;
    } else if (hour < 17) {
      return AppString.goodAfternoon;
    } else {
      return AppString.goodEvening;
    }
  }

// greeting icon funcion
  IconData getIcon() {
    var hour = DateTime.now().hour;
    if (hour < 12) {
      return Icons.wb_sunny; // Morning icon
    } else if (hour < 17) {
      return Icons.brightness_medium; // Afternoon icon
    } else {
      return Icons.nights_stay; // Evening icon
    }
  }

  @override
  Widget build(BuildContext context) {
    String greeting = getGreeting();
    IconData icon = getIcon();
    return Padding(
      padding: const EdgeInsets.only(left: 50),
      child: Row(
        children: [
          Icon(icon,
              size: AppResponsive.isMobile(context)
                  ? 20
                  : (AppResponsive.isTablet(context) ? 30 : 30),
              color: AppColors.yellow),
          const SizedBox(
            width: 16,
          ),
          Text(
            '$greeting, $firstName',
            style: AppResponsive.isMobile(context)
                ? AppText.title_20_9
                : AppResponsive.isTablet(context)
                    ? AppText.title_26_7
                    : AppText.title_30_9,
          ),
        ],
      ),
    );
  }
}
