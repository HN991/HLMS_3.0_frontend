import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        ActivityPdf,
        ActivityQuizMainPage,
        ActivityVideo,
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppResponsive,
        CompletionApi,
        CompletionProvider,
        ContentTheory,
        ContentViewHeader;

class ContentViewSectionPage extends StatefulWidget {
  final int courseId;
  final String? fullName;
  final int moduleId;
  final int activityId;
  final String? activityName;
  final String? activityDescription;
  final String? activityIdentification;
  final String? activityMimetype;
  final String? activityUrl;

  const ContentViewSectionPage({
    super.key,
    required this.courseId,
    this.fullName,
    required this.moduleId,
    required this.activityId,
    this.activityName,
    this.activityDescription,
    this.activityIdentification,
    this.activityMimetype,
    this.activityUrl,
  });

  @override
  State<ContentViewSectionPage> createState() => _ContentViewSectionPageState();
}

class _ContentViewSectionPageState extends State<ContentViewSectionPage> {
  bool loadActivityWindow = true;

  void toggleLoadActivityWindow() {
    setState(() {
      loadActivityWindow = !loadActivityWindow;
    });
  }

  @override
  Widget build(BuildContext context) {
    // print('course: ${widget.courseId}');
    // print('Module ID: ${widget.moduleId}, Activity ID: ${widget.activityId}');
    // print('Activity Identification: ${widget.activityIdentification}');
    // print('Activity mimetype: ${widget.activityMimetype}');

    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Expanded(
        flex: 3,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: AppResponsive.isDesktop(context)
                ? const EdgeInsets.all(16)
                : const EdgeInsets.all(0),
            decoration: BoxDecoration(
              border: Border.all(
                width: 2,
                color: AppColors.white,
              ),
              borderRadius: BorderRadius.circular(20),
              color: AppColors.white,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ContentViewHeader(
                  activityName: widget.activityName ?? 'Activity',
                ),

                // Activity Types
                // 1- Video
                if (widget.activityIdentification == 'resource' &&
                    widget.activityMimetype == 'video/mp4')
                  Builder(
                    builder: (context) {
                      final completionProvider =
                          Provider.of<CompletionProvider>(context,
                              listen: false);
                      return AppFutureBuilder(
                        fetchData: () async {},
                        successBuilder: () {
                          return Container(
                            height:
                                AppResponsive.isDesktop(context) ? 500 : 200,
                            color: AppColors.white,
                            child: ActivityVideo(
                              videoURL: widget.activityUrl ?? '',
                              videoProgress: (double progress) {
                                if (progress == 1) {
                                  fetchData(completionProvider);
                                }
                              },
                            ),
                          );
                        },
                        errorBuilder: (error) => Text('Error: $error'),
                        loadingIndicatorHeight:
                            AppResponsive.isDesktop(context) ? 500 : 200,
                      );
                    },
                  )

                // 2- Pdf
                else if (widget.activityIdentification == 'resource' &&
                    widget.activityMimetype == 'application/pdf')
                  Builder(
                    builder: (context) {
                      final completionProvider =
                          Provider.of<CompletionProvider>(context,
                              listen: false);
                      return AppFutureBuilder(
                        fetchData: () async {
                          await completionProvider.fetchCompletionData(
                              cmid: widget.activityId,
                              api: CompletionApi
                                  .coreCompletionOverrideActivityCompletionStatus,
                              forceFetch: true);
                        },
                        successBuilder: () {
                          return Container(
                            height:
                                AppResponsive.isDesktop(context) ? 630 : 200,
                            color: AppColors.white,
                            child:
                                ActivityPdf(pdfURL: widget.activityUrl ?? ''),
                          );
                        },
                        errorBuilder: (error) => Text('Error: $error'),
                        loadingIndicatorHeight:
                            AppResponsive.isDesktop(context) ? 630 : 200,
                      );
                    },
                  )

                // 3- URL
                else if (widget.activityIdentification == 'url')
                  Container(
                    height: AppResponsive.isDesktop(context) ? 400 : 200,
                    color: AppColors.celadonGreen,
                  )

                // 4- Quiz
                else if (widget.activityIdentification == 'quiz')
                  Container(
                    height: AppResponsive.isDesktop(context) ? 635 : 200,
                    width: double.infinity,
                    color: AppColors.backgroundGrey,
                    child: Padding(
                      padding:
                          const EdgeInsets.fromLTRB(10.0, 20.0, 10.0, 15.0),
                      child: ActivityQuizMainPage(
                        courseId: widget.courseId,
                        activityId: widget.activityId,
                      ),
                    ),
                  )

                // 5- All other activity types
                else
                  Container(
                    height: AppResponsive.isDesktop(context) ? 400 : 200,
                    color: AppColors.backgroundGrey,
                  ),

                //theory
                if (!AppResponsive.isMobile(context))
                  ContentTheory(
                      activityDescription: widget.activityDescription ??
                          'No description available'), // Not added to the appstring for the moment
                //mobile view
                if (AppResponsive.isMobile(context))
                  Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      ContentTheory(
                          activityDescription: widget.activityDescription ??
                              'No description available'), // Not added to the appstring for the moment
                    ],
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> fetchData(CompletionProvider completionProvider) async {
    await completionProvider.fetchCompletionData(
      cmid: widget.activityId,
      api: CompletionApi.coreCompletionOverrideActivityCompletionStatus,
      forceFetch: true,
    );
  }
}
