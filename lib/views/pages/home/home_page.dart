import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show GreetingWithName;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            GreetingWithName(firstName: "Nuwan"),
          ],
        ),
      ),
    );
  }
}
