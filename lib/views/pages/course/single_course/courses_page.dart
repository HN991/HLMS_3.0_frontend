import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show ContentViewPage, CourseDetailsPage;

class CoursesPage extends StatefulWidget {
  const CoursesPage({Key? key}) : super(key: key);

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  bool showSecondWindow = true;

  void toggleShowSecondWindow() {
    setState(() {
      showSecondWindow = !showSecondWindow;
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: showSecondWindow
          ? SingleChildScrollView(
              child: SizedBox(
                child: CourseDetailsPage(
                    tabController: _tabController,
                    onPressed: toggleShowSecondWindow),
              ),
            )
          : const ContentViewPage(),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
