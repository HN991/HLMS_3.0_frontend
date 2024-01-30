import 'package:flutter/material.dart';
import 'package:hslms/style/app_text.dart';

class SocialWallPage extends StatelessWidget {
  const SocialWallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Social Wall', style: AppText.title16_2,),
    );
  }
}