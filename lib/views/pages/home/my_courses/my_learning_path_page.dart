import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppProviders,
        AppString,
        HomeResponsive,
        LearningPathProvider,
        LearningPathWidget,
        StepDetails;

class MyLearningPathPage extends StatefulWidget {
  final void Function(int, String?) onTapped;

  const MyLearningPathPage({super.key, required this.onTapped});

  @override
  State<MyLearningPathPage> createState() => _MyLearningPathPageState();
}

class _MyLearningPathPageState extends State<MyLearningPathPage> {
  @override
  Widget build(BuildContext context) {
    final double learningPathContainerWidth =
        HomeResponsive().learningPathContainerWidth(context);

    final TextStyle learningPathContinueTextStyle =
        HomeResponsive().getLearningPathContinueTextStyle(context);
    final TextStyle learningPathTimeRemainingStyle =
        HomeResponsive().getLearningPathTimeRemainingStyle(context);
    final TextStyle learningPathrePassTextStyle =
        HomeResponsive().getLearningPathRePassTextStyle(context);
    final TextStyle learningPathCompletedTextStyle =
        HomeResponsive().getLearningPathCompletedTextStyle(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        height: 365,
        child: Builder(
          builder: (context) {
            final learningPathProvider =
                Provider.of<LearningPathProvider>(context);
            final ScrollController scrollController = ScrollController();
            // print(courseProvider.courses);
            final double leanningpathProgressBarWidth =
                HomeResponsive().leanningpathProgressBarWidth(context);
            return AppFutureBuilder(
              fetchData: () => learningPathProvider.fetchLearningPathData(),
              successBuilder: () {
                if (learningPathProvider.learningPaths.isNotEmpty) {
                  return GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      scrollController.jumpTo(
                        scrollController.offset - details.delta.dx,
                      );
                    },
                    child: ListView.builder(
                      controller: scrollController,
                      scrollDirection: Axis.horizontal,
                      itemCount: learningPathProvider.learningPaths.length,
                      itemBuilder: (context, index) {
                        final learningPath =
                            learningPathProvider.learningPaths[index];
                        final int courseId = learningPath.id;
                        final String fullName = learningPath.name;
                        final String imageUrl = learningPath.img.isNotEmpty
                            ? learningPath.img
                            : 'https://i.postimg.cc/fRS1vxCX/learningpath-default.png';

                        final stepDetails = learningPath.stepDetails != null
                            ? List<StepDetails>.from(learningPath.stepDetails!)
                            : <StepDetails>[];

                        final completedMilestones =
                            completedMilestonesCount(stepDetails);

                        final totalMilestones = stepDetails.length;

                        return LearningPathWidget(
                          courseId: courseId,
                          imageUrl: imageUrl,
                          title: fullName,
                          durationToEnd: learningPath.duration,
                          onTapped: (int courseId) {},
                          completedMilestones: completedMilestones,
                          totalMilestones: totalMilestones,
                          leanningpathProgressBarWidth:
                              leanningpathProgressBarWidth,
                          learningPathContainerWidth:
                              learningPathContainerWidth,
                          learningPathContinueTextStyle:
                              learningPathContinueTextStyle,
                          learningPathTimeRemainingStyle:
                              learningPathTimeRemainingStyle,
                          learningPathrePassTextStyle:
                              learningPathrePassTextStyle,
                          learningPathCompletedTextStyle:
                              learningPathCompletedTextStyle,
                          learningPathimageHeight: 150,
                        );
                      },
                    ),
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
