import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppText,
        AppString,
        StepProgressIndicator,
        CoursePageResponsive,
        AppCustomResponsive,
        TitleName;

class RatingChart extends StatelessWidget {
  final List<Map<String, dynamic>> courseReviewRatingChartSampleData;
  final double reviewRate;
  final int noOfReviews;
  final String courseReviewDescription;

  const RatingChart({
    Key? key,
    required this.reviewRate,
    required this.noOfReviews,
    required this.courseReviewDescription,
    required this.courseReviewRatingChartSampleData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = CoursePageResponsive().getReviewRatingWidth(context);
    final double height = CoursePageResponsive().getReviewRatingHeight(context);
    final double size = CoursePageResponsive().getReviewStarSize(context);
    final TextStyle reviewsFontSize =
        CoursePageResponsive().getReviewsFontSize(context);
    final TextStyle reviewButtonTextFontSize =
        CoursePageResponsive().getReviewsButtonTextFontSize(context);

    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);
    bool isTabletSmall = AppCustomResponsive.isTabletSmall(context);
    bool isTabletMedium = AppCustomResponsive.isTabletMedium(context);

    bool displayInNewRow = isTabletSmall || isTabletMedium;

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                reviewRate.toStringAsFixed(1),
                style: isLaptopLarge
                    ? AppText.title_46_7.copyWith(
                        color: AppColors.spaceCadet,
                      )
                    : AppText.title_44_7.copyWith(
                        color: AppColors.spaceCadet,
                      ),
              ),
              const SizedBox(
                width: 16.0,
              ),
              if (!displayInNewRow)
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(
                        5,
                        (_) => Icon(
                          Icons.star,
                          color: AppColors.lightOrange,
                          size: isLaptopLarge ? 36.0 : 32.0,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '$noOfReviews ${AppString.reviews}',
                          style: isLaptopLarge
                              ? AppText.title_18_4.copyWith(
                                  color: AppColors.ceruleanBlue,
                                )
                              : AppText.title_16_4.copyWith(
                                  color: AppColors.ceruleanBlue,
                                ),
                        ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
          if (displayInNewRow)
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(
                    5,
                    (_) => Icon(
                      Icons.star,
                      color: AppColors.lightOrange,
                      size: size,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '$noOfReviews ${AppString.reviews}',
                      style: reviewsFontSize.copyWith(
                        color: AppColors.ceruleanBlue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              padding: const EdgeInsets.all(8.0),
              color: AppColors.antiflashWhite,
              child: Text(
                courseReviewDescription,
                style: isLaptopLarge
                    ? AppText.title_16_5.copyWith(
                        color: AppColors.bodyText,
                      )
                    : AppText.title_14_5.copyWith(
                        color: AppColors.bodyText,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleName(
                title: AppString.ratingChart,
                fontStyle: isLaptopLarge
                    ? AppText.title_22_7.copyWith(
                        color: AppColors.spaceCadet,
                      )
                    : AppText.title_20_7.copyWith(
                        color: AppColors.spaceCadet,
                      ),
              ),
              const SizedBox(
                height: 8,
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: courseReviewRatingChartSampleData.length,
                itemBuilder: (BuildContext context, int index) {
                  var review = courseReviewRatingChartSampleData[index];
                  return GestureDetector(
                    onTap: () {
                      // Add your logic to handle clicking the "Add Review" button
                      // and passing the title and current step to the next screen.
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 8.0,
                        ),
                        Text(
                          review['title'].toString(),
                          style: isLaptopLarge
                              ? AppText.title_18_5.copyWith(
                                  color: AppColors.spaceCadet,
                                )
                              : AppText.title_16_5.copyWith(
                                  color: AppColors.spaceCadet,
                                ),
                        ),
                        const SizedBox(
                          height: 8.0,
                        ),
                        Container(
                          width: 270.0,
                          height: 6.0,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.white,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: StepProgressIndicator(
                            totalSteps: 5,
                            currentStep: review['currentStep'] as int,
                            selectedColor: AppColors.blue,
                            unselectedColor: AppColors.denimBlue,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(
            height: 24.0,
          ),
          Center(
            child: SizedBox(
              width: 290.0,
              height: isTabletSmall ? 36 : 46.0,
              child: ElevatedButton(
                onPressed: () {
                  // Handle button press
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                ),
                child: Text(AppString.addAReview,
                    style: reviewButtonTextFontSize.copyWith(
                      color: AppColors.white,
                    )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
