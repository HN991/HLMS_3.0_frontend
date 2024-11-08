import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show ContentViewPage, CourseDetailsPage;

class CoursesPage extends StatefulWidget {
  final int courseId;
  final String? fullName;

  const CoursesPage({
    super.key,
    required this.courseId,
    this.fullName,
  });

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
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: showSecondWindow
          ? SingleChildScrollView(
              child: SizedBox(
                child: CourseDetailsPage(
                  tabController: _tabController,
                  onPressed: toggleShowSecondWindow,
                  courseId: widget.courseId,
                  fullName: widget.fullName,
                ),
              ),
            )
          : ContentViewPage(
              courseId: widget.courseId,
              fullName: widget.fullName,
              onPressed:() {
                setState(() {
                  showSecondWindow = true;
                });

              },
            ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
