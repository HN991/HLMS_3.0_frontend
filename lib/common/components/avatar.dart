import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String imgUrl;
  final double size;
  final dynamic bgColor;
  final bool? showBorder;

  const Avatar({
    super.key,
    required this.imgUrl,
    required this.size,
    this.bgColor,
    this.showBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder ?? false
            ? Border.all(
                width: 3,
                style: BorderStyle.solid,
                color: Colors.white,
              )
            : null,
        color: bgColor is Color ? bgColor : null,
        gradient: bgColor is Gradient ? bgColor : null,
        image: DecorationImage(
          image: AssetImage(imgUrl),
        ),
      ),
    );
  }
}
