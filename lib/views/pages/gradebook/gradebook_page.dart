import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppResponsive,
        AppString,
        AppText,
        CourseCard,
        GradebookPageResponsive,
        GroupButton,
        GroupButtonController,
        GroupButtonOptions,
        GroupingType,
        gradebookCourseSampleData;

class GradebookPage extends StatefulWidget {
  const GradebookPage({Key? key}) : super(key: key);

  @override
  State<GradebookPage> createState() => _GradebookPageState();
}

class _GradebookPageState extends State<GradebookPage> {
  final GroupButtonController _controller =
      GroupButtonController(selectedIndex: 0);
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    bool isMobile = AppResponsive.isMobile(context);
    final double width =
        GradebookPageResponsive().getGradebookContainerWidth(context);

    // Filtered list based on the selected index
    List<Map<String, dynamic>> filteredCourses =
        gradebookCourseSampleData.where((course) {
      switch (_selectedIndex) {
        case 1: // In Progress
          return int.parse(course['completeModules']) > 0 &&
              int.parse(course['completeModules']) <
                  int.parse(course['courseModules']);
        case 2: // Completed
          return int.parse(course['completeModules']) ==
              int.parse(course['courseModules']);
        default: // All
          return true;
      }
    }).toList();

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
                  // Handle button press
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
                      color: Colors.white,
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
                child: Column(
                  children: filteredCourses.map((course) {
                    String certificateButtonText = _selectedIndex == 2
                        ? AppString.downloadCertificate
                        : AppString.getCertificate;

                    return Column(
                      children: [
                        CourseCard(
                          courseModules: course['courseModules'],
                          completeModules: course['completeModules'],
                          courseTitle: course['courseTitle'],
                          timeSpent: course['timeSpent'],
                          exams: course['exams'],
                          courseImage: course['courseImage'],
                          courseExamSampleData: course['courseExamSampleData'],
                          certificateButtonText: certificateButtonText,
                        ),
                        const SizedBox(height: 16),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
