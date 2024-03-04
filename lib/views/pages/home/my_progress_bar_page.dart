import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show MyProgressBarChart, MyProgressBarHeader, MyProgressBarProvider;

class MyProgressBarPage extends StatelessWidget {
  const MyProgressBarPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyProgressBarProvider(),
      child: const Column(
        children: [
          MyProgressBarHeader(),
          MyProgressBarChart(),
        ],
      ),
    );
  }
}
