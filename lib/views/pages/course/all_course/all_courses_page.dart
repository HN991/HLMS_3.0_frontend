import 'dart:async';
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
        Course,
        CourseApi,
        CourseCardPage,
        CourseModel,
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
    notifyListeners();
  }
}

class AllCoursesPage extends StatefulWidget {
  const AllCoursesPage({super.key});

  @override
  State<AllCoursesPage> createState() => _AllCoursesPageState();
}

class _AllCoursesPageState extends State<AllCoursesPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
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

  void _onSearchChanged(String value) {
    if (value.isNotEmpty || _searchController.text.isNotEmpty) {
      if (_debounce?.isActive ?? false) _debounce?.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), () {
        setState(() {});
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _onSearchChanged(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double categoryContainerWidth =
        CoursePageResponsive().getCourseCategoryContainerWidth(context);
    final double categoryContainerListHeight =
        CoursePageResponsive().getCourseCategoryListHeight(context);
    final double courseCardchildAspectRatio =
        CoursePageResponsive().getCourseCardChildAspectRatio(context);
    return MultiProvider(
      providers: [
        ...AppProviders.getAppProviders(),
        ChangeNotifierProvider(create: (_) => SelectedCategoryNotifier()),
      ],
      child: Scaffold(
        drawer: AppResponsive.isMobile(context)
            ? Drawer(
                child: Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Column(
                    children: [
                      SizedBox(
                        height: categoryContainerListHeight,
                        child: const CategoryList(),
                      ),
                    ],
                  ),
                ),
              )
            : null,
        body: !showSecondWindow
            ? Padding(
                padding: const EdgeInsets.only(bottom: 10, top: 40),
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
                                      controller: _searchController,
                                      style: AppText.title_14_1,
                                      decoration: InputDecoration(
                                        fillColor: AppColors.lavanderLight,
                                        filled: true,
                                        hintText: AppString.findCourse,
                                        prefixIcon:
                                            const Icon(Icons.search_rounded),
                                        suffixIcon:
                                            _searchController.text.isNotEmpty
                                                ? IconButton(
                                                    icon: const Icon(
                                                        Icons.clear_rounded),
                                                    onPressed: () {
                                                      _searchController.clear();
                                                      setState(() {});
                                                    },
                                                  )
                                                : null,
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(50)),
                                        ),
                                        isDense: true,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20.0),
                                      ),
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
                          Expanded(
                            child: Container(
                              decoration: const BoxDecoration(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // if (AppResponsive.isMobile(context))
                                  Column(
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
                                            if (AppResponsive.isMobile(context))
                                              const Padding(
                                                padding:
                                                    EdgeInsets.only(left: 70),
                                                child:
                                                    CategoryOpenDrawerButton(),
                                              )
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
                                            String searchText =
                                                _searchController.text
                                                    .toLowerCase();

                                            List<CourseModel>
                                                filteredCategoryCourses;
                                            List<Course> filteredCompanyCourses;

                                            // If a category is selected
                                            if (selectedCategoryNotifier
                                                    .selectedCategoryId !=
                                                0) {
                                              filteredCategoryCourses =
                                                  courseProvider.categoryCourses
                                                      .where((course) => course
                                                          .fullname!
                                                          .toLowerCase()
                                                          .contains(searchText))
                                                      .toList();

                                              if (filteredCategoryCourses
                                                  .isNotEmpty) {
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
                                                  itemCount:
                                                      filteredCategoryCourses
                                                          .length,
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
                                                      courseData:
                                                          filteredCategoryCourses[
                                                              index],
                                                      token: token,
                                                      enrolProvider:
                                                          enrolProvider,
                                                    );
                                                  },
                                                );
                                              } else if (_searchController
                                                  .text.isNotEmpty) {
                                                return const Center(
                                                  child: Text(
                                                    AppString
                                                        .noMatchingCoursesFound,
                                                  ),
                                                );
                                              } else {
                                                return const Center(
                                                  child: Text(AppString
                                                      .noCoursesAvailable),
                                                );
                                              }
                                            } else {
                                              // If no category is selected
                                              final companyProvider =
                                                  Provider.of<CompanyProvider>(
                                                      context);

                                              filteredCompanyCourses =
                                                  companyProvider.allCourses
                                                      .where((course) => course
                                                          .fullname
                                                          .toLowerCase()
                                                          .contains(searchText))
                                                      .toList();

                                              if (filteredCompanyCourses
                                                  .isNotEmpty) {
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
                                                  itemCount:
                                                      filteredCompanyCourses
                                                          .length,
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
                                                          filteredCompanyCourses[
                                                              index],
                                                      token: token,
                                                      enrolProvider:
                                                          enrolProvider,
                                                      // courseProvider:
                                                      //     courseProvider,
                                                    );
                                                  },
                                                );
                                              } else if (_searchController
                                                  .text.isNotEmpty) {
                                                return const Center(
                                                  child: Text(
                                                    AppString
                                                        .noMatchingCoursesFound,
                                                  ),
                                                );
                                              } else {
                                                return const Center(
                                                  child: Text(AppString
                                                      .noCoursesAvailable),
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
    final double categoryContainerListHeight =
        CoursePageResponsive().getCourseCategoryListHeight(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      height: categoryContainerListHeight,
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

class CategoryOpenDrawerButton extends StatelessWidget {
  const CategoryOpenDrawerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return TextButton(
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
          child: Container(
            width: 50,
            height: 50,
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 1, color: AppColors.white),
                borderRadius: BorderRadius.circular(1000),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 20,
                  height: 20,
                  clipBehavior: Clip.antiAlias,
                  decoration: const BoxDecoration(),
                  child: SvgPicture.asset(
                    AppImages.book,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
