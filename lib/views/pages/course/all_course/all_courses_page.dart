import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppString,
        AppText,
        CategoryWidget,
        CompanyProvider,
        CourseApi,
        CourseCardPage,
        CourseProvider,
        CoursesPage,
        EnrolProvider;

// To hold the selected category ID
class SelectedCategoryNotifier with ChangeNotifier {
  int _selectedCategoryId = 0;
  int get selectedCategoryId => _selectedCategoryId;
  void setSelectedCategoryId(int categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }
}

class AllCoursesPage extends StatefulWidget {
  const AllCoursesPage({super.key});

  @override
  State<AllCoursesPage> createState() => _AllCoursesPageState();
}

class _AllCoursesPageState extends State<AllCoursesPage> {
  bool showSecondWindow = false;
  int? courseId;
  String? fullName;

  void toggleShowSecondWindow(int courseId, String? fullName) {
    setState(() {
      showSecondWindow = !showSecondWindow;
      this.courseId = courseId;
      this.fullName = fullName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ...AppProviders.getAppProviders(),
        ChangeNotifierProvider(create: (_) => SelectedCategoryNotifier()),
      ],
      child: Scaffold(
        body: !showSecondWindow
            ? Padding(
                padding: const EdgeInsets.only(left: 16, bottom: 10, top: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                            width: 340,
                            height: 3000,
                            decoration: BoxDecoration(
                                color: AppColors.white,
                                border:
                                    Border.all(color: AppColors.antiflashWhite),
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(
                                      left: 16, bottom: 10, top: 20),
                                  child: Text(
                                    AppString.courses,
                                    style: AppText.title_30_7,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: TextField(
                                    style: AppText.title_14_1,
                                    decoration: const InputDecoration(
                                      fillColor: AppColors.lavanderLight,
                                      filled: true,
                                      hintText: AppString.findCourse,
                                      prefixIcon: Icon(Icons.search_rounded),
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(50))),
                                      isDense: true,
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: 20.0),
                                    ),
                                    onChanged: (value) {
                                      // Handle search functionality here
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 20, right: 60),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Builder(
                                        builder: (context) {
                                          return TextButton(
                                            onPressed: () {
                                              final selectedCategoryNotifier =
                                                  Provider.of<
                                                          SelectedCategoryNotifier>(
                                                      context,
                                                      listen: false);
                                              // Set the selected category ID to 0
                                              selectedCategoryNotifier
                                                  .setSelectedCategoryId(0);
                                            },
                                            child: const Text(
                                                AppString.allCourses),
                                          );
                                        },
                                      ),
                                      Consumer<CompanyProvider>(
                                        builder: (context, companyProvider, _) {
                                          int allCoursesCount =
                                              companyProvider.allCourses.length;
                                          return Text(
                                            '$allCoursesCount',
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  height: 610,
                                  child: Builder(
                                    builder: (context) {
                                      final selectedCategoryNotifier =
                                          Provider.of<SelectedCategoryNotifier>(
                                        context,
                                        listen: false,
                                      );
                                      final courseProvider =
                                          Provider.of<CourseProvider>(context);
                                      return AppFutureBuilder(
                                        fetchData: () =>
                                            courseProvider.fetchCourseData(),
                                        successBuilder: () {
                                          if (courseProvider
                                              .allCategories.isNotEmpty) {
                                            return ListView.builder(
                                              itemCount: courseProvider
                                                  .allCategories.length,
                                              itemBuilder: (context, index) {
                                                final category = courseProvider
                                                    .allCategories[index];

                                                return CategoryWidget(
                                                  category: category,
                                                  indentationLevel: 0,
                                                  selectedCategoryId:
                                                      selectedCategoryNotifier
                                                          .selectedCategoryId,
                                                  onTap: (categoryId) {
                                                    selectedCategoryNotifier
                                                        .setSelectedCategoryId(
                                                      categoryId,
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          } else {
                                            return const Center(
                                              child: Text(
                                                  AppString.noDataAvailable),
                                            );
                                          }
                                        },
                                        errorBuilder: (error) =>
                                            Text('Error: $error'),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(right: 50),
                              decoration: const BoxDecoration(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 15),
                                    // decoration: BoxDecoration(
                                    //   border: Border.all(color: Colors.black),
                                    // ),
                                    child: Row(
                                      children: [
                                        const Text(
                                          "${AppString.all} ${AppString.courses}",
                                          style: AppText.title_32_bold,
                                        ),
                                        Consumer<CompanyProvider>(
                                          builder:
                                              (context, companyProvider, _) {
                                            int allCoursesCount =
                                                companyProvider
                                                    .allCourses.length;
                                            return Text(
                                              ' - $allCoursesCount',
                                              style: AppText.title_32_0
                                                  .copyWith(
                                                      color:
                                                          AppColors.frenchGrey),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Consumer<SelectedCategoryNotifier>(
                                      builder: (context,
                                          selectedCategoryNotifier, _) {
                                        final courseProvider =
                                            Provider.of<CourseProvider>(
                                                context);
                                        final selectedCategoryNotifier =
                                            Provider.of<
                                                    SelectedCategoryNotifier>(
                                                context,
                                                listen: false);
                                        final enrolProvider =
                                            Provider.of<EnrolProvider>(context,
                                                listen: false);
                                        enrolProvider.fetchEnrolData();
                                        return AppFutureBuilder(
                                          fetchData: () async {
                                            if (selectedCategoryNotifier
                                                    .selectedCategoryId !=
                                                0) {
                                              // If a category is selected
                                              await courseProvider
                                                  .fetchCourseData(
                                                categoryId:
                                                    selectedCategoryNotifier
                                                        .selectedCategoryId,
                                                api: CourseApi
                                                    .coreCourseGetCoursesByField,
                                              );
                                            } else {
                                              await Provider.of<
                                                          CompanyProvider>(
                                                      context,
                                                      listen: false)
                                                  .fetchCompanyData();
                                            }
                                          },
                                          successBuilder: () {
                                            // If a category is selected
                                            if (selectedCategoryNotifier
                                                    .selectedCategoryId !=
                                                0) {
                                              if (courseProvider
                                                  .courses.isNotEmpty) {
                                                return GridView.builder(
                                                  gridDelegate:
                                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 3,
                                                    mainAxisSpacing: 10.0,
                                                    crossAxisSpacing: 10.0,
                                                    childAspectRatio: 1.3,
                                                  ),
                                                  itemCount: courseProvider
                                                      .courses.length,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    final token = courseProvider
                                                        .getToken();
                                                    return CourseCardPage(
                                                      onPressed:
                                                          (courseId, fullName) {
                                                        toggleShowSecondWindow(
                                                            courseId, fullName);
                                                      },
                                                      courseData: courseProvider
                                                          .courses[index],
                                                      token: token,
                                                      enrolProvider:
                                                          enrolProvider,
                                                    );
                                                  },
                                                );
                                              } else {
                                                return const Center(
                                                  child: Text(AppString
                                                      .noDataAvailable),
                                                );
                                              }
                                            } else {
                                              // If no category is selected
                                              final companyProvider =
                                                  Provider.of<CompanyProvider>(
                                                      context);
                                              if (companyProvider
                                                  .allCourses.isNotEmpty) {
                                                return GridView.builder(
                                                  gridDelegate:
                                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount: 3,
                                                    mainAxisSpacing: 10.0,
                                                    crossAxisSpacing: 10.0,
                                                    childAspectRatio: 1.3,
                                                  ),
                                                  itemCount: companyProvider
                                                      .allCourses.length,
                                                  itemBuilder:
                                                      (BuildContext context,
                                                          int index) {
                                                    final token =
                                                        companyProvider
                                                            .getToken();
                                                    return CourseCardPage(
                                                      onPressed:
                                                          (courseId, fullName) {
                                                        toggleShowSecondWindow(
                                                            courseId, fullName);
                                                      },
                                                      courseData:
                                                          companyProvider
                                                                  .allCourses[
                                                              index],
                                                      token: token,
                                                      enrolProvider:
                                                          enrolProvider,
                                                      // courseProvider:
                                                      //     courseProvider,
                                                    );
                                                  },
                                                );
                                              } else {
                                                return const Center(
                                                  child: Text(AppString
                                                      .noDataAvailable),
                                                );
                                              }
                                            }
                                          },
                                          errorBuilder: (error) =>
                                              Text('Error: $error'),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ))
            : CoursesPage(
                courseId: courseId ?? 0,
                fullName: fullName,
              ),
      ),
    );
  }
}
