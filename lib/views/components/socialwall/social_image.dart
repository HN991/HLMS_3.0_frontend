import 'package:flutter/material.dart';

class SocialImage extends StatelessWidget {
  const SocialImage({
    super.key,
    required this.postBodyImage,
  });

  final String? postBodyImage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 8, right: 8.0),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Image.network(
            postBodyImage!,
            width: 320,
            alignment: Alignment.topLeft,
            fit: BoxFit.cover,
          )),
    );
  }
}
