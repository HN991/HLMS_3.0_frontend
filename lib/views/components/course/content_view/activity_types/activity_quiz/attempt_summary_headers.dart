import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, HeaderItem;

class AttemptSummaryHeaders extends StatelessWidget {
  const AttemptSummaryHeaders({
    super.key,
  });
 
  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(2),
      },
      children: const [
        TableRow(
            decoration: BoxDecoration(color: AppColors.antiflashWhite),
            children: [
              TableCell(
                child: HeaderItem(
                  text: AppString.question,
                  centered: true,
                ),
              ),
              TableCell(
                child: HeaderItem(
                  text: AppString.status,
                  centered: true,
                ),
              ),
            ])
      ],
    );
  }
}
