class AllCourseData {
  final String imageUrl;
  final String title;
  final int lessonsCount;
  final bool isCertificateAvailable;
  final int categoryID;
  final bool isStarted;

  AllCourseData({
    required this.imageUrl,
    required this.title,
    required this.lessonsCount,
    required this.categoryID,
    required this.isCertificateAvailable,
    required this.isStarted,
  });
}
