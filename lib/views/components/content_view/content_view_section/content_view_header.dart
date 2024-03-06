import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppResponsive, AppColors, AppText;

class ContentViewHeader extends StatelessWidget {
  const ContentViewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppResponsive.isDesktop(context)
          ? const EdgeInsets.only(bottom: 10)
          : const EdgeInsets.all(0),
      color: AppColors.white,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          //header
          Expanded(
            child: Text('Paxos and Raft', style: AppText.title_30_7),
          ),
          //toggle buttons
        ],
      ),
    );
  }
}
