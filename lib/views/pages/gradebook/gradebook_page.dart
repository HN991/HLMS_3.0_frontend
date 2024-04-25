import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppImages,
        AppString,
        AppText,
        CourseCard,
        GradebookPageResponsive,
        GroupButton,
        GroupButtonController,
        GroupButtonOptions,
        GroupingType;

class GradebookPage extends StatefulWidget {
  const GradebookPage({Key? key}) : super(key: key);

  @override
  State<GradebookPage> createState() => _GradeBookState();
}

class _GradeBookState extends State<GradebookPage> {
  final GroupButtonController _controller =
      GroupButtonController(selectedIndex: 0);
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final double width =
        GradebookPageResponsive().getGradebookContainerWidth(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.antiflashWhite,
        title: Text(
          AppString.gradebook,
          style: AppText.title_30_7.copyWith(color: AppColors.spaceCadet),
        ),
        actions: [
          SizedBox(
            width: 230.0,
            height: 38.0,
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
                      AppString.downloadReport,
                      style:
                          AppText.title_16_5.copyWith(color: AppColors.white),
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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: GroupButton(
                    controller: _controller,
                    // buttons: const ['All 35', 'In Progress 15', 'Completed 8'],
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
                      buttonWidth: 120,
                      textAlign: TextAlign.center,
                      textPadding: EdgeInsets.zero,
                      alignment: Alignment.center,
                      elevation: 0,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  //  width: 1360.0,
                  width: width,
                  height: 1760.0,
                  // height: height,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    color: AppColors.antiflashWhite,
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      if ((_selectedIndex == 0 || _selectedIndex == 2))
                        const CourseCard(
                          courseModules: '51',
                          completeModules: '51',
                          courseTitle:
                              'Motion Design Versus | Motion Beas 2 ・Level UP',
                          timeSpent: '28 : 32 : 00',
                          exams: '12',
                          courseImage: AppImages.gradebookArea1,
                        ),
                      const SizedBox(
                        height: 16,
                      ),
                      if ((_selectedIndex == 0 || _selectedIndex == 1))
                        const CourseCard(
                          courseModules: '3',
                          completeModules: '1',
                          courseTitle:
                              'The Complete Guide to Partnership Marketing Course',
                          timeSpent: '2 : 00 : 37',
                          exams: '0',
                          courseImage: AppImages.gradebookArea2,
                          courseExamText: '📚 No Exams to this course',
                        ),
                      const SizedBox(
                        height: 16,
                      ),
                      if ((_selectedIndex == 0 || _selectedIndex == 1))
                        const CourseCard(
                          courseModules: '23',
                          completeModules: '18',
                          courseTitle: 'Complete NodeJS Developer',
                          timeSpent: '13 : 45 : 22',
                          exams: '29',
                          courseImage: AppImages.gradebookArea3,
                        ),
                      const SizedBox(
                        height: 16,
                      ),
                      if ((_selectedIndex == 0 || _selectedIndex == 1))
                        const CourseCard(
                          courseModules: '17',
                          completeModules: '0',
                          courseTitle:
                              'ClickBank Success – Affiliate Marketing Without A Website',
                          timeSpent: '00 : 00 : 00',
                          exams: '5',
                          courseImage: AppImages.gradebookArea4,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
