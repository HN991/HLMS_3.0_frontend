import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show MyProgressBarGraph, MyProgressBarProvider;

// ignore: must_be_immutablez, must_be_immutable
class MyProgressBarChart extends StatelessWidget {
  const MyProgressBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    final myProgressBarProvider = Provider.of<MyProgressBarProvider>(context);
    List<double> myCompletedLessons = myProgressBarProvider.myCompletedLessons;
    // final myCurrentModule = myCompletedLessons;
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 50),
      // color: const Color.fromRGBO(244, 246, 255, 1),
      height: 670,
      child: MyProgressBarGraph(
        weeklyCompletedLessons: myCompletedLessons,
      ),
    );
  }
}
