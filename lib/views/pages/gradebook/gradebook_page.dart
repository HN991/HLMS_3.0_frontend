import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        CalendarTheme,
        CourseCard,
        DateRange,
        DateRangePickerWidget,
        GradebookModel,
        GradebookPageResponsive,
        GradebookProvider,
        GroupButton,
        GroupButtonController,
        GroupButtonOptions,
        GroupingType,
        QuickDateRange,
        ReportScreen;
import 'package:provider/provider.dart';

class GradebookPage extends StatefulWidget {
  const GradebookPage({Key? key}) : super(key: key);

  @override
  State<GradebookPage> createState() => _GradebookPageState();
}

class _GradebookPageState extends State<GradebookPage> {
  final GroupButtonController _controller =
      GroupButtonController(selectedIndex: 0);
  int _selectedIndex = 0; // Initialize selected index

  @override
  Widget build(BuildContext context) {
    bool isMobile = AppResponsive.isMobile(context);
    final double width =
        GradebookPageResponsive().getGradebookContainerWidth(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.antiflashWhite,
        title: Text(
          AppString.gradebook,
          style: isMobile
              ? AppText.title_24_7.copyWith(color: AppColors.spaceCadet)
              : AppText.title_30_7.copyWith(color: AppColors.spaceCadet),
        ),
        actions: [
          SizedBox(
            width: isMobile ? 150.0 : 230.0,
            height: isMobile ? 36.0 : 38.0,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: ElevatedButton(
                onPressed: () {
                  if (isMobile) {
                    // Show bottom sheet only for mobile devices
                    showModalBottomSheet(
                      context: context,
                      builder: (BuildContext context) {
                        return const FractionallySizedBox(
                          heightFactor: 2.0, // Adjusted to a realistic factor
                          child: SingleChildScrollView(
                            child: ReportScreen(),
                          ),
                        );
                      },
                    );
                  } else {
                    // Directly navigate to a different widget or display the widget for desktop/tablet
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return Dialog(
                          child: Container(
                            width: 1224,
                            height: 450,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  width: 364,
                                  height: 400,
                                  decoration: const BoxDecoration(
                                    color: AppColors.white,
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppString.downloadMyCoursesReport,
                                        style: AppText.title_18_7.copyWith(
                                          color: AppColors.spaceCadet,
                                        ),
                                      ),
                                      const SizedBox(height: 56),
                                      Center(
                                        child: Image.asset(
                                          AppImages.download,
                                          color: AppColors.black,
                                          width: 30,
                                        ),
                                      ),
                                      const SizedBox(height: 56),
                                      Container(
                                        width: 364,
                                        height: 81,
                                        decoration: BoxDecoration(
                                          color: AppColors.antiflashWhite,
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        padding: const EdgeInsets.all(8),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              AppString.pleaseNoteYourCourse,
                                              style:
                                                  AppText.title_14_5.copyWith(
                                                color: AppColors.bodyText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 600,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.lavanderLight,
                                      width: 1,
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.topLeft,
                                        child: Container(
                                          width: 812,
                                          height: 360,
                                          decoration: const BoxDecoration(
                                            color: AppColors.white,
                                          ),
                                          child: DateRangePickerWidget(
                                            doubleMonth: true,
                                            maximumDateRangeLength: 180,
                                            quickDateRanges: [
                                              QuickDateRange(
                                                dateRange: null,
                                                label: AppString.suggestions,
                                              ),
                                              QuickDateRange(
                                                label: AppString.today,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 1),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                              QuickDateRange(
                                                label: AppString.thisWeek,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 7),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                              QuickDateRange(
                                                label: AppString.thisMonth,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 30),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                              QuickDateRange(
                                                label: AppString.lastMonth,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 60),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                              QuickDateRange(
                                                label: AppString.lastThreeMonth,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 90),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                              QuickDateRange(
                                                label: AppString.lastSixMonth,
                                                dateRange: DateRange(
                                                  DateTime.now().subtract(
                                                    const Duration(days: 180),
                                                  ),
                                                  DateTime.now(),
                                                ),
                                              ),
                                            ],
                                            minimumDateRangeLength: 3,
                                            initialDateRange: null,
                                            initialDisplayedDate:
                                                DateTime.now(),
                                            onDateRangeChanged:
                                                (DateRange? range) {
                                              // Handle date range selection
                                            },
                                            theme: CalendarTheme(
                                              selectedColor: AppColors.blue,
                                              dayNameTextStyle:
                                                  AppText.title_14_5.copyWith(
                                                color: AppColors.spaceCadet,
                                              ),
                                              inRangeColor: AppColors.aliceBlue,
                                              inRangeTextStyle: const TextStyle(
                                                  color: AppColors.blue),
                                              selectedTextStyle:
                                                  const TextStyle(
                                                      color: AppColors.white),
                                              todayTextStyle: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                              defaultTextStyle:
                                                  AppText.title_14_4.copyWith(
                                                color: AppColors.spaceCadet,
                                              ),
                                              radius: 100,
                                              tileSize: 40,
                                              disabledTextStyle:
                                                  const TextStyle(
                                                      color: AppColors.grey),
                                              quickDateRangeBackgroundColor:
                                                  AppColors.white,
                                              selectedQuickDateRangeColor:
                                                  AppColors.blue,
                                              separatorColor: AppColors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const Divider(
                                        thickness: 1.0,
                                      ),
                                      const SizedBox(
                                        height: 6,
                                      ),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            ElevatedButton(
                                              onPressed: () {
                                                Navigator.pop(
                                                    context); // Close the dialog
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.white,
                                                elevation: 0,
                                                side: const BorderSide(
                                                    color: AppColors
                                                        .lavanderLight),
                                              ),
                                              child: Text(
                                                AppString.cancel,
                                                style:
                                                    AppText.title_16_5.copyWith(
                                                  color: AppColors.bodyText,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            ElevatedButton(
                                              onPressed: () {
                                                // Handle the second button press
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: AppColors.blue,
                                                side: const BorderSide(
                                                    color: AppColors.blue),
                                              ),
                                              child: Text(
                                                AppString.downloadReport,
                                                style:
                                                    AppText.title_16_5.copyWith(
                                                  color: AppColors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isMobile ? AppString.report : AppString.downloadReport,
                      style: isMobile
                          ? AppText.title_14_5.copyWith(color: AppColors.white)
                          : AppText.title_16_5.copyWith(color: AppColors.white),
                    ),
                    const SizedBox(width: 8),
                    Image.asset(
                      AppImages.download,
                      color: AppColors.white,
                      width: 24,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        color: AppColors.antiflashWhite,
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment:
                isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(right: 10.0),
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
                    selectedTextStyle:
                        AppText.title_14_4.copyWith(color: AppColors.white),
                    selectedColor: Colors.blue,
                    unselectedShadow: const [],
                    unselectedColor: Colors.white,
                    unselectedTextStyle: AppText.title_14_4
                        .copyWith(color: AppColors.spaceCadet),
                    selectedBorderColor: Colors.blue,
                    unselectedBorderColor: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                    spacing: 20,
                    groupingType: GroupingType.wrap,
                    direction: Axis.horizontal,
                    buttonHeight: 35,
                    buttonWidth: isMobile ? 100 : 120,
                    textAlign: TextAlign.center,
                    textPadding: EdgeInsets.zero,
                    alignment: Alignment.center,
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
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
                                    .where((gradebook) =>
                                        gradebook.progress > 0 &&
                                        gradebook.progress < 100);
                                break;
                              case 2: // Completed
                                gradebookList = gradebookProvider.gradebooks
                                    .where((gradebook) =>
                                        gradebook.progress == 100);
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
                                          : AppImages.banner;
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
                                    final grade = double.parse(activity.grade!);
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
                                        completionPercentage: double.parse(
                                            gradebook.progress
                                                .toStringAsFixed(2)),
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
