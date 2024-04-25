import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show Html;

class ContentTheory extends StatelessWidget {
  final String activityDescription;
  const ContentTheory({
    super.key,
    required this.activityDescription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20),
      constraints: const BoxConstraints(
        maxHeight: 300,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Html(
              data: activityDescription,
            ),
          ],
        ),
      ),
    );
  }
}
