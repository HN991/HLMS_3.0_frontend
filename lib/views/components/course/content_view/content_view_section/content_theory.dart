import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppResponsive, Html;

class ContentTheory extends StatelessWidget {
  final String activityDescription;
  const ContentTheory({
    super.key,
    required this.activityDescription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          EdgeInsets.only(top: AppResponsive.isDesktop(context) ? 20.0 : 0.0),
      constraints: BoxConstraints(
        maxHeight: AppResponsive.isDesktop(context) ? 300 : 200,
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
