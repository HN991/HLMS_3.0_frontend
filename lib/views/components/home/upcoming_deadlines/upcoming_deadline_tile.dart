import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppText, DateFormat, AppImages;

class UpcomingDeadlineTile extends StatelessWidget {
  final String deadlineName;
  final String deadlineDate;
  const UpcomingDeadlineTile({
    Key? key,
    required this.deadlineName,
    required this.deadlineDate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Parse deadline string to DateTime object
    final deadlineDateConvert = DateTime.parse(deadlineDate);

    // Format the deadline date using intl package
    final formattedDeadline =
        DateFormat('E d MMMM').format(deadlineDateConvert);
    return ListTile(
      leading: Image.asset(
        AppImages.rocket,
      ),
      trailing: const Icon(Icons.arrow_forward_ios),
      title: Text(deadlineName, style: AppText.title_16_7),
      subtitle: Text(formattedDeadline, style: AppText.title_14_4),
    );
  }
}
