class UpcomingDeadlinesModel {
  final String deadlineName;
  final String deadlineDate;
  final Duration durationToEnd;

  UpcomingDeadlinesModel({
    required this.deadlineName,
    required this.deadlineDate,
  }) : durationToEnd = DateTime.parse(deadlineDate).difference(DateTime.now());

  bool get isPastDeadline => durationToEnd.isNegative;
}
