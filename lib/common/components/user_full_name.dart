import 'package:flutter/material.dart';

class UserFullName extends StatelessWidget {
  final String userFullName;
  final Color fullNameColor;
  final TextStyle fontStyle;

  const UserFullName({
    Key? key,
    required this.userFullName,
    required this.fullNameColor,
    required this.fontStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      userFullName,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: fullNameColor,
        fontSize: fontStyle.fontSize,
        fontWeight: fontStyle.fontWeight,
      ),
    );
  }
}
