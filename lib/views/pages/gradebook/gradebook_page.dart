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
        CourseCard,
        EnrolModel,
        EnrolProvider,
        GradebookPageResponsive,
        GroupButton,
        GroupButtonController,
        GroupButtonOptions,
        GroupingType;
import 'package:provider/provider.dart';

class GradebookPage extends StatefulWidget {
  const GradebookPage({Key? key}) : super(key: key);

  @override
  State<GradebookPage> createState() => _GradebookPageState();
}

class _GradebookPageState extends State<GradebookPage> {
  final GroupButtonController _controller =
      GroupButtonController(selectedIndex: 0);
  // int _selectedIndex = 0;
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
                            ? AppText.title_14_5
                                .copyWith(color: AppColors.white)
                            : AppText.title_16_5
                                .copyWith(color: AppColors.white),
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
              crossAxisAlignment: isMobile
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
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
                          final enrolProvider =
                              Provider.of<EnrolProvider>(context);

                          return AppFutureBuilder(
                            fetchData: () => enrolProvider.fetchEnrolData(),
                            successBuilder: () {
                              Iterable<EnrolModel> enrolList;

                              // Filter enrolList based on _selectedIndex
                              switch (_selectedIndex) {
                                case 1: // In Progress
                                  enrolList = enrolProvider.enrols.where(
                                      (enrol) =>
                                          enrol.progress > 0 &&
                                          enrol.progress < 100);
                                  break;
                                case 2: // Completed
                                  enrolList = enrolProvider.enrols
                                      .where((enrol) => enrol.progress == 100);
                                  break;
                                default: // All
                                  enrolList = enrolProvider.enrols;
                              }

                              if (enrolList.isNotEmpty) {
                                List<EnrolModel> enrols = enrolList.toList();

                                return ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  itemCount: enrols.length,
                                  itemBuilder: (context, index) {
                                    final enrol = enrols[index];
                                    final String fullName = enrol.fullname;
                                    final String imageUrl =
                                        enrol.overviewfiles.isNotEmpty
                                            ? enrol.overviewfiles[0].fileurl
                                            : '';
                                    String certificateButtonText = double.parse(
                                                enrol.progress
                                                    .toStringAsFixed(2)) ==
                                            100
                                        ? AppString.downloadCertificate
                                        : AppString.getCertificate;

                                    return Column(
                                      children: [
                                        CourseCard(
                                          courseModules: "10",
                                          completeModules: "",
                                          courseTitle: fullName,
                                          timeSpent: '28 : 32 : 00',
                                          exams: "12",
                                          courseImage: imageUrl,
                                          completionPercentage: double.parse(
                                              enrol.progress
                                                  .toStringAsFixed(2)),
                                          courseExamSampleData: const [],
                                          certificateButtonText:
                                              certificateButtonText,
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
        ));
  }
}
