class MyCourseData {
  final String imageUrl;
  final String title;
  final String deadlineDate;
  final String category;
  // final String percentage;
  final double progress;
  final Duration durationToEnd;

  MyCourseData({
    required this.imageUrl,
    required this.title,
    required this.deadlineDate,
    required this.category,
    // required this.percentage,
    required this.progress,
  }) : durationToEnd = DateTime.parse(deadlineDate).difference(DateTime.now());

  bool get isPastDeadline => durationToEnd.isNegative;
}
