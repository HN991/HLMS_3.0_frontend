import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        AppString,
        AppText,
        LearningPathProvider,
        LearningPathWidget,
        MilestonePage,
        PathwaysResponsive,
        StepDetails;

class PathwaysPage extends StatefulWidget {
  const PathwaysPage({super.key});

  @override
  State<PathwaysPage> createState() => _PathwaysPageState();
}

class _PathwaysPageState extends State<PathwaysPage> {
  bool showSecondWindow = false;
  int? courseId;
  String? fullName;
  void toggleShowSecondWindow(int courseId) {
    setState(() {
      showSecondWindow = !showSecondWindow;
      this.courseId = courseId;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double learningPathCardchildAspectRatio =
        PathwaysResponsive().getLearningPathCardChildAspectRatio(context);
    final double getLearningPathimageHeight =
        PathwaysResponsive().getLearningPathimageHeight(context);
    final TextStyle learningPathContinueTextStyle =
        PathwaysResponsive().getLearningPathContinueTextStyle(context);
    final TextStyle learningPathTimeRemainingStyle =
        PathwaysResponsive().getLearningPathTimeRemainingStyle(context);
    final TextStyle learningPathrePassTextStyle =
        PathwaysResponsive().getLearningPathRePassTextStyle(context);
    final TextStyle learningPathCompletedTextStyle =
        PathwaysResponsive().getLearningPathCompletedTextStyle(context);
    final int learningPathcolumnCount =
        PathwaysResponsive().getLearningPathcolumnCount(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: !showSecondWindow
          ? SizedBox(
              child: Builder(
                builder: (context) {
                  final learningPathProvider =
                      Provider.of<LearningPathProvider>(context);
                  final ScrollController scrollController = ScrollController();
                  final double getLearningPathProgressWidth =
                      PathwaysResponsive()
                          .getLearningPathProgressWidth(context);
                  final double getLearningPathContainerWidth =
                      PathwaysResponsive()
                          .getLearningPathContainerWidth(context);

                  return AppFutureBuilder(
                    fetchData: () =>
                        learningPathProvider.fetchLearningPathData(),
                    successBuilder: () {
                      final filteredLearningPaths = learningPathProvider
                          .learningPaths
                          .where((learningPath) => learningPath.status == 1)
                          .toList();

                      if (filteredLearningPaths.isNotEmpty) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                AppString.learningPath,
                                style: AppText.title_24_7,
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onHorizontalDragUpdate: (details) {
                                  scrollController.jumpTo(
                                    scrollController.offset - details.delta.dx,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GridView.builder(
                                    itemCount: filteredLearningPaths.length,
                                    itemBuilder: (context, index) {
                                      final learningPath =
                                          filteredLearningPaths[index];

                                      final int courseId = learningPath.id;
                                      final String fullName = learningPath.name;
                                      final String imageUrl = learningPath
                                              .img.isNotEmpty
                                          ? learningPath.img
                                          : 'https://i.postimg.cc/fRS1vxCX/learningpath-default.png';
                                      final stepDetails =
                                          learningPath.stepDetails != null
                                              ? List<StepDetails>.from(
                                                  learningPath.stepDetails!)
                                              : <StepDetails>[];

                                      final completedMilestones =
                                          completedMilestonesCount(stepDetails);

                                      final totalMilestones =
                                          stepDetails.length;

                                      return LearningPathWidget(
                                        learningPathimageHeight:
                                            getLearningPathimageHeight,
                                        courseId: courseId,
                                        imageUrl: imageUrl,
                                        title: fullName,
                                        durationToEnd: learningPath.duration,
                                        onTapped: (int courseId) {
                                          toggleShowSecondWindow(courseId);
                                        },
                                        completedMilestones:
                                            completedMilestones,
                                        totalMilestones: totalMilestones,
                                        leanningpathProgressBarWidth:
                                            getLearningPathProgressWidth,
                                        learningPathContainerWidth:
                                            getLearningPathContainerWidth,
                                        learningPathContinueTextStyle:
                                            learningPathContinueTextStyle,
                                        learningPathTimeRemainingStyle:
                                            learningPathTimeRemainingStyle,
                                        learningPathrePassTextStyle:
                                            learningPathrePassTextStyle,
                                        learningPathCompletedTextStyle:
                                            learningPathCompletedTextStyle,
                                      );
                                    },
                                    controller: scrollController,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount:
                                          learningPathcolumnCount, // Number of columns in the grid
                                      crossAxisSpacing:
                                          10.0, // Space between columns
                                      mainAxisSpacing:
                                          10.0, // Space between rows
                                      childAspectRatio:
                                          learningPathCardchildAspectRatio, // Aspect ratio of each item
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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
            )
          : MilestonePage(
              filterId: courseId!,
            ),
    );
  }
}

int completedMilestonesCount(List<StepDetails> stepDetails) {
  int completedMilestones = 0;

  for (final step in stepDetails) {
    final totalCourses = step.courseDetails?.length ?? 0;
    final completedCourses =
        step.courseDetails?.where((course) => course.completed == 1).length ??
            0;

    // If all courses in the step are completed, consider the step (milestone) completed
    if (totalCourses > 0 && completedCourses == totalCourses) {
      completedMilestones++;
    }
  }

  return completedMilestones;
}
