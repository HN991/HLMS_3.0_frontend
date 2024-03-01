import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show MyCurrentModuleList, MyCurrentModuleProvider, MyCurrentModuleTitle;

class MyCurrentModulePage extends StatelessWidget {
  const MyCurrentModulePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyCurrentModuleProvider(),
      child: const Column(
        children: [
          MyCurrentModuleTitle(),
          //module info part
          MyCurrentModuleList()
        ],
      ),
    );
  }
}
