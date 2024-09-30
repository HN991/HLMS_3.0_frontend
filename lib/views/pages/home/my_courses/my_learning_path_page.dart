import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppString,
        LearningPathProvider,
        LearningPathWidget;

class MyLearningPathPage extends StatefulWidget {
  final void Function(int, String?) onTapped;

  const MyLearningPathPage({super.key, required this.onTapped});

  @override
  State<MyLearningPathPage> createState() => _MyLearningPathPageState();
}

class _MyLearningPathPageState extends State<MyLearningPathPage> {
  // int countIncompleteCourses(learningPath) {
  //   // Count courses with completed == 0
  //   return learningPath.stepDetails!.fold<int>(
  //     0,
  //     (previousValue, step) =>
  //         previousValue +
  //         step.courseDetails.where((course) => course.completed == 0).length,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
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
                        final int setCount = learningPath.stepDetails!.length;
                        final String imageUrl = learningPath.img.isNotEmpty
                            ? learningPath.img
                            : AppImages.learningpathDefault;

                        return LearningPathWidget(
                          courseId: courseId,
                          imageUrl: imageUrl,
                          title: fullName,
                          durationToEnd: learningPath.duration,
                          onTapped: (int courseId) {},
                          completedMilestones: setCount - 1,
                          totalMilestones: setCount,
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
