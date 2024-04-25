import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:hslms/common/config/app_packages.dart'
    show Category, CategoryProvider, AppText, AppColors;

class CategoryTileWidget extends StatelessWidget {
  const CategoryTileWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);

    return ListView.builder(
      itemCount: categoryProvider.categoryList.length,
      itemBuilder: (context, index) {
        var categorys = categoryProvider.categoryList[index];
        return _buildTile(
            context, categorys, 0); // Start with 0 indentation level
      },
    );
  }

  Widget _buildTile(
      BuildContext context, Category entry, int indentationLevel) {
    List<Category> children = entry.children;
    String title = entry.name;
    if (children.isNotEmpty) {
      return ExpansionTile(
        shape: const StarBorder(side: BorderSide.none),
        title: Padding(
          padding: EdgeInsets.only(left: 16.0 * indentationLevel),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(title),
              Text(
                children.length.toString(),
                style: AppText.title_12_3,
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.expand_more),
        children: children.map<Widget>((child) {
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
          child: Text(title),
        ),
      );
    }
  }
}
