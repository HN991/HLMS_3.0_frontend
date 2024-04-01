import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show CourseModel;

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
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    List<CourseModel>? children = widget.category.children;
    String? title = widget.category.name;
    int? courseCount = widget.category.coursecount;
    int? categoryId = widget.category.id;
    bool showExpansionIcon =
        children != null && children.isNotEmpty && widget.indentationLevel == 0;
    bool isLastItem = children == null || children.isEmpty;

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
          ListTile(
            title: Padding(
              padding: EdgeInsets.only(
                left: 16.0 * widget.indentationLevel,
                right: isLastItem && !showExpansionIcon ? 36.0 : 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text('($categoryId) $title'),
                  Text(courseCount.toString()),
                ],
              ),
            ),
            trailing: children != null && children.isNotEmpty
                ? _isExpanded
                    ? const Icon(Icons.expand_less)
                    : const Icon(Icons.expand_more)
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
            }).toList(),
        ],
      ),
    );
  }
}
