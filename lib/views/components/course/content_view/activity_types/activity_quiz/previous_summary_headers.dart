import 'package:flutter/material.dart';

import 'package:hslms/common/config/app_packages.dart'
    show AppColors, AppResponsive, AppString, HeaderItem;

class PreviousSummaryHeaders extends StatelessWidget {
  final double overallGrade;
  final double totalMarks;

  const PreviousSummaryHeaders({
    super.key,
    required this.overallGrade,
    required this.totalMarks,
  });

  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: AppResponsive.isDesktop(context)
          ? const {
              0: FlexColumnWidth(0.9),
              1: FlexColumnWidth(3.1),
              2: FlexColumnWidth(1),
              3: FlexColumnWidth(1),
              4: FlexColumnWidth(1.4),
              // 5: FlexColumnWidth(3),
            }
          : const {
              0: FlexColumnWidth(1.4),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(2.1),
            },
      children: [
        TableRow(
          decoration: const BoxDecoration(color: AppColors.antiflashWhite),
          children: [
            const TableCell(
              child: HeaderItem(
                text: AppString.attempt,
                centered: true,
              ),
            ),
            const TableCell(
              child: HeaderItem(
                text: AppString.state,
              ),
            ),
            if (AppResponsive.isDesktop(context))
              TableCell(
                child: HeaderItem(
                  text: '${AppString.marks} / $totalMarks',
                  centered: true,
                ),
              ),
            TableCell(
              child: HeaderItem(
                text: '${AppString.grade} / $overallGrade',
                centered: true,
              ),
            ),
            const TableCell(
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
