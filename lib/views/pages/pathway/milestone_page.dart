import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppString,
        AppText,
        CoursesPage,
        LearningPathProvider,
        ProgressCircularPercentIndicator,
        StepDetails,
        TitleName;
import 'package:provider/provider.dart';

class MilestonePage extends StatefulWidget {
  final int filterId; // Pass this ID to filter learning paths

  const MilestonePage({
    super.key,
    required this.filterId, // Require this ID
  });

  @override
  State<MilestonePage> createState() => _MilestonePageState();
}

class _MilestonePageState extends State<MilestonePage> {
  bool showSecondWindow = false;
  int? courseId;
  String? fullName;
  void toggleShowSecondWindow(int courseId, String? fullName) {
    setState(() {
      showSecondWindow = !showSecondWindow;
      this.courseId = courseId;
      this.fullName = fullName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        child: !showSecondWindow
            ? Builder(
                builder: (context) {
                  final learningPathProvider =
                      Provider.of<LearningPathProvider>(context);

                  return AppFutureBuilder(
                    fetchData: () =>
                        learningPathProvider.fetchLearningPathData(),
                    successBuilder: () {
                      // Filter the learning paths by the provided ID
                      final filteredLearningPaths = learningPathProvider
                          .learningPaths
                          .where((learningPath) =>
                              learningPath.id == widget.filterId)
                          .toList();

                      if (filteredLearningPaths.isNotEmpty) {
                        return ListView.builder(
                          itemCount: filteredLearningPaths.length,
                          itemBuilder: (context, index) {
                            final learningPath = filteredLearningPaths[index];
                            final learningPathId = learningPath.id;

                            if (learningPath.stepDetails != null &&
                                learningPath.stepDetails!.isNotEmpty) {
                              final stepDetails =
                                  learningPath.stepDetails != null
                                      ? List<StepDetails>.from(
                                          learningPath.stepDetails!)
                                      : <StepDetails>[];
                              final isEnrolledLearningPathCourse =
                                  enrolledLearningPathCourse(stepDetails);
                              return Container(
                                // margin:
                                //     const EdgeInsets.symmetric(vertical: 8.0),
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  // color: Colors.red,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        // const SizedBox(width: 16.0),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  TitleName(
                                                    title: learningPath.name,
                                                    fontStyle:
                                                        AppText.title_30_7,
                                                  ),
                                                  //'1' => 'Open Access', '0' => 'On Assignment only
                                                  if (learningPath
                                                              .enrolMethod ==
                                                          1 &&
                                                      isEnrolledLearningPathCourse ==
                                                          false)
                                                    SizedBox(
                                                      height: 50,
                                                      width: 250,
                                                      child: ElevatedButton(
                                                        onPressed: () async {
                                                          // Show confirmation dialog
                                                          bool? confirm =
                                                              await showDialog<
                                                                  bool>(
                                                            context: context,
                                                            builder:
                                                                (BuildContext
                                                                    context) {
                                                              return AlertDialog(
                                                                title: const Text(
                                                                    AppString
                                                                        .confirmEnrollment),
                                                                content: const Text(
                                                                    AppString
                                                                        .areYouSureYouWantToEnrollInThisLearningPath),
                                                                actions: <Widget>[
                                                                  TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .pop(
                                                                              false); // Dismiss dialog, return false
                                                                    },
                                                                    child: const Text(
                                                                        AppString
                                                                            .cancel),
                                                                  ),
                                                                  TextButton(
                                                                    onPressed:
                                                                        () {
                                                                      Navigator.of(
                                                                              context)
                                                                          .pop(
                                                                              true); // Confirm, return true
                                                                    },
                                                                    child: const Text(
                                                                        AppString
                                                                            .confirm),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );

                                                          if (confirm == true) {
                                                            // Proceed with enrollment
                                                            await _learningPathEnrolledData(
                                                                // ignore: use_build_context_synchronously
                                                                context,
                                                                learningPathId);

                                                            // After enrollment, refresh the page
                                                            // setState(() {
                                                            //   isEnrolledLearningPathCourse =
                                                            //       true; // Update the state to hide button
                                                            // });
                                                          }
                                                        },
                                                        style: TextButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                              AppColors
                                                                  .chromeYellow,
                                                          elevation: 2,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        100),
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              AppString
                                                                  .enrollInToLearningPath,
                                                              style: AppText
                                                                  .title_16_5
                                                                  .copyWith(
                                                                color: AppColors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    )
                                                ],
                                              ),
                                              const SizedBox(height: 10),
                                              Container(
                                                color: AppColors.whiteSmoke,
                                                width: double.infinity,
                                                height: 150,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    learningPath.description,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    // checked learningpath is enrolled or not
                                    //if not milestone is disable
                                    AbsorbPointer(
                                      absorbing:
                                          isEnrolledLearningPathCourse == false,
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                          top: 40,
                                        ),
                                        // color: AppColors.red,
                                        width: double.infinity,
                                        height: 560,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemCount:
                                              learningPath.stepDetails!.length,
                                          itemBuilder: (context, index) {
                                            final step = learningPath
                                                .stepDetails![index];

                                            // Calculate total courses and completed courses for each milestone
                                            final totalCourses =
                                                step.courseDetails.length;
                                            final completedCourses = step
                                                .courseDetails!
                                                .where((course) =>
                                                    course.completed == 1)
                                                .length;
                                            // Calculate milestone percentage
                                            double milestonePercentage =
                                                totalCourses > 0
                                                    ? completedCourses /
                                                        totalCourses
                                                    : 0; // Handle division by zero
                                            // Check if the previous milestone is completed (except for the first milestone)
                                            bool isPreviousMilestoneCompleted =
                                                index == 0 ||
                                                    (learningPath
                                                            .stepDetails![
                                                                index - 1]
                                                            .courseDetails!
                                                            .where((course) =>
                                                                course
                                                                    .completed ==
                                                                1)
                                                            .length ==
                                                        learningPath
                                                            .stepDetails![
                                                                index - 1]
                                                            .courseDetails!
                                                            .length);
                                            return Container(
                                              width: 300,
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 20,
                                              ), // Space between milestones

                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(step.stepName,
                                                      style:
                                                          AppText.title_16_5),
                                                  const SizedBox(
                                                    height: 4.0,
                                                  ),
                                                  if (step.courseDetails !=
                                                          null &&
                                                      step.courseDetails!
                                                          .isNotEmpty)
                                                    ProgressCircularPercentIndicator(
                                                      radius: 30,
                                                      lineWidth: 5,
                                                      percent:
                                                          milestonePercentage,
                                                      progressColor:
                                                          milestonePercentage ==
                                                                  1
                                                              ? AppColors.green
                                                              : milestonePercentage ==
                                                                      0
                                                                  ? AppColors
                                                                      .grey
                                                                  : AppColors
                                                                      .darkOrchid,
                                                      backgroundColor:
                                                          milestonePercentage ==
                                                                  1
                                                              ? AppColors.green
                                                              : milestonePercentage ==
                                                                      0
                                                                  ? AppColors
                                                                      .grey
                                                                  : AppColors
                                                                      .transparent,
                                                      centerContainerHeight: 45,
                                                      centerContainerWidth: 45,
                                                      centerContainerColor:
                                                          milestonePercentage ==
                                                                  1
                                                              ? AppColors.green
                                                              : milestonePercentage ==
                                                                      0
                                                                  ? AppColors
                                                                      .grey
                                                                  : AppColors
                                                                      .blue,
                                                      centerChild: Text(
                                                        '${(milestonePercentage * 100).toStringAsFixed(0)}%',
                                                        style: AppText
                                                            .title_11_3
                                                            .copyWith(
                                                          color: milestonePercentage ==
                                                                  1
                                                              ? AppColors.black
                                                              : milestonePercentage ==
                                                                      0
                                                                  ? AppColors
                                                                      .black
                                                                  : AppColors
                                                                      .white,
                                                        ),
                                                      ),
                                                    ),
                                                  Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                      top: 10,
                                                    ),
                                                    width: 250,
                                                    height: 400,
                                                    decoration: BoxDecoration(
                                                      // color: AppColors.red,
                                                      border: Border.all(
                                                          color:
                                                              AppColors.black),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration:
                                                              const BoxDecoration(
                                                            border: Border(
                                                              bottom: BorderSide(
                                                                  color: AppColors
                                                                      .black),
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(10),
                                                              topRight: Radius
                                                                  .circular(10),
                                                            ),
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Text(
                                                                ' ${AppString.step} ${index + 1} / ${learningPath.stepDetails!.length}',
                                                                style: AppText
                                                                    .title_18_7,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: 290,
                                                          child: Scrollbar(
                                                            thickness: .1,
                                                            thumbVisibility:
                                                                false,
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
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            Container(
                                                                              width: 20,
                                                                              height: 20,
                                                                              decoration: BoxDecoration(
                                                                                shape: BoxShape.circle,
                                                                                color: course.completed == 1 ? AppColors.green : AppColors.transparent,
                                                                                border: Border.all(
                                                                                  color: course.completed == 1 ? AppColors.green : AppColors.grey,
                                                                                  width: 2,
                                                                                ),
                                                                              ),
                                                                              child: Icon(
                                                                                Icons.check,
                                                                                color: course.completed == 1 ? AppColors.white : AppColors.black,
                                                                                size: 12,
                                                                              ),
                                                                            ),
                                                                            const SizedBox(width: 10),
                                                                            Expanded(
                                                                              child: InkWell(
                                                                                onTap: isPreviousMilestoneCompleted
                                                                                    ? () {
                                                                                        toggleShowSecondWindow(int.parse(course.courseId), course.courseName!);
                                                                                      }
                                                                                    : null, // Disable tap if the previous milestone isn't completed
                                                                                // splashColor: AppColors.lightGrey, // Ripple effect color
                                                                                highlightColor: AppColors.red.withOpacity(0.2), // Highlight on click
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                                                                  child: Text(
                                                                                    "${course.courseName}",
                                                                                    style: AppText.title_14_7,
                                                                                    maxLines: 2,
                                                                                    overflow: TextOverflow.ellipsis,
                                                                                  ),
                                                                                ),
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
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration:
                                                              const BoxDecoration(
                                                            border: Border(
                                                              top: BorderSide(
                                                                  color: AppColors
                                                                      .black),
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              bottomLeft: Radius
                                                                  .circular(10),
                                                              bottomRight:
                                                                  Radius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              const Text(
                                                                AppString
                                                                    .coursesCompletion,
                                                                style: AppText
                                                                    .title_14_7,
                                                              ),
                                                              const SizedBox(
                                                                  height: 5),
                                                              Text(
                                                                '${step.duration} ${AppString.days}',
                                                                style: AppText
                                                                    .title_14_7,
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
              )
            : CoursesPage(
                courseId: courseId ?? 0,
                fullName: fullName,
              ),
      ),
    );
  }
}

Future<void> _learningPathEnrolledData(
    BuildContext context, int? pathId) async {
  final learningPathProvider =
      Provider.of<LearningPathProvider>(context, listen: false);

  await learningPathProvider.learningPathEnrolled(forceFetch: true, pathId!);
  // print(pathId);
}

bool enrolledLearningPathCourse(List<StepDetails> stepDetails) {
  bool isEnrolled = false;

  for (final step in stepDetails) {
    final totalCourses = step.courseDetails?.length ?? 0;
    final enrolledCourses =
        step.courseDetails?.where((course) => course.enrolled == 1).length ?? 0;
    if (enrolledCourses == totalCourses) {
      isEnrolled = true;
    }
  }

  return isEnrolled;
}
