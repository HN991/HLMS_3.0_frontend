import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show UpcomingDeadlinesModel;

class UpcomingDeadlineProvider extends ChangeNotifier {
  List<UpcomingDeadlinesModel> deadlines = [
    UpcomingDeadlinesModel(
      deadlineName: 'Database Internals Assessment',
      deadlineDate: '2024-02-23',
    ),
    UpcomingDeadlinesModel(
      deadlineName: 'Problem Solving in Java',
      deadlineDate: '2024-10-20',
    ),
  ];

  List<UpcomingDeadlinesModel> get upcomingDeadlines =>
      deadlines.where((deadlines) => !deadlines.isPastDeadline).toList();
}
