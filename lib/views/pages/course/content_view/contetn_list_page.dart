import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, ContentList, ContentListProvider, modules;

class ContentListPage extends StatelessWidget {
  const ContentListPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ContentListProvider(modules),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //content list section
          if (!AppResponsive.isMobile(context)) const ContentList(),
          if (!AppResponsive.isMobile(context))
            const SizedBox(
              width: 16,
            ),
        ],
      ),
    );
  }
}
