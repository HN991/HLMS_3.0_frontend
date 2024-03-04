import 'package:flutter/material.dart';

class CourseBanner extends StatelessWidget {
  const CourseBanner({
    super.key,
    required this.imageUrl,
  });

  final String imageUrl;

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
        child: Image.asset(
          imageUrl,
          height: 150, // Adjust the height as needed
          width: double.infinity,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
