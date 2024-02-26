import 'package:flutter/material.dart';

class UserFullName extends StatelessWidget {
  final String userFullName;
  final Color fullNameColor;
  final TextStyle fontStyle;
  final bool? enableGesture; // To show clipped username in full

  const UserFullName({
    Key? key,
    required this.userFullName,
    required this.fullNameColor,
    required this.fontStyle,
    this.enableGesture,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return enableGesture == true
        ? Tooltip(
            message: userFullName,
            child: GestureDetector(
              child: _buildUserFullName(),
            ),
          )
        : _buildUserFullName();
  }

  Widget _buildUserFullName() {
    return Text(
      userFullName,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.clip,
      style: TextStyle(
        color: fullNameColor,
        fontSize: fontStyle.fontSize,
        fontWeight: fontStyle.fontWeight,
      ),
    );
  }
}
