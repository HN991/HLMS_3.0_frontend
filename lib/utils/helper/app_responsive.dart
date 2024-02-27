import 'package:flutter/material.dart';

class AppResponsive extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  const AppResponsive({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width <= 500;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width <= 1280 &&
      MediaQuery.of(context).size.width > 500;

  static isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > 1280;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    if (width <= 500) {
      return mobile;
    } else if (width <= 1280 && width > 500) {
      return tablet;
    } else {
      return desktop;
    }
  }
}
