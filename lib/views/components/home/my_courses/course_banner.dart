import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart' show AppImages;

class CourseBanner extends StatelessWidget {
  final String imageUrl;
  final double imageHeight;
  final bool? isCourse;
  const CourseBanner({
    super.key,
    required this.imageUrl,
    required this.imageHeight,
    this.isCourse = true,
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
        child: imageUrl.isNotEmpty && imageUrl != ''
            ? Image.network(
                imageUrl,
                height: imageHeight,
                width: double.infinity,
                fit: BoxFit.fitWidth,
              )
            : Image.asset(
                isCourse == true
                    ? AppImages.courseBanner
                    : AppImages.learningpathDefault,
                height: imageHeight,
                width: double.infinity,
                fit: BoxFit.fitWidth,
              ),
      ),
    );
  }
}
