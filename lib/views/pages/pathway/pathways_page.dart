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
        PathwaysResponsive;

class PathwaysPage extends StatelessWidget {
  final void Function(int, String?) onTapped;

  const PathwaysPage({super.key, required this.onTapped});

  @override
  Widget build(BuildContext context) {
    final double learningPathCardchildAspectRatio =
        PathwaysResponsive().getLearningPathCardChildAspectRatio(context);
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: SizedBox(
        child: Builder(
          builder: (context) {
            final learningPathProvider =
                Provider.of<LearningPathProvider>(context);
            final ScrollController scrollController = ScrollController();

            return AppFutureBuilder(
              fetchData: () => learningPathProvider.fetchLearningPathData(),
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
                              crossAxisCount: AppResponsive.isMobile(context)
                                  ? 1
                                  : 4, // Number of columns in the grid
                              crossAxisSpacing: 10.0, // Space between columns
                              mainAxisSpacing: 10.0, // Space between rows
                              childAspectRatio:
                                  learningPathCardchildAspectRatio, // Aspect ratio of each item
                            ),
                            itemCount:
                                learningPathProvider.learningPaths.length,
                            itemBuilder: (context, index) {
                              final learningPath =
                                  learningPathProvider.learningPaths[index];
                              final int courseId = learningPath.id;
                              final String fullName = learningPath.name;
                              // final enrolDueDate = enrol.deadline;
                              // final deadline = AppDateTimeFormats
                              //     .formatTimestampToReadableDate(enrolDueDate);
                              // final durationToEnd = DateTime.parse(deadline)
                              //     .difference(DateTime.now());
                              // final String imageUrl =
                              //     enrol.overviewfiles.isNotEmpty
                              //         ? enrol.overviewfiles[0].fileurl
                              //         : AppImages.banner;

                              return LearningPathWidget(
                                imageUrl: AppImages.banner,
                                title: fullName,
                                durationToEnd: learningPath.duration,
                                onTapped: () => onTapped(courseId, fullName),
                                completedMilestones: 4,
                                totalMilestones: 5,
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
      ),
    );
  }
}
