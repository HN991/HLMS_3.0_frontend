import 'package:flutter/material.dart';

class MyProgressBarProvider extends ChangeNotifier {
  List<double> weeklyCompletedLessons = [
    73.0,
    61.0,
    50.0,
    61.0,
    71.0,
    80.0,
    88.0,
  ];

  List<double> get myCompletedLessons => weeklyCompletedLessons;
}
