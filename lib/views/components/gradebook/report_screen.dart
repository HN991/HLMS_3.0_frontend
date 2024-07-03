import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppString,
        AppText,
        CleanCalendarController,
        Layout,
        ScrollableCleanCalendar;

class ReportScreen extends StatelessWidget {
  const ReportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    DateTime? selectedFirst;
    DateTime? selectedSecond;
    final TextEditingController fromDateController = TextEditingController();
    final TextEditingController toDateController = TextEditingController();

    final DateTime today = DateTime.now();
    final DateTime thisWeek = today.subtract(const Duration(days: 7));

    String formatDate(DateTime date) {
      String month = '';
      switch (date.month) {
        case 1:
          month = AppString.jan;
          break;
        case 2:
          month = AppString.feb;
          break;
        case 3:
          month = AppString.mar;
          break;
        case 4:
          month = AppString.apr;
          break;
        case 5:
          month = AppString.may;
          break;
        case 6:
          month = AppString.jun;
          break;
        case 7:
          month = AppString.jul;
          break;
        case 8:
          month = AppString.aug;
          break;
        case 9:
          month = AppString.sep;
          break;
        case 10:
          month = AppString.oct;
          break;
        case 11:
          month = AppString.nov;
          break;
        case 12:
          month = AppString.dec;
          break;
      }

      String day = '${date.day}';
      if (date.day == 1 || date.day == 21 || date.day == 31) {
        day += AppString.st;
      } else if (date.day == 2 || date.day == 22) {
        day += AppString.nd;
      } else if (date.day == 3 || date.day == 23) {
        day += AppString.rd;
      } else {
        day += AppString.th;
      }

      return '$month $day ${date.year}';
    }

    final calendarController = CleanCalendarController(
      minDate: DateTime.now().subtract(const Duration(days: 7)),
      maxDate: DateTime.now().add(const Duration(days: 365)),
      onRangeSelected: (firstDate, secondDate) {
        selectedFirst = firstDate;
        fromDateController.text = formatDate(selectedFirst!);

        if (secondDate != null) {
          selectedSecond = secondDate;
          toDateController.text = formatDate(selectedSecond!);
        }
      },
      onDayTapped: (date) {
        // Handle day tapped
      },
      weekdayStart: DateTime.monday,
    );

    return Container(
      width: 500,
      height: 900,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  AppString.downloadMyCoursesReport,
                  style:
                      AppText.title_18_7.copyWith(color: AppColors.spaceCadet),
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close),
                color: AppColors.spaceCadet,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: 468,
            height: 81,
            decoration: BoxDecoration(
              color: AppColors.antiflashWhite,
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.pleaseNoteYourCourse,
                  style: AppText.title_14_5.copyWith(color: AppColors.bodyText),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 216,
                height: 43,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.lavanderLight)),
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppString.from,
                      style: AppText.title_14_4
                          .copyWith(color: AppColors.spaceCadet),
                    ),
                    Expanded(
                      child: TextField(
                        style: AppText.title_14_5
                            .copyWith(color: AppColors.spaceCadet),
                        textAlign: TextAlign.center,
                        controller: fromDateController,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.only(bottom: 21),
                          border: InputBorder.none,
                        ),
                        onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const ReportScreen())),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 24,
                height: 1,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.lavanderLight)),
              ),
              const SizedBox(width: 4),
              Container(
                width: 216,
                height: 43,
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.lavanderLight)),
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppString.to,
                      style: AppText.title_14_4
                          .copyWith(color: AppColors.spaceCadet),
                    ),
                    Expanded(
                      child: TextField(
                        style: AppText.title_14_5
                            .copyWith(color: AppColors.spaceCadet),
                        controller: toDateController,
                        textAlign: TextAlign.center,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.only(bottom: 21),
                          border: InputBorder.none,
                        ),
                        onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (_) => const ReportScreen())),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            // width: 390,
            width: 468,
            height: 400.0,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(4),
            ),

            child: ScrollableCleanCalendar(
              calendarController: calendarController,
              layout: Layout.BEAUTY,
              calendarCrossAxisSpacing: 0,
              spaceBetweenCalendars: 4,
              calendarMainAxisSpacing: 0,
              spaceBetweenMonthAndCalendar: 0,
              showWeekdays: false,
              monthTextAlign: TextAlign.left,
              daySelectedBackgroundColor: AppColors.blue,
              daySelectedBackgroundColorBetween: AppColors.aliceBlue,
              dayRadius: 100,
            ),
          ),
          Container(
            // width: 390,
            width: 468,
            height: 216,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(4),
              border: const Border(
                top: BorderSide(
                  color: AppColors.lavanderLight,
                  width: 2,
                ),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppString.suggestions,
                  style:
                      AppText.title_14_7.copyWith(color: AppColors.spaceCadet),
                ),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: [
                    Flexible(
                      flex: 0,
                      child: Container(
                        width: 120,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(1000),
                          border: Border.all(
                            color: AppColors.lavanderLight,
                            width: 1,
                          ),
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(AppString.today,
                                    style: AppText.title_14_5
                                        .copyWith(color: AppColors.bodyText)),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                    // '10 March 2024',
                                    formatDate(today),
                                    style: AppText.title_12_4
                                        .copyWith(color: AppColors.bodyText)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      flex: 0,
                      child: Container(
                        width: 220,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.aliceBlue,
                          borderRadius: BorderRadius.circular(1000),
                          border: Border.all(
                            color: AppColors.aliceBlue,
                            width: 1,
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(AppString.thisWeek,
                                    style: AppText.title_14_5
                                        .copyWith(color: AppColors.blue)),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                    // '9 March 2024 - 15 March 2024',
                                    '${formatDate(thisWeek)} - ${formatDate(today)}',
                                    style: AppText.title_12_4
                                        .copyWith(color: AppColors.blue)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: 468,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.2), // Shadow color
                        spreadRadius: 1, // Spread radius
                        blurRadius: 2, // Blur radius
                        offset: const Offset(0, -1), // Offset
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        width: 167,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: AppColors.lavanderLight,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(AppString.cancel,
                                style: AppText.title_16_5
                                    .copyWith(color: AppColors.bodyText))
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        width: 167,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              AppString.downloadReport,
                              style: AppText.title_16_5
                                  .copyWith(color: AppColors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
