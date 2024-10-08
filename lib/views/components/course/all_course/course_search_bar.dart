import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, AppText;

class CourseSearchBar extends StatefulWidget {
  final TextEditingController searchController;
  final VoidCallback onClear;

  const CourseSearchBar({
    super.key,
    required this.searchController,
    required this.onClear,
  });

  @override
  State<CourseSearchBar> createState() => _CourseSearchBarState();
}

class _CourseSearchBarState extends State<CourseSearchBar> {
  @override
  Widget build(BuildContext context) {
    bool isMobileTab =
        AppResponsive.isMobile(context) || AppResponsive.isTablet(context);

    return Padding(
      padding: !AppResponsive.isMobile(context)
          ? const EdgeInsets.all(16.0)
          : const EdgeInsets.fromLTRB(14.0, 10.0, 8.0, 8.0),
      child: TextField(
        controller: widget.searchController,
        style: AppText.title_14_1,
        decoration: InputDecoration(
          fillColor: AppResponsive.isDesktop(context)
              ? AppColors.antiflashWhite
              : AppResponsive.isTablet(context)
                  ? AppColors.stoicWhite
                  : AppColors.aquaHaze,
          filled: true,
          hintText: AppString.findCourse,
          hintStyle: AppText.title_14_1.copyWith(color: AppColors.frenchGrey),
          prefixIcon: const Icon(Icons.search_rounded,
              color: AppColors.frenchGrey, size: 23.0),
          suffixIcon: widget.searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  onPressed: widget.onClear,
                )
              : null,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color:
                    !isMobileTab ? AppColors.lavanderLight : AppColors.aquaHaze,
                width: 1.0),
            borderRadius: const BorderRadius.all(Radius.circular(50)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: !isMobileTab ? AppColors.linkWater : AppColors.aquaHaze,
                width: 1.0),
            borderRadius: const BorderRadius.all(Radius.circular(50)),
          ),
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
              horizontal: 20.0, vertical: !isMobileTab ? 16.0 : 14.0),
        ),
      ),
    );
  }
}
