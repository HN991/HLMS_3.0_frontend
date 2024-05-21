import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppImages,
        AppProviders,
        AppResponsive,
        AppString,
        AppText,
        CategoryWidget,
        CompanyProvider,
        CourseApi,
        CourseCardPage,
        CoursePageResponsive,
        CourseProvider,
        CoursesPage,
        EnrolProvider,
        SvgPicture;

// To hold the selected category ID
class SelectedCategoryNotifier with ChangeNotifier {
  int _selectedCategoryId = 0;
  int get selectedCategoryId => _selectedCategoryId;
  void setSelectedCategoryId(int categoryId) {
    _selectedCategoryId = categoryId;
    print('after {$_selectedCategoryId}');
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
    final double categoryContainerWidth =
        CoursePageResponsive().getCourseCategoryContainerWidth(context);
    final double categoryContainerListHeight =
        CoursePageResponsive().getCourseCategoryListHeight(context);
    final double courseSearchTextFieldWidth =
        CoursePageResponsive().getCourseSearchTextFieldWidth(context);
    final double courseCardchildAspectRatio =
        CoursePageResponsive().getCourseCardchildAspectRatio(context);
    return MultiProvider(
      providers: [
        ...AppProviders.getAppProviders(),
        ChangeNotifierProvider(create: (_) => SelectedCategoryNotifier()),
      ],
      child: Scaffold(
        body: !showSecondWindow
            ? Padding(
                padding: const EdgeInsets.only(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (!AppResponsive.isMobile(context))
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              width: categoryContainerWidth,
                              height: 3000,
                              decoration: BoxDecoration(
                                  color: AppColors.white,
                                  border: Border.all(
                                      color: AppColors.antiflashWhite),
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
                                          builder:
                                              (context, companyProvider, _) {
                                            int allCoursesCount =
                                                companyProvider
                                                    .allCourses.length;
                                            return Text(
                                              '$allCoursesCount',
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const CategoryList(),
                                ],
                              ),
                            ),
                          const SizedBox(width: 20),
                          // if (!AppResponsive.isMobile(context))
                          const SizedBox(width: 20),
                          // if (!AppResponsive.isMobile(context) &&
                          //     !AppResponsive.isTablet(context))
                          Expanded(
                            child: Container(
                              // margin: EdgeInsets.only(
                              //     right:
                              //         AppResponsive.isMobile(context) ? 0 : 50),
                              decoration: const BoxDecoration(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // if (AppResponsive.isMobile(context))
                                  Column(
                                    children: [
                                      //for mobile search and category list
                                      // const CategoryList(),
                                      // if (AppResponsive.isMobile(context))
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            // color: Colors.amber,
                                            width: courseSearchTextFieldWidth,
                                            // height: 100,
                                            child: TextField(
                                              style: AppText.title_14_1,
                                              decoration: const InputDecoration(
                                                fillColor:
                                                    AppColors.lavanderLight,
                                                filled: true,
                                                hintText: AppString.findCourse,
                                                prefixIcon:
                                                    Icon(Icons.search_rounded),
                                                border: OutlineInputBorder(
                                                  borderSide: BorderSide.none,
                                                  borderRadius:
                                                      BorderRadius.all(
                                                    Radius.circular(50),
                                                  ),
                                                ),
                                                isDense: true,
                                              ),
                                              onChanged: (value) {
                                                // Handle search functionality here
                                              },
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              if (!AppResponsive.isMobile(
                                                  context)) {
                                                showBottomSheet(
                                                  // backgroundColor:
                                                  //     Colors.white,
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return MultiProvider(
                                                      providers: [
                                                        ...AppProviders
                                                            .getAppProviders(),
                                                        ChangeNotifierProvider(
                                                          create: (_) =>
                                                              SelectedCategoryNotifier(),
                                                        ),
                                                      ],
                                                      child: SizedBox(
                                                        height: 865,
                                                        child: Builder(
                                                          builder: (context) {
                                                            final courseProvider =
                                                                Provider.of<
                                                                        CourseProvider>(
                                                                    context);
                                                            // print(courseProvider.courses);
                                                            return AppFutureBuilder(
                                                              fetchData:
                                                                  () async {
                                                                await courseProvider
                                                                    .fetchCourseData(
                                                                  api: CourseApi
                                                                      .coreCourseGetCategories,
                                                                );
                                                              },
                                                              successBuilder:
                                                                  () {
                                                                if (courseProvider
                                                                    .courses
                                                                    .isNotEmpty) {
                                                                  return Column(
                                                                    children: [
                                                                      const CategoryList(),
                                                                      Consumer<
                                                                          SelectedCategoryNotifier>(
                                                                        builder: (context,
                                                                            selectedCategoryNotifier,
                                                                            _) {
                                                                          return TextButton(
                                                                            onPressed:
                                                                                () {
                                                                              selectedCategoryNotifier = Provider.of<SelectedCategoryNotifier>(context, listen: false);
                                                                              int id = selectedCategoryNotifier.selectedCategoryId;
                                                                              print('Selected Category ID: ${id}');
                                                                              selectedCategoryNotifier.setSelectedCategoryId(id);
                                                                              Navigator.pop(context, id);
                                                                            },
                                                                            child:
                                                                                const Text('Filter'),
                                                                          );
                                                                        },
                                                                      ),
                                                                    ],
                                                                  );
                                                                } else {
                                                                  return const Center(
                                                                    child: Text(
                                                                        AppString
                                                                            .noDataAvailable),
                                                                  );
                                                                }
                                                              },
                                                              errorBuilder:
                                                                  (error) => Text(
                                                                      'Error: $error'),
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              }
                                            },
                                            child: Container(
                                              width: 50,
                                              height: 50,
                                              padding: const EdgeInsets.all(12),
                                              decoration: ShapeDecoration(
                                                color: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  side: const BorderSide(
                                                      width: 1,
                                                      color: Color(0xFFE3E3F0)),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          1000),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    width: 20,
                                                    height: 20,
                                                    clipBehavior:
                                                        Clip.antiAlias,
                                                    decoration:
                                                        const BoxDecoration(),
                                                    child: SvgPicture.asset(
                                                      AppImages.book,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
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
                                              builder: (context,
                                                  companyProvider, _) {
                                                int allCoursesCount =
                                                    companyProvider
                                                        .allCourses.length;
                                                return Text(
                                                  ' - $allCoursesCount',
                                                  style: AppText.title_32_0
                                                      .copyWith(
                                                          color: AppColors
                                                              .frenchGrey),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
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
                                        print(
                                            'Selected Category ID2: ${selectedCategoryNotifier.selectedCategoryId}');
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
                                              //     .selectedCategoryId);
                                              await courseProvider
                                                  // print(selectedCategoryNotifier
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
                                            print(selectedCategoryNotifier
                                                ._selectedCategoryId);
                                            if (selectedCategoryNotifier
                                                    .selectedCategoryId !=
                                                0) {
                                              if (courseProvider
                                                  .courses.isNotEmpty) {
                                                return GridView.builder(
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount:
                                                        AppResponsive.isMobile(
                                                                context)
                                                            ? 1
                                                            : 3,
                                                    mainAxisSpacing: 10.0,
                                                    crossAxisSpacing: 10.0,
                                                    childAspectRatio:
                                                        courseCardchildAspectRatio,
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
                                              print(selectedCategoryNotifier
                                                  ._selectedCategoryId);
                                              final companyProvider =
                                                  Provider.of<CompanyProvider>(
                                                      context);
                                              if (companyProvider
                                                  .allCourses.isNotEmpty) {
                                                return GridView.builder(
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount:
                                                        AppResponsive.isMobile(
                                                                context)
                                                            ? 1
                                                            : 3,
                                                    mainAxisSpacing: 10.0,
                                                    crossAxisSpacing: 10.0,
                                                    childAspectRatio:
                                                        courseCardchildAspectRatio,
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
                ),
              )
            : CoursesPage(
                courseId: courseId ?? 0,
                fullName: fullName,
              ),
      ),
    );
  }
}

class CategoryList extends StatelessWidget {
  const CategoryList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      height: 310,
      child: Builder(
        builder: (context) {
          final selectedCategoryNotifier =
              Provider.of<SelectedCategoryNotifier>(
            context,
            listen: false,
          );
          final courseProvider = Provider.of<CourseProvider>(context);

          // Check if the category list has been fetched
          if (courseProvider.allCategories.isEmpty) {
            courseProvider.fetchCourseData().then((_) {
              selectedCategoryNotifier.setSelectedCategoryId(0);
            });
          }

          return Consumer<SelectedCategoryNotifier>(
            builder: (context, selectedCategoryNotifier, _) {
              return ListView.builder(
                itemCount: courseProvider.allCategories.length,
                itemBuilder: (context, index) {
                  final category = courseProvider.allCategories[index];

                  return CategoryWidget(
                    category: category,
                    indentationLevel: 0,
                    selectedCategoryId:
                        selectedCategoryNotifier.selectedCategoryId,
                    onTap: (categoryId) {
                      selectedCategoryNotifier
                          .setSelectedCategoryId(categoryId);
                      // Navigator.pop(context);

                      // print(categoryId);
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
