import 'package:flutter/material.dart';
import 'package:hslms/data/sample_data/models/all_course_data/category.dart';

class CategoryProvider extends ChangeNotifier {
  final List<Category> _categoryList = [
    Category(
      id: 1,
      name: 'Self Learning',
      parent: 0,
      path: "/1",
      children: [
        Category(
          id: 9,
          name: 'cat 1',
          parent: 1,
          path: "/1/9",
          children: [
            Category(
              id: 10,
              name: 'cat2',
              parent: 9,
              path: "/1/9/10",
            )
          ],
        ),
        Category(
          id: 11,
          name: 'cat n',
          parent: 1,
          path: "/1/9",
          children: [],
        )
      ],
    ),
    Category(
      id: 5,
      name: 'Learning Management Organisation',
      parent: 0,
      path: "/5",
    ),
    Category(
      id: 6,
      name: 'LDS Engineers Organisation',
      parent: 0,
      path: "/6",
    ),
    Category(
      id: 7,
      name: 'Sai Enterprises LTD',
      parent: 0,
      path: "/7",
    ),
    Category(
      id: 8,
      name: 'LDS trading',
      parent: 0,
      path: "/8",
    ),
  ];

  List<Category> get categoryList => _categoryList;

  // Add methods to update categoryList as per your requirement

  // For example:
  // void updateCategoryList(List<Category> newList) {
  //   _categoryList = newList;
  //   notifyListeners();
  // }
}
