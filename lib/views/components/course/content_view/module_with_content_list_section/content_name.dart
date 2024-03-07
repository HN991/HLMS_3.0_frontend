import 'package:flutter/material.dart';

class ContentName extends StatelessWidget {
  final Widget name;
  const ContentName({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Row(
        children: [name],
      ),
    );
  }
}
