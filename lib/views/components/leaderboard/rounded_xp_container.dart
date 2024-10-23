import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppCustomResponsive, AppNumberFormats, AppResponsive;

class RoundedXpContainer extends StatelessWidget {
  final double xpContainerHeight;
  final double xpContainerWidth;
  final dynamic xpContainerColor;
  final int xpValue;
  final TextStyle xpFontStyle;
  final String flashIconUrl;

  const RoundedXpContainer({
    super.key,
    required this.xpContainerHeight,
    required this.xpContainerWidth,
    this.xpContainerColor,
    required this.xpValue,
    required this.flashIconUrl,
    required this.xpFontStyle,
  });

  @override
  Widget build(BuildContext context) {
    bool isMobileTab = AppResponsive.isMobile(context) ||
        AppCustomResponsive.isTabletSmall(context);

    return Container(
      height: xpContainerHeight,
      width: xpContainerWidth,
      decoration: BoxDecoration(
        gradient: xpContainerColor is Gradient ? xpContainerColor : null,
        color: xpContainerColor is Color ? xpContainerColor : null,
        borderRadius: const BorderRadius.all(Radius.circular(100.0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            flashIconUrl,
            width: !isMobileTab ? 20.0 : 18.0,
            height: !isMobileTab ? 20.0 : 18.0,
          ),
          const SizedBox(width: 3.0),
          Text(
            AppNumberFormats.numberFormatMBTQ(xpValue),
            style: TextStyle(
              color: AppColors.white,
              fontSize: xpFontStyle.fontSize,
              fontWeight: xpFontStyle.fontWeight,
            ),
          ),
        ],
      ),
    );
  }
}
