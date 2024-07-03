import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppString, HeaderItem;

class PreviousSummaryHeaders extends StatelessWidget {
  const PreviousSummaryHeaders({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(0.9),
        1: FlexColumnWidth(3.1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
        4: FlexColumnWidth(1.4),
        // 5: FlexColumnWidth(3),
      },
      children: const [
        TableRow(
          decoration: BoxDecoration(color: AppColors.antiflashWhite),
          children: [
            TableCell(
              child: HeaderItem(
                text: AppString.attempt,
                centered: true,
              ),
            ),
            TableCell(
              child: HeaderItem(
                text: AppString.state,
              ),
            ),
            TableCell(
              child: HeaderItem(
                text: '${AppString.marks} / 3',
                centered: true,
              ),
            ),
            TableCell(
              child: HeaderItem(
                text: '${AppString.grade} / 100',
                centered: true,
              ),
            ),
            TableCell(
              child: HeaderItem(
                text: AppString.review,
                centered: true,
              ),
            ),
            // TableCell(
            //   child: HeaderItem(
            //     text: AppString.feedback,
            //   ),
            // ),
          ],
        ),
      ],
    );
  }
}
