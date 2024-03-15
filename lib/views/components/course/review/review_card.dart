import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppImages, AppText;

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
    return Container(
      width: 877.0,
      height: 133.0,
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
                width: 252.0,
                height: 49.0,
                color: AppColors.white,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          reviewUserName,
                          style: AppText.title_16_7.copyWith(
                            color: AppColors.spaceCadet,
                          ),
                        ),
                        Image.asset(
                          AppImages.ellipse,
                          width: 12.0,
                          height: 12.0,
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
                          const Icon(
                            Icons.star,
                            color: AppColors.lightOrange,
                            size: 18.0,
                          ),
                        if (reviewRating - reviewRating.floor() > 0)
                          const Icon(
                            Icons.star_half,
                            color: AppColors.lightOrange,
                            size: 18.0,
                          ),
                        for (int i = 0; i < 5 - reviewRating.ceil(); i++)
                          const Icon(
                            Icons.star_border,
                            color: AppColors.lightOrange,
                            size: 18.0,
                          ),
                        const SizedBox(width: 4.0),
                        Text(
                          reviewRating.toString(),
                          style: AppText.title_16_5.copyWith(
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
                width: 595.0,
                height: 48.0,
                color: AppColors.white,
                child: Text(
                  reviewBio,
                  style: AppText.title_16_4.copyWith(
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
