import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, CoursePageResponsive;

class ModuleDefaultButton extends StatelessWidget {
  final String commonButtonText;
  final Color? textColor;
  final Color? buttonColor;
  final Color borderColor;
  final VoidCallback onPressed;
  final double fontSize;
  final TextStyle style;

  const ModuleDefaultButton({
    required this.commonButtonText,
    this.textColor,
    this.buttonColor,
    required this.borderColor,
    required this.onPressed,
    required this.fontSize,
    required this.style,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CoursePageResponsive responsive = CoursePageResponsive();
    final double buttonHeight = responsive.getDefultButtonHeight(context);
    final double buttonWidth = responsive.getDefultButtonWidth(context);

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: buttonColor,
        side: BorderSide(color: borderColor),
        textStyle: style.copyWith(color: textColor, fontSize: fontSize),
        minimumSize: Size(buttonWidth, buttonHeight),
        padding: EdgeInsets.symmetric(
            vertical: AppResponsive.isMobile(context) ? 5 : 10.0,
            horizontal: 20.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        elevation: 0,
      ),
      child: Container(
        width: buttonWidth,
        height: buttonHeight,
        alignment: Alignment.center,
        child: Text(commonButtonText),
      ),
    );
  }
}
