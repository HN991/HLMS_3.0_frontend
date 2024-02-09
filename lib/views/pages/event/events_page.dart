import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppText;

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Events',
        style: AppText.title_16_6,
      ),
    );
  }
}
