import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppFutureBuilder,
        // AppImages,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        // CalendarTheme,
        CourseCard,
        // DateRange,
        // DateRangePickerWidget,
        GradebookModel,
        GradebookPageResponsive,
        GradebookProvider,
        GroupButton,
        GroupButtonController,
        GroupButtonOptions,
        GroupingType;
        // QuickDateRange,
        // ReportScreen;
import 'package:provider/provider.dart';

class GradebookPage extends StatefulWidget {
  const GradebookPage({super.key});

  @override
  State<GradebookPage> createState() => _GradebookPageState();
}

class _GradebookPageState extends State<GradebookPage> {
  final GroupButtonController _controller =
      GroupButtonController(selectedIndex: 0);
  int _selectedIndex = 0; // Initialize selected index

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);
    final double width =
        GradebookPageResponsive().getGradebookContainerWidth(context);
    final double groupButtonSpacing =
        GradebookPageResponsive().getGroupButtonSpacing(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.antiflashWhite,
        title: Padding(
          padding: EdgeInsets.only(
              top: !isMobileTab ? 20.0 : 0.0, left: !isMobileTab ? 10.0 : 0),
          child: Text(
            AppString.gradebook,
            style: isMobileTab
                ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
                : AppText.title_30_7.copyWith(color: AppColors.spaceCadet),
          ),
        ),
        actions: [
          SizedBox(
            width: isMobileTab ? 115.0 : 210.0,
            height: isMobileTab ? 36.0 : 55.0,
            child: Padding(
              padding: EdgeInsets.only(
                  right: isMobileTab ? 16.0 : 25, top: !isMobileTab ? 12.0 : 0),
              // child: ElevatedButton(
              //   onPressed: () {
              //     if (isMobileTab) {
              //       // Show bottom sheet only for mobile devices
              //       showModalBottomSheet(
              //         context: context,
              //         builder: (BuildContext context) {
              //           return const FractionallySizedBox(
              //             heightFactor: 2.0,
              //             child: SingleChildScrollView(
              //               child: ReportScreen(),
              //             ),
              //           );
              //         },
              //       );
              //     } else {
              //       // Directly navigate to a different widget or display the widget for desktop/tablet
              //       showDialog(
              //         context: context,
              //         builder: (BuildContext context) {
              //           return Dialog(
              //             child: Container(
              //               width: AppCustomResponsive.isTabletLarge(context) ||
              //                       AppCustomResponsive.isTabletMedium(context)
              //                   ? 745
              //                   : 1224,
              //               height: 450,
              //               padding:
              //                   const EdgeInsets.symmetric(horizontal: 16.0),
              //               decoration: BoxDecoration(
              //                 color: AppColors.white,
              //                 borderRadius: BorderRadius.circular(10),
              //               ),
              //               child: Row(
              //                 crossAxisAlignment: CrossAxisAlignment.start,
              //                 mainAxisAlignment: MainAxisAlignment.start,
              //                 children: [
              //                   Padding(
              //                     padding: const EdgeInsets.symmetric(
              //                         vertical: 16.0),
              //                     child: Container(
              //                       width: AppCustomResponsive.isTabletLarge(
              //                                   context) ||
              //                               AppCustomResponsive.isTabletMedium(
              //                                   context)
              //                           ? 190
              //                           : 342,
              //                       height: 400,
              //                       decoration: const BoxDecoration(
              //                         color: AppColors.white,
              //                       ),
              //                       padding: const EdgeInsets.all(8),
              //                       child: Column(
              //                         crossAxisAlignment:
              //                             CrossAxisAlignment.start,
              //                         children: [
              //                           Text(
              //                             AppString.downloadMyCoursesReport,
              //                             style: AppText.title_18_7.copyWith(
              //                               color: AppColors.spaceCadet,
              //                             ),
              //                           ),
              //                           const SizedBox(height: 56),
              //                           Center(
              //                             child: Image.asset(
              //                               AppImages.download,
              //                               color: AppColors.black,
              //                               width: 30,
              //                             ),
              //                           ),
              //                           const SizedBox(height: 56),
              //                           Container(
              //                             width: 364,
              //                             height: AppCustomResponsive
              //                                         .isTabletLarge(context) ||
              //                                     AppCustomResponsive
              //                                         .isTabletMedium(context)
              //                                 ? 116
              //                                 : 81,
              //                             decoration: BoxDecoration(
              //                               color: AppColors.antiflashWhite,
              //                               borderRadius:
              //                                   BorderRadius.circular(4),
              //                             ),
              //                             padding: const EdgeInsets.all(8),
              //                             child: Column(
              //                               crossAxisAlignment:
              //                                   CrossAxisAlignment.start,
              //                               children: [
              //                                 Text(
              //                                   AppString.pleaseNoteYourCourse,
              //                                   style:
              //                                       AppText.title_14_5.copyWith(
              //                                     color: AppColors.bodyText,
              //                                   ),
              //                                 ),
              //                               ],
              //                             ),
              //                           ),
              //                           const SizedBox(height: 16),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                   const SizedBox(
              //                     width: 8,
              //                   ),
              //                   Container(
              //                     height: 600,
              //                     decoration: BoxDecoration(
              //                       border: Border.all(
              //                         color: AppColors.lightGrey,
              //                         width: 1,
              //                       ),
              //                     ),
              //                   ),
              //                   SizedBox(
              //                     width: AppCustomResponsive.isTabletLarge(
              //                                 context) ||
              //                             AppCustomResponsive.isTabletMedium(
              //                                 context)
              //                         ? 0
              //                         : 8,
              //                   ),
              //                   Expanded(
              //                     child: Padding(
              //                       padding: const EdgeInsets.symmetric(
              //                         vertical: 16.0,
              //                       ),
              //                       child: Column(
              //                         children: [
              //                           Align(
              //                             alignment: Alignment.topLeft,
              //                             child: Container(
              //                               width: AppCustomResponsive
              //                                           .isTabletLarge(
              //                                               context) ||
              //                                       AppCustomResponsive
              //                                           .isTabletMedium(context)
              //                                   ? 513
              //                                   : 812,
              //                               height: 350,
              //                               decoration: const BoxDecoration(
              //                                 color: AppColors.white,
              //                               ),
              //                               child: DateRangePickerWidget(
              //                                 doubleMonth: AppCustomResponsive
              //                                             .isTabletLarge(
              //                                                 context) ||
              //                                         AppCustomResponsive
              //                                             .isTabletMedium(
              //                                                 context)
              //                                     ? false
              //                                     : true,
              //                                 maximumDateRangeLength: 180,
              //                                 quickDateRanges: [
              //                                   QuickDateRange(
              //                                     dateRange: null,
              //                                     label: AppString.suggestions,
              //                                   ),
              //                                   QuickDateRange(
              //                                     label: AppString.today,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 1),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                   QuickDateRange(
              //                                     label: AppString.thisWeek,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 7),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                   QuickDateRange(
              //                                     label: AppString.thisMonth,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 30),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                   QuickDateRange(
              //                                     label: AppString.lastMonth,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 60),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                   QuickDateRange(
              //                                     label:
              //                                         AppString.lastThreeMonth,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 90),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                   QuickDateRange(
              //                                     label: AppString.lastSixMonth,
              //                                     dateRange: DateRange(
              //                                       DateTime.now().subtract(
              //                                         const Duration(days: 180),
              //                                       ),
              //                                       DateTime.now(),
              //                                     ),
              //                                   ),
              //                                 ],
              //                                 minimumDateRangeLength: 3,
              //                                 initialDateRange: null,
              //                                 initialDisplayedDate:
              //                                     DateTime.now(),
              //                                 onDateRangeChanged:
              //                                     (DateRange? range) {
              //                                   // Handle date range selection
              //                                 },
              //                                 theme: CalendarTheme(
              //                                   selectedColor: AppColors.blue,
              //                                   dayNameTextStyle:
              //                                       AppText.title_14_5.copyWith(
              //                                     color: AppColors.spaceCadet,
              //                                   ),
              //                                   inRangeColor:
              //                                       AppColors.aliceBlue,
              //                                   inRangeTextStyle:
              //                                       const TextStyle(
              //                                           color: AppColors.blue),
              //                                   selectedTextStyle:
              //                                       const TextStyle(
              //                                           color: AppColors.white),
              //                                   todayTextStyle: const TextStyle(
              //                                       fontWeight:
              //                                           FontWeight.bold),
              //                                   defaultTextStyle:
              //                                       AppText.title_14_4.copyWith(
              //                                     color: AppColors.spaceCadet,
              //                                   ),
              //                                   radius: 100,
              //                                   tileSize: 38,
              //                                   disabledTextStyle:
              //                                       const TextStyle(
              //                                           color: AppColors.grey),
              //                                   quickDateRangeBackgroundColor:
              //                                       AppColors.white,
              //                                   selectedQuickDateRangeColor:
              //                                       AppColors.blue,
              //                                   separatorColor: AppColors.white,
              //                                   monthTextStyle:
              //                                       AppText.title_16_6.copyWith(
              //                                     color: AppColors.spaceCadet,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ),
              //                           ),
              //                           const Divider(
              //                             thickness: 2.0,
              //                             color: AppColors.lightGrey,
              //                           ),
              //                           const SizedBox(
              //                             height: 6,
              //                           ),
              //                           Align(
              //                             alignment: Alignment.centerRight,
              //                             child: Row(
              //                               mainAxisAlignment:
              //                                   MainAxisAlignment.end,
              //                               children: [
              //                                 ElevatedButton(
              //                                   onPressed: () {
              //                                     Navigator.pop(
              //                                         context); // Close the dialog
              //                                   },
              //                                   style: ElevatedButton.styleFrom(
              //                                     backgroundColor:
              //                                         AppColors.white,
              //                                     elevation: 0,
              //                                     padding: const EdgeInsets
              //                                         .symmetric(
              //                                         vertical: 18.0,
              //                                         horizontal: 35.0),
              //                                     side: const BorderSide(
              //                                         color: AppColors
              //                                             .lavanderLight),
              //                                   ),
              //                                   child: Text(
              //                                     AppString.cancel,
              //                                     style: AppText.title_16_5
              //                                         .copyWith(
              //                                       color: AppColors.bodyText,
              //                                     ),
              //                                   ),
              //                                 ),
              //                                 const SizedBox(width: 15),
              //                                 ElevatedButton(
              //                                   onPressed: () {
              //                                     // Handle the second button press
              //                                   },
              //                                   style: ElevatedButton.styleFrom(
              //                                     backgroundColor:
              //                                         AppColors.blue,
              //                                     side: const BorderSide(
              //                                         color: AppColors.blue),
              //                                     padding: const EdgeInsets
              //                                         .symmetric(
              //                                         vertical: 18.0,
              //                                         horizontal: 25.0),
              //                                   ),
              //                                   child: Text(
              //                                     AppString.downloadReport,
              //                                     style: AppText.title_16_5
              //                                         .copyWith(
              //                                       color: AppColors.white,
              //                                     ),
              //                                   ),
              //                                 ),
              //                               ],
              //                             ),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           );
              //         },
              //       );
              //     }
              //   },
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: AppColors.blue,
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 0.0,
              //     ),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       Text(
              //         isMobileTab ? AppString.report : AppString.downloadReport,
              //         style: isMobileTab
              //             ? AppText.title_14_5.copyWith(color: AppColors.white)
              //             : AppText.title_16_5.copyWith(color: AppColors.white),
              //       ),
              //       const SizedBox(width: 8),
              //       Image.asset(
              //         AppImages.download,
              //         color: AppColors.white,
              //         width: 24,
              //       ),
              //     ],
              //   ),
              // ),
            ),
          ),
        ],
      ),
      body: Container(
        color: AppColors.antiflashWhite,
        padding: !isMobileTab
            ? const EdgeInsets.fromLTRB(25.0, 0.0, 25.0, 8.0)
            : const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: isMobileTab
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              if (!isMobileTab) const SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.only(right: !isMobileTab ? 10.0 : 0),
                child: Row(
                  mainAxisAlignment: isMobileTab
                      ? MainAxisAlignment.spaceBetween
                      : MainAxisAlignment.start,
                  children: [
                    if (isMobileTab)
                      Expanded(
                        child: GroupButton(
                          controller: _controller,
                          buttons: const [
                            AppString.all,
                            AppString.inProgress,
                            AppString.completed
                          ],
                          isRadio: true,
                          onSelected: (value, index, isSelected) {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                          options: GroupButtonOptions(
                            selectedShadow: const [],
                            selectedTextStyle: AppText.title_14_4
                                .copyWith(color: AppColors.white),
                            selectedColor: Colors.blue,
                            unselectedShadow: const [],
                            unselectedColor: Colors.white,
                            unselectedTextStyle: AppText.title_14_4
                                .copyWith(color: AppColors.spaceCadet),
                            selectedBorderColor: Colors.blue,
                            unselectedBorderColor: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            spacing: groupButtonSpacing,
                            groupingType: GroupingType.wrap,
                            direction: Axis.horizontal,
                            buttonHeight: 35,
                            buttonWidth: isMobileTab
                                ? AppCustomResponsive.isMobileLarge(context) ||
                                        AppCustomResponsive.isTabletSmall(
                                            context)
                                    ? 100
                                    : 90
                                : 120,
                            textAlign: TextAlign.center,
                            textPadding: EdgeInsets.zero,
                            alignment: Alignment.center,
                            elevation: 0,
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: GroupButton(
                          controller: _controller,
                          buttons: const [
                            AppString.all,
                            AppString.inProgress,
                            AppString.completed
                          ],
                          isRadio: true,
                          onSelected: (value, index, isSelected) {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                          options: GroupButtonOptions(
                            selectedShadow: const [],
                            selectedTextStyle: AppText.title_14_4
                                .copyWith(color: AppColors.white),
                            selectedColor: Colors.blue,
                            unselectedShadow: const [],
                            unselectedColor: Colors.white,
                            unselectedTextStyle: AppText.title_14_4
                                .copyWith(color: AppColors.spaceCadet),
                            selectedBorderColor: Colors.blue,
                            unselectedBorderColor: Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            spacing: groupButtonSpacing,
                            groupingType: GroupingType.wrap,
                            direction: Axis.horizontal,
                            buttonHeight: 35,
                            buttonWidth: isMobileTab
                                ? AppCustomResponsive.isMobileLarge(context) ||
                                        AppCustomResponsive.isTabletSmall(
                                            context)
                                    ? 100
                                    : 90
                                : 120,
                            textAlign: TextAlign.center,
                            textPadding: EdgeInsets.zero,
                            alignment: Alignment.center,
                            elevation: 0,
                          ),
                        ),
                      )
                  ],
                ),
              ),
              SizedBox(height: isMobileTab ? 20 : 15.0),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: !isMobileTab ? 0 : 8.0),
                child: SizedBox(
                  width: width,
                  child: MultiProvider(
                    providers: AppProviders.getAppProviders(),
                    child: SizedBox(
                      height: 800,
                      child: Builder(
                        builder: (context) {
                          final gradebookProvider =
                              Provider.of<GradebookProvider>(context);

                          return AppFutureBuilder(
                            fetchData: () =>
                                gradebookProvider.fetchGradebookData(),
                            successBuilder: () {
                              Iterable<GradebookModel> gradebookList;

                              // Filter enrolList based on _selectedIndex
                              switch (_selectedIndex) {
                                case 1: // In Progress
                                  gradebookList = gradebookProvider.gradebooks
                                      .where((gradebook) {
                                    final progress = gradebook.progress ?? 0.0;
                                    return progress > 0 && progress < 100;
                                  });
                                  break;
                                case 2: // Completed
                                  gradebookList = gradebookProvider.gradebooks
                                      .where((gradebook) {
                                    final progress = gradebook.progress ?? 0.0;
                                    return progress == 100;
                                  });
                                  break;
                                default: // All
                                  gradebookList = gradebookProvider.gradebooks;
                              }

                              if (gradebookList.isNotEmpty) {
                                List<GradebookModel> gradebooks =
                                    gradebookList.toList();

                                return ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  itemCount: gradebooks.length,
                                  itemBuilder: (context, index) {
                                    final gradebook = gradebooks[index];
                                    final String fullName = gradebook.fullname;
                                    final String imageUrl =
                                        gradebook.overviewfiles.isNotEmpty
                                            ? gradebook.overviewfiles[0].fileurl
                                            : '';
                                    String certificateButtonText =
                                        gradebook.hasCertificate == 'Yes'
                                            ? AppString.downloadCertificate
                                            : AppString.getCertificate;

                                    // print(gradebook.hasCertificate);
                                    final activitieCount =
                                        gradebook.activities!.length;

                                    // Create a list of activity names and grades
                                    final courseExamData =
                                        gradebook.activities!.map((activity) {
                                      final grade =
                                          double.parse(activity.grade!);
                                      return {
                                        'name': activity.name,
                                        'grade': (grade == -1.0 ? 0.0 : grade)
                                            .toStringAsFixed(2)
                                      };
                                    }).toList();

                                    return Column(
                                      children: [
                                        CourseCard(
                                          courseModules:
                                              gradebook.lessons.toString(),
                                          completeModules: gradebook
                                              .completedLessons
                                              .toString(),
                                          courseTitle: fullName,
                                          timeSpent: '28 : 32 : 00',
                                          exams: activitieCount.toString(),
                                          courseImage: imageUrl,
                                          completionPercentage: double.tryParse(
                                              gradebook.progress
                                                      ?.toStringAsFixed(2) ??
                                                  '0.0')!,
                                          courseExamData: courseExamData,
                                          certificateButtonText:
                                              certificateButtonText,
                                          hasCertificate:
                                              gradebook.hasCertificate,
                                        ),
                                        const SizedBox(height: 16.0),
                                      ],
                                    );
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
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
