import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show UpcomingDeadlinesModel;

class UpcomingDeadlineProvider extends ChangeNotifier {
  List<UpcomingDeadlinesModel> deadlines = [
    UpcomingDeadlinesModel(
      deadlineName: 'Database Internals Assessment',
      deadlineDate: '2024-04-10',
    ),
    UpcomingDeadlinesModel(
      deadlineName: 'Problem Solving in Java',
      deadlineDate: '2024-04-16',
    ),
  ];

  List<UpcomingDeadlinesModel> get upcomingDeadlines =>
      deadlines.where((deadlines) => !deadlines.isPastDeadline).toList();
}
