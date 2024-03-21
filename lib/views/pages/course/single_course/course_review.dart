import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppResponsive,
        AppColors,
        courseReviewRatingChartSampleData,
        Reviews,
        RatingChart;

class CourseReview extends StatelessWidget {
  final List<Map<String, dynamic>> courseReviewSampleData;
  final double reviewRate;
  final int noOfReviews;
  final String courseReviewDescription;

  const CourseReview({
    Key? key,
    required this.reviewRate,
    required this.noOfReviews,
    required this.courseReviewDescription,
    required this.courseReviewSampleData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isMobile = AppResponsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 20.0),
        child: SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RatingChart(
                      reviewRate: reviewRate,
                      noOfReviews: noOfReviews,
                      courseReviewDescription: courseReviewDescription,
                      courseReviewRatingChartSampleData:
                          courseReviewRatingChartSampleData,
                    ),
                    const SizedBox(height: 16),
                    if (isMobile)
                      Reviews(
                        noOfReviews: 329,
                        courseReviewSampleData: courseReviewSampleData,
                      ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              if (!isMobile)
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Reviews(
                          noOfReviews: 329,
                          courseReviewSampleData: courseReviewSampleData,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
