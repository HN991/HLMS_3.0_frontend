import 'package:flutter/material.dart';

// Similar colors should be placed in one place except for gradient colors
class AppColors {
  static const white = Color(0xffFFFFFF);
  static const blue = Color(0xff1785EC);
  static const red = Color(0xffF44336);
  static const yellow = Color(0xffFFEB3B);
  static const black = Color(0xff000000);
  static const grey = Color(0xff9E9E9E);
  static const pink = Color(0xffE91E63);
  static const green = Color(0xff4CAF50);
  static const transparent = Color(0x00FFFFFF);

  static const lavanderLight = Color(0xffDFE2EC);
  static const aquaHaze = Color(0xffF0F3FF);
  static const stoicWhite = Color(0xffe4eaff);
  static const ghostWhite = Color(0xfff4f6ff);
  static const lightGrey = Color(0xffE4E8F6);
  static const paleGrey = Color(0xffF4F5F9);
  static const backgroundGrey = Color(0xffEEF2FF);
  static const titanWhite = Color(0xffF0EEFF);
  static const antiflashWhite = Color(0xffF5F6FA);
  static const aliceBlue = Color(0xffECF6FF);
  static const twilightBlue = Color(0xffEEFDFF);
  static const pattensBlue = Color(0xffE5F1FF);
  static const silverGray = Color(0xfff1f3f6);
  static const linkWater = Color(0xffC7CAD9);
  static const metallicSilver = Color(0xffAAA7B0);
  static const frenchGrey = Color(0xff9BA2B2);
  static const unselectedGrey = Color(0xff7C7CA0);
  static const stormGrey = Color(0xff6e738a);
  static const bodyText = Color(0xff414859);
  static const darkGrey = Color(0xff404859);
  static const spaceCadet = Color(0xff26263A);
  static const midnightExpress = Color(0xff1F2335);
  static const mediumRedViolet = Color(0xffb63f82);
  static const cleanPurple = Color(0xffB93679);
  static const pink200 = Color(0xffF48FB1);
  static const lightOrange = Color(0xffFF5C00);
  static const orangeAccent = Color(0xffFFAB40);
  static const chromeYellow = Color(0xffFCA707);
  static const jaggedIce = Color(0xffB0E7F3);
  static const denimBlue = Color(0xff7DBBF5);
  static const dodgerBlue = Color(0xff448AFF);
  static const summerSkyBlue = Color(0xff459DF0);
  static const tealishBlue = Color(0xff176CEC);
  static const ceruleanBlue = Color(0xff3643B9);
  static const greenTeal = Color(0xff05B757);
  static const mediumGreen = Color(0xff48B936);
  static const celadonGreen = Color(0xffa8e3a7);
  static const nebula = Color(0xffCEDBCD);

  static const darkOrchid = Color(0xff8F47C7);
  static const whiteSmoke = Color(0xffECEBEB);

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
      Color(0xffE64A28),
      Color(0xffFFB700),
    ],
  );
  static const linearGradient4 = LinearGradient(
    begin: AlignmentDirectional(0, 5),
    end: Alignment.bottomLeft,
    colors: [
      Color(0xffCE2353),
      Color(0xff176CEC),
    ],
  );
  static const linearGradient5 = LinearGradient(
    colors: [
      Color(0xffAE213A),
      Color(0xffB31D3C),
      Color(0xffCE0D47),
      Color(0xffDF034E),
      Color(0xffE50051),
    ],
  );

  static LinearGradient linearGradient6({bool reverse = false}) {
    const Color startColor = Color(0xff1785EC);
    const Color endColor = Color(0xffFFFFFF);

    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: reverse ? [endColor, startColor] : [startColor, endColor],
    );
  }

  static const LinearGradient linearGradient7 = LinearGradient(
    stops: [0.0, 1.0],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xffE62A28), Color(0xffFFB803)],
  );

  static const linearGradient8 = LinearGradient(
    colors: [
      Color(0xff4568dc),
      Color(0xffb06ab3),
    ],
  );

  static const linearGradient9 = LinearGradient(
    stops: [0.01, 1.0],
    end: Alignment.centerRight,
    colors: [
      Color(0xff176CEC),
      Color(0xffb06ab3),
    ],
  );
}
