import 'package:flutter/material.dart';

class AppCustomResponsive extends StatelessWidget {
  final Widget? mobileSmall;
  final Widget? mobileMedium;
  final Widget mobileLarge;
  final Widget? tabletSmall;
  final Widget? tabletMedium;
  final Widget? tabletLarge;
  final Widget? laptopSmall;
  final Widget? laptopMedium;
  final Widget laptopLarge;
  final Widget? monitor;

  const AppCustomResponsive({
    super.key,
    this.mobileSmall,
    this.mobileMedium,
    required this.mobileLarge,
    this.tabletSmall,
    this.tabletMedium,
    this.tabletLarge,
    this.laptopSmall,
    this.laptopMedium,
    required this.laptopLarge,
    this.monitor,
  });

  // For mobile
  static bool isMobileSmall(BuildContext context) =>
      MediaQuery.of(context).size.width <= 320;

  static bool isMobileMedium(BuildContext context) =>
      MediaQuery.of(context).size.width <= 375 &&
      MediaQuery.of(context).size.width > 320;

  static bool isMobileLarge(BuildContext context) =>
      MediaQuery.of(context).size.width <= 500 &&
      MediaQuery.of(context).size.width > 375;

  // For tablet
  static bool isTabletSmall(BuildContext context) =>
      MediaQuery.of(context).size.width <= 810 &&
      MediaQuery.of(context).size.width > 500;

  static bool isTabletMedium(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1000 &&
      MediaQuery.of(context).size.width > 810;

  static bool isTabletLarge(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1280 &&
      MediaQuery.of(context).size.width > 1000;

  // For laptop
  static bool isLaptopSmall(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1440 &&
      MediaQuery.of(context).size.width > 1280;

  static bool isLaptopMedium(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1600 &&
      MediaQuery.of(context).size.width > 1440;

  static bool isLaptopLarge(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1920 &&
      MediaQuery.of(context).size.width > 1600;

  // For 4k
  static bool isMonitor(BuildContext context) =>
      MediaQuery.of(context).size.width > 1920;

  @override
  Widget build(BuildContext context) {
    if (isMonitor(context) && monitor != null) {
      return monitor!;
    } else if (isLaptopLarge(context)) {
      return laptopLarge;
    } else if (isLaptopMedium(context) && laptopMedium != null) {
      return laptopMedium!;
    } else if (isLaptopSmall(context) && laptopSmall != null) {
      return laptopSmall!;
    } else if (isTabletLarge(context) && tabletLarge != null) {
      return tabletLarge!;
    } else if (isTabletMedium(context) && tabletMedium != null) {
      return tabletMedium!;
    } else if (isTabletSmall(context) && tabletSmall != null) {
      return tabletSmall!;
    } else if (isMobileLarge(context)) {
      return mobileLarge;
    } else if (isMobileMedium(context) && mobileMedium != null) {
      return mobileMedium!;
    } else {
      return mobileSmall ?? Container();
    }
  }
}
