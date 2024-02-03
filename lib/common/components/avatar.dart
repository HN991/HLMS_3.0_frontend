import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String imgUrl;
  final double size;
  final Color? bgColor;
  const Avatar({
    super.key,
    required this.imgUrl,
    required this.size,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bgColor,
        image: DecorationImage(
          image: AssetImage(
            imgUrl,
          ),
        ),
      ),
    );
  }
}
