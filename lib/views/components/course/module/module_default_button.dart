import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppText;

// ignore: must_be_immutable
class ModuleDefaultButton extends StatelessWidget {
  final String commonButtonText;
  Color? textColor;
  Color? buttonColor;
  Color borderColor;
  final VoidCallback onPressed;

  ModuleDefaultButton({
    required this.commonButtonText,
    this.textColor,
    this.buttonColor,
    required this.borderColor,
    required this.onPressed,
    Key? key,
    required TextStyle style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: buttonColor,
        side: BorderSide(color: borderColor),
        textStyle: AppText.title_16_5.copyWith(
          color: textColor,
        ),
        fixedSize: const Size(240, 46),
        elevation: 0,
      ),
      child: Text(commonButtonText),
    );
  }
}
