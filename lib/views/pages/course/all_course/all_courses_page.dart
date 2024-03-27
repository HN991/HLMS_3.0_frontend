import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show
        AllCourseBanner,
        AppColors,
        AppString,
        AppText,
        CategoryProvider,
        CategoryTileWidget,
        CoursesPage,
        CouserListPage;

class AllCoursesPage extends StatefulWidget {
  const AllCoursesPage({super.key});

  @override
  State<AllCoursesPage> createState() => _AllCoursesPageState();
}

class _AllCoursesPageState extends State<AllCoursesPage> {
  bool showSecondWindow = false;

  void toggleShowSecondWindow() {
    setState(() {
      showSecondWindow = !showSecondWindow;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                                    contentPadding:
                                        EdgeInsets.symmetric(horizontal: 20.0),
                                  ),
                                  onChanged: (value) {
                                    // Handle search functionality here
                                  },
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 20, right: 60),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  // decoration: BoxDecoration(
                                  //     border: Border.all(
                                  //       color: const Color(0xffE3E3F0),
                                  //     ),
                                  //     borderRadius: BorderRadius.circular(10)),
                                  height: 610,
                                  child: ChangeNotifierProvider(
                                    create: (context) => CategoryProvider(),
                                    child: const CategoryTileWidget(),
                                  )),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(right: 50),
                            // decoration: BoxDecoration(
                            //   border: Border.all(color: Colors.black),
                            // ),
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
                                      Text(
                                        ' - 907',
                                        style: AppText.title_32_0.copyWith(
                                            color: AppColors.frenchGrey),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                    child: CouserListPage(
                                        onPressed: toggleShowSecondWindow))
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            )
          : const CoursesPage(),
    );
  }
}
