import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show CoursePageResponsive;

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
    Key? key,
  }) : super(key: key);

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
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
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
