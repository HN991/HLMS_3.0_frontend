import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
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
                      if (learningPathProvider.learningPaths.isNotEmpty) {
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
                                    controller: scrollController,
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: AppResponsive.isMobile(
                                              context)
                                          ? 1
                                          : 4, // Number of columns in the grid
                                      crossAxisSpacing:
                                          10.0, // Space between columns
                                      mainAxisSpacing:
                                          10.0, // Space between rows
                                      childAspectRatio:
                                          learningPathCardchildAspectRatio, // Aspect ratio of each item
                                    ),
                                    itemCount: learningPathProvider
                                        .learningPaths.length,
                                    itemBuilder: (context, index) {
                                      final learningPath = learningPathProvider
                                          .learningPaths[index];

                                      final int courseId = learningPath.id;
                                      final String fullName = learningPath.name;
                                      final String imageUrl =
                                          learningPath.img.isNotEmpty
                                              ? learningPath.img
                                              : AppImages.learningpathDefault;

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
                                      );
                                    },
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
