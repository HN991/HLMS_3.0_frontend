import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppText,
        AppString,
        ReviewCard,
        CoursePageResponsive,
        AppCustomResponsive,
        TitleName;

class Reviews extends StatelessWidget {
  final int noOfReviews;
  final List<Map<String, dynamic>> courseReviewSampleData;

  const Reviews({
    Key? key,
    required this.noOfReviews,
    required this.courseReviewSampleData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = CoursePageResponsive().getReviewReviewWidth(context);
    final double height = CoursePageResponsive().getReviewReviewHeight(context);

    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitleName(
                title: AppString.reviews,
                fontStyle: isLaptopLarge
                    ? AppText.title_26_7.copyWith(
                        color: AppColors.spaceCadet,
                      )
                    : AppText.title_24_7.copyWith(
                        color: AppColors.spaceCadet,
                      ),
              )
            ],
          ),
          const SizedBox(height: 12.0),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ' ($noOfReviews ${AppString.reviews})',
                      style: isLaptopLarge
                          ? AppText.title_16_4.copyWith(
                              color: AppColors.midnightExpress,
                            )
                          : AppText.title_14_4.copyWith(
                              color: AppColors.midnightExpress,
                            ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        AppString.mostRecent,
                        style: isLaptopLarge
                            ? AppText.title_18_4.copyWith(
                                color: AppColors.stormGrey,
                              )
                            : AppText.title_16_4.copyWith(
                                color: AppColors.stormGrey,
                              ),
                      ),
                      const SizedBox(width: 4.0),
                      const Icon(
                        Icons.expand_more,
                        size: 20.0,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Expanded(
            child: Container(
              color: AppColors.white,
              child: ListView.builder(
                itemCount: courseReviewSampleData.length,
                itemBuilder: (BuildContext context, int index) {
                  var review = courseReviewSampleData[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReviewCard(
                        reviewImage: review['reviewImage'],
                        reviewUserName: review['reviewUserName'],
                        reviewDuration: review['reviewDuration'],
                        reviewRating: review['reviewRating'],
                        reviewBio: review['reviewBio'],
                      ),
                      if (index < courseReviewSampleData.length - 1)
                        const Divider(
                          height: 0.5,
                        ),
                      const SizedBox(
                        height: 20.0,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
