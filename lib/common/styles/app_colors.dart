import 'package:flutter/material.dart';

class AppColors {
  static const white = Color(0xffFFFFFF);
  static const blue = Color(0xff1785EC);
  static const red = Color(0xFFF44336);
  static const yellow = Color(0xFFFFEB3B);

  static const background = Color(0xffF5F6FA);
  static const bodyText = Color(0xff414859);
  static const spaceCadet = Color(0xff26263A);
  static const cleanPurple = Color(0xffB93679);
  static const lavanderLight = Color(0xffDFE2EC);
  static const frenchGrey = Color(0xff9BA2B2);
  static const backgroundGrey = Color(0xffEEF2FF);
  static const commonBlue = Color(0xff1785EC);
  static const unselectedGrey = Color(0xff7C7CA0);

//Liner Gradient Colors
  static const linearGradient1 = LinearGradient(
    colors: [
      Color(0xffB5E9FA),
      Color(0xff0094FF),
    ],
  );
  static const linearGradient2 = LinearGradient(
    colors: [
      Color(0xffE62A28),
      Color(0xffFFB803),
    ],
  );
  static const linearGradient3 = LinearGradient(
    colors: [
      Color(0xFFE64A28),
      Color(0xFFFFB700),
    ],
  );
  static const linearGradient4 = LinearGradient(
    begin: AlignmentDirectional(0, 5),
    end: Alignment.bottomLeft,
    colors: [
      Color.fromRGBO(206, 35, 83, 1),
      Color.fromRGBO(23, 108, 236, 1),
    ],
  );
}
