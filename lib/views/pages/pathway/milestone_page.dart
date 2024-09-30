import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppString,
        AppText,
        LearningPathProvider,
        ProgressCircularPercentIndicator,
        TitleName;
import 'package:provider/provider.dart';

class MilestonePage extends StatelessWidget {
  final int filterId; // Pass this ID to filter learning paths

  const MilestonePage({
    super.key,
    required this.filterId, // Require this ID
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        child: Builder(
          builder: (context) {
            final learningPathProvider =
                Provider.of<LearningPathProvider>(context);

            return AppFutureBuilder(
              fetchData: () => learningPathProvider.fetchLearningPathData(),
              successBuilder: () {
                // Filter the learning paths by the provided ID
                final filteredLearningPaths = learningPathProvider.learningPaths
                    .where((learningPath) => learningPath.id == filterId)
                    .toList();

                if (filteredLearningPaths.isNotEmpty) {
                  return ListView.builder(
                    itemCount: filteredLearningPaths.length,
                    itemBuilder: (context, index) {
                      final learningPath = filteredLearningPaths[index];

                      if (learningPath.stepDetails != null &&
                          learningPath.stepDetails!.isNotEmpty) {
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            // color: Colors.white,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text(completedMilestonesCount.toString()),
                              Row(
                                children: [
                                  const SizedBox(width: 16.0),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            TitleName(
                                              title: learningPath.name,
                                              fontStyle: AppText.title_30_7,
                                            ),
                                            if (learningPath.enrolMethod == 1)
                                              ElevatedButton(
                                                onPressed: () {},
                                                style: TextButton.styleFrom(
                                                  backgroundColor:
                                                      AppColors.mediumRedViolet,
                                                  elevation: 2,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100),
                                                  ),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 10),
                                                      child: Text(
                                                        AppString.enrollNow,
                                                        style: AppText
                                                            .title_16_5
                                                            .copyWith(
                                                          color:
                                                              AppColors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          color: AppColors.whiteSmoke,
                                          width: double.infinity,
                                          height: 150,
                                          child: Text(
                                            learningPath.description,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              // if (learningPath.stepDetails != null &&
                              //     learningPath.stepDetails!.isNotEmpty)
                              Container(
                                margin: const EdgeInsets.only(
                                  top: 40,
                                ),
                                // color: AppColors.red,
                                width: double.infinity,
                                height: 560,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: learningPath.stepDetails!.length,
                                  itemBuilder: (context, index) {
                                    final step =
                                        learningPath.stepDetails![index];
                                    // Variable to keep track of milestones with 100% completion
                                    int completedMilestonesCount = 0;
                                    // Calculate total courses and completed courses for each milestone
                                    final totalCourses =
                                        step.courseDetails.length;
                                    final completedCourses = step.courseDetails!
                                        .where(
                                            (course) => course.completed == 1)
                                        .length;

                                    // Calculate milestone percentage
                                    double milestonePercentage =
                                        totalCourses > 0
                                            ? completedCourses / totalCourses
                                            : 0; // Handle division by zero

                                    // Check if the milestone is 100% complete
                                    if (milestonePercentage == 0) {
                                      completedMilestonesCount++;
                                    }

                                    return Container(
                                      width: 300,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal:
                                              20), // Space between milestones

                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                              completedMilestonesCount
                                                  .toString(),
                                              style: AppText.title_16_5),
                                          Text(step.stepName,
                                              style: AppText.title_16_5),
                                          const SizedBox(
                                            height: 4.0,
                                          ),
                                          if (step.courseDetails != null &&
                                              step.courseDetails!.isNotEmpty)
                                            ProgressCircularPercentIndicator(
                                              radius: 30,
                                              lineWidth: 5,
                                              percent: milestonePercentage,
                                              progressColor:
                                                  milestonePercentage == 1
                                                      ? AppColors.green
                                                      : milestonePercentage == 0
                                                          ? AppColors.grey
                                                          : AppColors
                                                              .darkOrchid,
                                              backgroundColor:
                                                  milestonePercentage == 1
                                                      ? AppColors.green
                                                      : milestonePercentage == 0
                                                          ? AppColors.grey
                                                          : AppColors
                                                              .transparent,
                                              centerContainerHeight: 45,
                                              centerContainerWidth: 45,
                                              centerContainerColor:
                                                  milestonePercentage == 1
                                                      ? AppColors.green
                                                      : milestonePercentage == 0
                                                          ? AppColors.grey
                                                          : AppColors.blue,
                                              centerChild: Text(
                                                '${(milestonePercentage * 100).toStringAsFixed(0)}%',
                                                style:
                                                    AppText.title_11_3.copyWith(
                                                  color: milestonePercentage ==
                                                          1
                                                      ? AppColors.black
                                                      : milestonePercentage == 0
                                                          ? AppColors.black
                                                          : AppColors.white,
                                                ),
                                              ),
                                            ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 10,
                                            ),
                                            width: 250,
                                            height: 400,
                                            decoration: BoxDecoration(
                                              // color: AppColors.red,
                                              border: Border.all(
                                                  color: AppColors.black),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Column(
                                              children: [
                                                Container(
                                                  width: double.infinity,
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  decoration:
                                                      const BoxDecoration(
                                                    border: Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              AppColors.black),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topLeft:
                                                          Radius.circular(10),
                                                      topRight:
                                                          Radius.circular(10),
                                                    ),
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        ' ${AppString.step} ${index + 1}',
                                                        style:
                                                            AppText.title_18_7,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: 290,
                                                  child: Scrollbar(
                                                    thickness: .1,
                                                    thumbVisibility: false,
                                                    child:
                                                        SingleChildScrollView(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: step
                                                            .courseDetails!
                                                            .map<Widget>(
                                                                (course) {
                                                          return Column(
                                                            children: [
                                                              Padding(
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    vertical:
                                                                        5.0,
                                                                    horizontal:
                                                                        5),
                                                                child: Row(
                                                                  children: [
                                                                    Container(
                                                                      width: 20,
                                                                      height:
                                                                          20,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        color: course.completed ==
                                                                                1
                                                                            ? AppColors.green
                                                                            : AppColors.transparent,
                                                                        border:
                                                                            Border.all(
                                                                          color: course.completed == 1
                                                                              ? AppColors.green
                                                                              : AppColors.grey,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .check,
                                                                        color: course.completed ==
                                                                                1
                                                                            ? AppColors.white
                                                                            : AppColors.black,
                                                                        size:
                                                                            12,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        width:
                                                                            10),
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        "${course.courseName}",
                                                                        style: AppText
                                                                            .title_14_7,
                                                                        maxLines:
                                                                            2,
                                                                        overflow:
                                                                            TextOverflow.ellipsis,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        }).toList(),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: double.infinity,
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  decoration:
                                                      const BoxDecoration(
                                                    border: Border(
                                                      top: BorderSide(
                                                          color:
                                                              AppColors.black),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      bottomLeft:
                                                          Radius.circular(10),
                                                      bottomRight:
                                                          Radius.circular(10),
                                                    ),
                                                  ),
                                                  child: const Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        AppString
                                                            .coursesCompletion,
                                                        style:
                                                            AppText.title_14_7,
                                                      ),
                                                      SizedBox(height: 5),
                                                      Text(
                                                        '07 ${AppString.days}',
                                                        style:
                                                            AppText.title_14_7,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      return null;
                    },
                  );
                } else {
                  return const Center(
                    child: Text(AppString.noDataAvailable),
                  );
                }
              },
              errorBuilder: (error) => Text('Error: $error'),
            );
          },
        ),
      ),
    );
  }
}
