import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppText,
        AppCustomResponsive,
        CoursePageResponsive;

class ReviewCard extends StatelessWidget {
  final String reviewImage;
  final String reviewUserName;
  final String reviewDuration;
  final double reviewRating;
  final String reviewBio;

  const ReviewCard({
    Key? key,
    required this.reviewImage,
    required this.reviewUserName,
    required this.reviewDuration,
    required this.reviewRating,
    required this.reviewBio,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isLaptopLarge = AppCustomResponsive.isLaptopLarge(context);

    final double cardHeight =
        CoursePageResponsive().getReviewCardHeight(context);
    final double bioWidth =
        CoursePageResponsive().getReviewCardReviewBioWidth(context);
    final double bioHeight =
        CoursePageResponsive().getReviewCardReviewBioHeight(context);

    return Container(
      width: 877.0,
      height: cardHeight,
      color: AppColors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 48.0,
                height: 48.0,
                color: AppColors.white,
                child: Image.asset(
                  reviewImage,
                ),
              ),
              const SizedBox(width: 8.0),
              Container(
                width: 280.0,
                height: 53.0,
                color: AppColors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          reviewUserName,
                          style: isLaptopLarge
                              ? AppText.title_18_7.copyWith(
                                  color: AppColors.spaceCadet,
                                )
                              : AppText.title_16_7.copyWith(
                                  color: AppColors.spaceCadet,
                                ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Image.asset(
                          AppImages.ellipse,
                          width: 12.0,
                          height: 12.0,
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Text(
                          reviewDuration,
                          style: AppText.title_16_5.copyWith(
                            color: AppColors.bodyText,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        for (int i = 0; i < reviewRating.floor(); i++)
                          Icon(
                            Icons.star,
                            color: AppColors.lightOrange,
                            size: isLaptopLarge ? 20.0 : 18.0,
                          ),
                        if (reviewRating - reviewRating.floor() > 0)
                          Icon(
                            Icons.star_half,
                            color: AppColors.lightOrange,
                            size: isLaptopLarge ? 20.0 : 18.0,
                          ),
                        for (int i = 0; i < 5 - reviewRating.ceil(); i++)
                          Icon(
                            Icons.star_border,
                            color: AppColors.lightOrange,
                            size: isLaptopLarge ? 20.0 : 18.0,
                          ),
                        const SizedBox(width: 4.0),
                        Text(
                          reviewRating.toString(),
                          style: isLaptopLarge
                              ? AppText.title_18_5.copyWith(
                                  color: AppColors.spaceCadet,
                                )
                              : AppText.title_16_5.copyWith(
                                  color: AppColors.spaceCadet,
                                ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: bioWidth,
                height: bioHeight,
                color: AppColors.white,
                child: Text(
                  reviewBio,
                  style: isLaptopLarge
                      ? AppText.title_18_4.copyWith(
                          color: AppColors.bodyText,
                        )
                      : AppText.title_16_4.copyWith(
                          color: AppColors.bodyText,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
