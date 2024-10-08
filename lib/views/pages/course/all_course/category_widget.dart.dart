import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppText, CourseModel;

class CategoryWidget extends StatefulWidget {
  final CourseModel category;
  final int indentationLevel;
  final int selectedCategoryId;
  final Function(int) onTap;

  const CategoryWidget({
    super.key,
    required this.category,
    required this.indentationLevel,
    required this.selectedCategoryId,
    required this.onTap,
  });

  @override
  State<CategoryWidget> createState() => _CategoryExpansionTileState();
}

class _CategoryExpansionTileState extends State<CategoryWidget> {
  bool _isExpanded = true;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.indentationLevel == 0;
  }

  @override
  Widget build(BuildContext context) {
    List<CourseModel>? children = widget.category.children;
    String? title = widget.category.name;
    int? courseCount = widget.category.coursecount;
    int? categoryId = widget.category.id;
    bool showExpansionIcon =
        children != null && children.isNotEmpty && widget.indentationLevel == 0;
    bool isLastItem = children == null || children.isEmpty;
    bool isSelected = categoryId == widget.selectedCategoryId;

    bool isMobile =
        AppResponsive.isMobile(context) || AppResponsive.isTablet(context);

    return GestureDetector(
      onTap: () {
        if (children != null && children.isNotEmpty) {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        }
        widget.onTap(categoryId);
      },
      child: Column(
        children: [
          if (isMobile)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(
                  color: AppColors.white,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ListTile(
                title: Padding(
                  padding: EdgeInsets.only(
                    right: isLastItem && !showExpansionIcon ? 36.0 : 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          '$title',
                          style: isSelected
                              ? AppText.title_14_5.copyWith(
                                  color: AppColors.blue,
                                )
                              : AppText.title_14_5.copyWith(
                                  color: AppColors.bodyText,
                                ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                      Text(
                        courseCount.toString(),
                        style: TextStyle(
                          color:
                              isSelected ? AppColors.blue : AppColors.bodyText,
                          fontSize: 14.0,
                        ),
                      ),
                    ],
                  ),
                ),
                trailing: children != null && children.isNotEmpty
                    ? _isExpanded
                        ? Icon(
                            Icons.arrow_back_ios,
                            color: isSelected
                                ? AppColors.blue
                                : AppColors.frenchGrey,
                            size: 18.0,
                          )
                        : Icon(
                            Icons.arrow_forward_ios,
                            color: isSelected
                                ? AppColors.blue
                                : AppColors.frenchGrey,
                            size: 18.0,
                          )
                    : null,
              ),
            )
          else
            ListTile(
              contentPadding: EdgeInsets.only(
                left: 16.0 * widget.indentationLevel,
                right: isLastItem && !showExpansionIcon ? 37.0 : 5,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      '$title',
                      style: isSelected
                          ? AppText.title_14_5.copyWith(
                              color: AppColors.blue,
                            )
                          : AppText.title_14_5.copyWith(
                              color: AppColors.bodyText,
                            ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                  Text(
                    courseCount.toString(),
                    style: TextStyle(
                      color: isSelected ? AppColors.blue : AppColors.bodyText,
                      fontSize: 14.0,
                    ),
                  )
                ],
              ),
              trailing: children != null && children.isNotEmpty
                  ? _isExpanded
                      ? Icon(
                          Icons.expand_less,
                          color: isSelected
                              ? AppColors.blue
                              : AppColors.frenchGrey,
                          size: 18.0,
                        )
                      : Icon(
                          Icons.expand_more,
                          color: isSelected
                              ? AppColors.blue
                              : AppColors.frenchGrey,
                          size: 18.0,
                        )
                  : null,
            ),
          if (_isExpanded && children != null && children.isNotEmpty)
            ...children.asMap().entries.map<Widget>((entry) {
              CourseModel child = entry.value;
              return CategoryWidget(
                category: child,
                indentationLevel: widget.indentationLevel + 1,
                selectedCategoryId: widget.selectedCategoryId,
                onTap: widget.onTap,
              );
            }),
        ],
      ),
    );
  }
}
