import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppRoutes, CourseDetailsPage, generateSlug;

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

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: SizedBox(
        child: CourseDetailsPage(
          tabController: _tabController,
          onPressed: () {
            final slug = generateSlug(widget.fullName!, widget.courseId);
            context.go('${AppRoutes.course}/$slug/modules',
                extra: widget.fullName);
          },
          courseId: widget.courseId,
          fullName: widget.fullName,
        ),
      ),
    ));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
