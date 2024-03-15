import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final VoidCallback onTap;
  final String imageUrl;
  final double size;
  const RoundButton({
    super.key,
    required this.onTap,
    required this.imageUrl,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Material(
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            width: size,
            height: size,
            child: Image(
              image: NetworkImage(imageUrl),
            ),
          ),
        ),
      ),
    );
  }
}
