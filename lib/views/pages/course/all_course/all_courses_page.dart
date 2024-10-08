import 'dart:async';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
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
        CourseSearchBar,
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
    bool isMobileTab =
        AppResponsive.isMobile(context) || AppResponsive.isTablet(context);
    final double categoryContainerWidth =
        CoursePageResponsive().getCourseCategoryContainerWidth(context);
    final double categoryContainerListHeight =
        CoursePageResponsive().getCourseCategoryListHeight(context);
    final int courseCountPerRow =
        CoursePageResponsive().getCourseCountPerRow(context);
    final double allCourseLeftMargin =
        CoursePageResponsive().getAllCourseLeftMargin(context);
    final double courseCardWidth =
        CoursePageResponsive().getCourseCardWidth(context);
    return MultiProvider(
      providers: [
        ...AppProviders.getAppProviders(),
        ChangeNotifierProvider(create: (_) => SelectedCategoryNotifier()),
      ],
      child: Scaffold(
        backgroundColor:
            isMobileTab ? AppColors.paleGrey : AppColors.backgroundGrey,
        drawer: isMobileTab
            ? Drawer(
                width: 305.0,
                backgroundColor: AppColors.paleGrey,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, left: 15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            AppString.courses,
                            style: AppText.title_18_7,
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Icon(
                              Icons.close_rounded,
                              color: AppColors.frenchGrey,
                              size: 30.0,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 10),
                      Builder(
                        builder: (context) {
                          return InkWell(
                            onTap: () {
                              final selectedCategoryNotifier =
                                  Provider.of<SelectedCategoryNotifier>(context,
                                      listen: false);
                              selectedCategoryNotifier.setSelectedCategoryId(0);
                            },
                            splashColor: AppColors.transparent,
                            highlightColor: AppColors.transparent,
                            child: Container(
                              width: 275,
                              height: 55,
                              decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(8.0)),
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.only(
                                  left: 17.0, right: 57.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    AppString.allCourses,
                                    style: AppText.title_14_6.copyWith(
                                        color: AppColors.ceruleanBlue),
                                  ),
                                  Consumer<CompanyProvider>(
                                    builder: (context, companyProvider, _) {
                                      int allCoursesCount =
                                          companyProvider.allCourses.length;
                                      return Text('$allCoursesCount',
                                          style: AppText.title_14_5.copyWith(
                                              color: AppColors.ceruleanBlue));
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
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
                padding: AppResponsive.isDesktop(context)
                    ? const EdgeInsets.fromLTRB(5.0, 30, 5.0, 10.0)
                    : const EdgeInsets.fromLTRB(0.0, 0, 0.0, 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isMobileTab)
                      Container(
                        color: AppResponsive.isMobile(context)
                            ? AppColors.white
                            : AppColors.antiflashWhite,
                        child: Row(
                          children: [
                            Expanded(
                              child: CourseSearchBar(
                                searchController: _searchController,
                                onClear: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(left: 0),
                              child: CategoryOpenDrawerButton(),
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (AppResponsive.isDesktop(context))
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              width: categoryContainerWidth,
                              height: 3000,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                border:
                                    Border.all(color: AppColors.antiflashWhite),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.black.withOpacity(0.04),
                                    spreadRadius: 0,
                                    blurRadius: 3,
                                    offset: const Offset(0, 0),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(
                                        left: 16, bottom: 2, top: 20),
                                    child: Text(
                                      AppString.courses,
                                      style: AppText.title_30_7,
                                    ),
                                  ),
                                  CourseSearchBar(
                                    searchController: _searchController,
                                    onClear: () {
                                      _searchController.clear();
                                      setState(() {});
                                    },
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 20, right: 51),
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
                                              style:
                                                  AppText.title_12_5.copyWith(
                                                color: AppColors.ceruleanBlue,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                          top: 10.0, left: 13.0),
                                      child: CategoryList(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (AppResponsive.isDesktop(context))
                            const SizedBox(width: 18),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                  left: AppResponsive.isMobile(context)
                                      ? 15.0
                                      : 0),
                              child: Container(
                                decoration: const BoxDecoration(),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.only(
                                            left: allCourseLeftMargin,
                                            top: !isMobileTab ? 0 : 10.0,
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                "${AppString.all} ${AppString.courses} ",
                                                style: !isMobileTab
                                                    ? AppText.title_32_bold
                                                    : AppText.title_24_7,
                                              ),
                                              const Icon(
                                                Icons.brightness_1,
                                                size: 5.0,
                                                color: AppColors.frenchGrey,
                                              ),
                                              Consumer<CompanyProvider>(
                                                builder: (context,
                                                    companyProvider, _) {
                                                  int allCoursesCount =
                                                      companyProvider
                                                          .allCourses.length;
                                                  return Text(
                                                    ' $allCoursesCount',
                                                    style: !isMobileTab
                                                        ? AppText.title_32_0
                                                            .copyWith(
                                                                color: AppColors
                                                                    .frenchGrey)
                                                        : AppText.title_20_5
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
                                    const SizedBox(height: 15),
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
                                              Provider.of<EnrolProvider>(
                                                  context,
                                                  listen: false);
                                          enrolProvider.fetchEnrolData();
                                          return Padding(
                                            padding: EdgeInsets.only(
                                                left: AppResponsive.isTablet(
                                                        context)
                                                    ? 15.0
                                                    : 0,
                                                right: AppResponsive.isDesktop(
                                                        context)
                                                    ? 10.0
                                                    : 0),
                                            child: AppFutureBuilder(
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
                                                String searchText =
                                                    _searchController.text
                                                        .toLowerCase();

                                                List<CourseModel>
                                                    filteredCategoryCourses;
                                                List<Course>
                                                    filteredCompanyCourses;

                                                // If a category is selected
                                                if (selectedCategoryNotifier
                                                        .selectedCategoryId !=
                                                    0) {
                                                  filteredCategoryCourses =
                                                      courseProvider
                                                          .categoryCourses
                                                          .where((course) =>
                                                              course.fullname!
                                                                  .toLowerCase()
                                                                  .contains(
                                                                      searchText))
                                                          .toList();

                                                  if (filteredCategoryCourses
                                                      .isNotEmpty) {
                                                    return LayoutBuilder(
                                                        builder: (context,
                                                            constraints) {
                                                      int totalRows =
                                                          (filteredCategoryCourses
                                                                      .length /
                                                                  courseCountPerRow)
                                                              .ceil();

                                                      return ListView.builder(
                                                          itemCount: totalRows,
                                                          itemBuilder: (context,
                                                              rowIndex) {
                                                            int startIndex =
                                                                rowIndex *
                                                                    courseCountPerRow;
                                                            int endIndex =
                                                                (rowIndex + 1) *
                                                                    courseCountPerRow;
                                                            endIndex = endIndex >
                                                                    filteredCategoryCourses
                                                                        .length
                                                                ? filteredCategoryCourses
                                                                    .length
                                                                : endIndex;

                                                            int itemsInRow =
                                                                endIndex -
                                                                    startIndex;
                                                            MainAxisAlignment
                                                                rowAlignment;
                                                            if (itemsInRow ==
                                                                courseCountPerRow) {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .spaceBetween;
                                                            } else if (itemsInRow ==
                                                                2) {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .spaceBetween;
                                                            } else {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .start;
                                                            }

                                                            List<Widget>
                                                                rowItems =
                                                                List.generate(
                                                                    itemsInRow,
                                                                    (i) {
                                                              final courseIndex =
                                                                  startIndex +
                                                                      i;
                                                              final token =
                                                                  courseProvider
                                                                      .getToken();
                                                              return CourseCardPage(
                                                                onPressed:
                                                                    (courseId,
                                                                        fullName) {
                                                                  toggleShowSecondWindow(
                                                                      courseId,
                                                                      fullName);
                                                                },
                                                                courseData:
                                                                    filteredCategoryCourses[
                                                                        courseIndex],
                                                                token: token,
                                                                enrolProvider:
                                                                    enrolProvider,
                                                              );
                                                            });

                                                            if (itemsInRow ==
                                                                2) {
                                                              rowItems.add(SizedBox(
                                                                  width:
                                                                      courseCardWidth));
                                                            }

                                                            return Row(
                                                              mainAxisAlignment: !(AppResponsive
                                                                          .isMobile(
                                                                              context) ||
                                                                      AppCustomResponsive
                                                                          .isTabletSmall(
                                                                              context))
                                                                  ? rowAlignment
                                                                  : MainAxisAlignment
                                                                      .center,
                                                              children:
                                                                  rowItems,
                                                            );
                                                          });
                                                    });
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
                                                      Provider.of<
                                                              CompanyProvider>(
                                                          context);

                                                  filteredCompanyCourses =
                                                      companyProvider.allCourses
                                                          .where((course) =>
                                                              course.fullname
                                                                  .toLowerCase()
                                                                  .contains(
                                                                      searchText))
                                                          .toList();

                                                  if (filteredCompanyCourses
                                                      .isNotEmpty) {
                                                    return LayoutBuilder(
                                                        builder: (context,
                                                            constraints) {
                                                      int totalRows =
                                                          (filteredCompanyCourses
                                                                      .length /
                                                                  courseCountPerRow)
                                                              .ceil();

                                                      return ListView.builder(
                                                          itemCount: totalRows,
                                                          itemBuilder: (context,
                                                              rowIndex) {
                                                            int startIndex =
                                                                rowIndex *
                                                                    courseCountPerRow;
                                                            int endIndex =
                                                                (rowIndex + 1) *
                                                                    courseCountPerRow;
                                                            endIndex = endIndex >
                                                                    filteredCompanyCourses
                                                                        .length
                                                                ? filteredCompanyCourses
                                                                    .length
                                                                : endIndex;

                                                            int itemsInRow =
                                                                endIndex -
                                                                    startIndex;
                                                            MainAxisAlignment
                                                                rowAlignment;
                                                            if (itemsInRow ==
                                                                courseCountPerRow) {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .spaceBetween;
                                                            } else if (itemsInRow ==
                                                                2) {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .spaceBetween;
                                                            } else {
                                                              rowAlignment =
                                                                  MainAxisAlignment
                                                                      .start;
                                                            }

                                                            List<Widget>
                                                                rowItems =
                                                                List.generate(
                                                                    itemsInRow,
                                                                    (i) {
                                                              final courseIndex =
                                                                  startIndex +
                                                                      i;
                                                              final token =
                                                                  companyProvider
                                                                      .getToken();
                                                              return CourseCardPage(
                                                                onPressed:
                                                                    (courseId,
                                                                        fullName) {
                                                                  toggleShowSecondWindow(
                                                                      courseId,
                                                                      fullName);
                                                                },
                                                                courseData:
                                                                    filteredCompanyCourses[
                                                                        courseIndex],
                                                                token: token,
                                                                enrolProvider:
                                                                    enrolProvider,
                                                              );
                                                            });

                                                            if (itemsInRow ==
                                                                2) {
                                                              rowItems.add(SizedBox(
                                                                  width:
                                                                      courseCardWidth));
                                                            }

                                                            return Row(
                                                              mainAxisAlignment: !(AppResponsive
                                                                          .isMobile(
                                                                              context) ||
                                                                      AppCustomResponsive
                                                                          .isTabletSmall(
                                                                              context))
                                                                  ? rowAlignment
                                                                  : MainAxisAlignment
                                                                      .center,
                                                              children:
                                                                  rowItems,
                                                            );
                                                          });
                                                    });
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
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 18),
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
      margin: AppResponsive.isDesktop(context)
          ? const EdgeInsets.symmetric(horizontal: 15)
          : const EdgeInsets.only(left: 0, right: 15.0),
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
            width: 47,
            height: 47,
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              color: AppResponsive.isMobile(context)
                  ? AppColors.white
                  : AppColors.antiflashWhite,
              shape: RoundedRectangleBorder(
                side:
                    const BorderSide(width: 1, color: AppColors.lavanderLight),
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
