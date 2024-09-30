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
        PathwaysResponsive;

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
                                    mainAxisSpacing: 10.0, // Space between rows
                                    childAspectRatio:
                                        learningPathCardchildAspectRatio, // Aspect ratio of each item
                                  ),
                                  itemCount:
                                      learningPathProvider.learningPaths.length,
                                  itemBuilder: (context, index) {
                                    final learningPath = learningPathProvider
                                        .learningPaths[index];

                                    final int courseId = learningPath.id;
                                    final String fullName = learningPath.name;
                                    final String imageUrl =
                                        learningPath.img.isNotEmpty
                                            ? learningPath.img
                                            : AppImages.learningpathDefault;

                                    return LearningPathWidget(
                                      courseId: courseId,
                                      imageUrl: imageUrl,
                                      title: fullName,
                                      durationToEnd: learningPath.duration,
                                      onTapped: (int courseId) {
                                        toggleShowSecondWindow(courseId);
                                      },
                                      completedMilestones: 1,
                                      totalMilestones: 2,
                                    );
                                  },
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
