import 'package:flutter/material.dart';
import 'package:hslms/style/app_text.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Events',
        style: AppText.title16_2,
      ),
    );
  }
}
