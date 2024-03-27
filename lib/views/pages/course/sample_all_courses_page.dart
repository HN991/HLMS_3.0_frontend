import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppFutureBuilder,
        AppProviders,
        AppString,
        AppText,
        CompanyProvider,
        CourseModel,
        CourseProvider;

class SampleAllCoursesPage extends StatelessWidget {
  const SampleAllCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getAppProviders(),
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 16, bottom: 10),
              child: Text(
                'All Courses for testing purposes', // Not added to the AppString because this is a sample page
                style: AppText.title_30_7,
              ),
            ),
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
                        border: Border.all(color: AppColors.antiflashWhite),
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: TextField(
                            style: AppText.title_14_1,
                            decoration: const InputDecoration(
                              hintText: AppString.search,
                              prefixIcon: Icon(Icons.search_rounded),
                              border: OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(50))),
                              isDense: true,
                              contentPadding:
                                  EdgeInsets.symmetric(horizontal: 20.0),
                            ),
                            onChanged: (value) {
                              // Handle search functionality here
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, right: 60),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {},
                                child: const Text(AppString.allCourses),
                              ),
                              const Text('907')
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 15),
                          height: 680,
                          child: const CategoryTestTileWidget(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 50),
                      decoration: const BoxDecoration(
                          // border: Border.all(color: Colors.black),
                          ),
                      child: const Column(
                        children: [
                          Expanded(
                            child: SingleCourseContainer(),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleCourseContainer extends StatelessWidget {
  const SingleCourseContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Builder(
        builder: (context) {
          final companyProvider = Provider.of<CompanyProvider>(context);
          return AppFutureBuilder(
            fetchData: () => companyProvider.fetchCompanyData(),
            successBuilder: () {
              if (companyProvider.allCourses.isNotEmpty) {
                return ListView.builder(
                  itemCount: companyProvider.allCourses.length,
                  itemBuilder: (context, index) {
                    final course = companyProvider.allCourses[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 4.0),
                      child: SizedBox(
                        height: 100,
                        child: Card(
                          color: AppColors.denimBlue,
                          child: InkWell(
                            onTap: () {},
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(8.0),
                              title: Text(
                                '${course.fullname} (${course.id})',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              subtitle: const Text(
                                'shortname',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              } else {
                return const Center(
                  child: Text(
                      'No data available'), // Not added to the AppString because this is a sample page
                );
              }
            },
            errorBuilder: (error) => Text('Error: $error'),
          );
        },
      ),
    );
  }
}

class CategoryTestTileWidget extends StatelessWidget {
  const CategoryTestTileWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      final courseProvider = Provider.of<CourseProvider>(context);
      return AppFutureBuilder(
        fetchData: () => courseProvider.fetchCourseData(),
        successBuilder: () {
          if (courseProvider.allCategories.isNotEmpty) {
            return ListView.builder(
              itemCount: courseProvider.allCategories.length,
              itemBuilder: (context, index) {
                final category = courseProvider.allCategories[index];
                return _buildTile(context, category, 0);
              },
            );
          } else {
            return const Center(
              child: Text(
                  'No data available'), // Not added to the AppString because this is a sample page
            );
          }
        },
        errorBuilder: (error) => Text('Error: $error'),
      );
    });
  }

  Widget _buildTile(
      BuildContext context, CourseModel entry, int indentationLevel) {
    List<CourseModel>? children = entry.children;
    String? title = entry.name;
    int? courseCount = entry.coursecount;

    if (children != null && children.isNotEmpty) {
      return ExpansionTile(
        shape: const StarBorder(
          side: BorderSide.none,
        ),
        title: Padding(
          padding: EdgeInsets.only(left: 16.0 * indentationLevel),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                title!,
              ),
              Text(
                courseCount.toString(),
                style: AppText.title_12_3,
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.expand_more),
        children: children.asMap().entries.map<Widget>((entry) {
          // int index = entry.key;
          CourseModel child = entry.value;
          return _buildTile(context, child, indentationLevel + 1);
        }).toList(),
      );
    } else {
      return ExpansionTile(
        collapsedIconColor: AppColors.transparent,
        shape: const StarBorder(side: BorderSide.none),
        iconColor: AppColors.transparent,
        title: Padding(
          padding: EdgeInsets.only(left: 16.0 * indentationLevel),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(title!),
              Text(
                courseCount.toString(),
                style: AppText.title_12_3,
              ),
            ],
          ),
        ),
      );
    }
  }
}
