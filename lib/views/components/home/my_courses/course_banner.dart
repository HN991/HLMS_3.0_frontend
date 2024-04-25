import 'package:flutter/material.dart';

class CourseBanner extends StatelessWidget {
  final String imageUrl;
  final double imageHeight;
  const CourseBanner({
    super.key,
    required this.imageUrl,
    required this.imageHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10), topRight: Radius.circular(10)),
        child: Image.network(
          imageUrl,
          height: imageHeight, // Adjust the height as needed
          width: double.infinity,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
