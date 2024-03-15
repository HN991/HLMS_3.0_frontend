import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppText,
        AppString,
        ReviewCard,
        AppImages,
        StepProgressIndicator;

class CourseReview extends StatelessWidget {
  final List<Map<String, dynamic>> courseReviewSampleData;

  final double reviewRate;
  final int noOfReviews;
  final String courseReviewDescription;
  const CourseReview(
      {Key? key,
      required this.reviewRate,
      required this.noOfReviews,
      required this.courseReviewDescription,
      required this.courseReviewSampleData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.backgroundGrey,
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 20.0),
          child: SingleChildScrollView(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 331.0,
                  height: 564.0,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 291.0,
                          height: 548.0,
                          color: AppColors.white,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: 291.0,
                                height: 65.0,
                                color: AppColors.white,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 75.0,
                                      height: 65.0,
                                      color: AppColors.white,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            // '$reviewRate',
                                            reviewRate.toStringAsFixed(1),
                                            style: AppText.title_44_7.copyWith(
                                              color: AppColors.spaceCadet,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 24.0,
                                    ),
                                    Container(
                                      width: 192.0,
                                      height: 62.0,
                                      color: AppColors.white,
                                      padding: const EdgeInsets.all(0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: List.generate(
                                              5,
                                              (_) => const Icon(
                                                Icons.star,
                                                color: AppColors.lightOrange,
                                                size: 32,
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                '$noOfReviews ${AppString.reviews}',
                                                // '329 Reviews',
                                                style:
                                                    AppText.title_16_4.copyWith(
                                                  color: AppColors.ceruleanBlue,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Container(
                                width: 290.0,
                                height: 62.0,
                                color: AppColors.antiflashWhite,
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: Text(
                                    courseReviewDescription,
                                    style: AppText.title_14_5.copyWith(
                                      color: AppColors.bodyText,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16.0),
                              Container(
                                width: 270.0,
                                height: 295.0,
                                color: AppColors.white,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppString.ratingChart,
                                      style: AppText.title_20_7.copyWith(
                                        color: AppColors.spaceCadet,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Container(
                                      width: 270.0,
                                      height: 244.0,
                                      color: AppColors.white,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          for (var item in [
                                            {
                                              'title': 'Content Relevance',
                                              'currentStep': 5
                                            },
                                            {
                                              'title': 'Course Materials',
                                              'currentStep': 5
                                            },
                                            {
                                              'title': 'Instructor Knowledge',
                                              'currentStep': 4
                                            },
                                            {
                                              'title': 'Course Delivery',
                                              'currentStep': 3
                                            },
                                            {
                                              'title': 'Overall Experience',
                                              'currentStep': 5
                                            },
                                          ])
                                            GestureDetector(
                                              onTap: () {
                                                // Add your logic to handle clicking the "Add Review" button
                                                // and passing the title and current step to the next screen.
                                              },
                                              child: Row(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const SizedBox(
                                                        height: 8.0,
                                                      ),
                                                      Text(
                                                        item['title']
                                                            .toString(),
                                                        style: AppText
                                                            .title_16_5
                                                            .copyWith(
                                                          color: AppColors
                                                              .spaceCadet,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 8.0,
                                                      ),
                                                      Container(
                                                        width: 270.0,
                                                        height: 6.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                              color: AppColors
                                                                  .white),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.0),
                                                        ),
                                                        child:
                                                            StepProgressIndicator(
                                                          totalSteps: 5,
                                                          currentStep: item[
                                                                  'currentStep']
                                                              as int,
                                                          selectedColor:
                                                              AppColors.blue,
                                                          unselectedColor:
                                                              AppColors
                                                                  .linkWater,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 290.0,
                                height: 46.0,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Handle button press
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.blue,
                                  ),
                                  child: Text(
                                    // 'Add a Review',
                                    AppString.addAReview,
                                    style: AppText.title_16_5.copyWith(
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 25.0),

                // Second Column
                Container(
                  width: 838.0,
                  height: 840.0,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(
                        10.0), // Adjust the radius as needed
                  ),
                  padding: const EdgeInsets.fromLTRB(16, 10, 0, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          AppString.reviews,
                          style: AppText.title_24_7.copyWith(
                            color: AppColors.spaceCadet,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              width: 153.0,
                              height: 22.0,
                              color: AppColors.white,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ' ($noOfReviews ${AppString.reviews})',
                                    style: AppText.title_14_4.copyWith(
                                      // color: AppColors.midnightExpress,
                                      color: AppColors.spaceCadet,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: Container(
                              width: 119.0,
                              height: 22.0,
                              color: AppColors.white,
                              padding: const EdgeInsets.only(right: 16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    AppString.mostRecent,
                                    style: AppText.title_16_4.copyWith(
                                      color: AppColors.stormGrey,
                                    ),
                                  ),
                                  const SizedBox(width: 4.0),
                                  Image.asset(
                                      // 'assets/icons/dropdown.png',
                                      AppImages.dropdown,
                                      width: 20.0,
                                      height: 20.0),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Container(
                        width: 877.0,
                        height: 655.0,
                        color: AppColors.white,
                        child: ListView.builder(
                          itemCount: courseReviewSampleData.length,
                          itemBuilder: (BuildContext context, int index) {
                            var review = courseReviewSampleData[index];
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.start,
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
