import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart'
    show
        AppColors,
        AppCustomResponsive,
        AppString,
        AppText,
        CleanCalendarController,
        GradebookPageResponsive,
        Layout,
        ScrollableCleanCalendar;

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double dateRangeBoxWidth =
        GradebookPageResponsive().getDateRangeBoxWidth(context);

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
      padding: const EdgeInsets.symmetric(vertical: 7.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    AppString.downloadMyCoursesReport,
                    style: AppText.title_18_7
                        .copyWith(color: AppColors.spaceCadet),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.close),
                  color: AppColors.frenchGrey,
                  iconSize: 27,
                  padding: const EdgeInsets.symmetric(horizontal: 0.0),
                  alignment: Alignment.topRight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              width: 468,
              height: AppCustomResponsive.isTabletSmall(context) ? 75 : 92,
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
                    style:
                        AppText.title_14_5.copyWith(color: AppColors.bodyText),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: dateRangeBoxWidth,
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
                          style: AppText.title_14_6
                              .copyWith(color: AppColors.spaceCadet),
                          textAlign: TextAlign.center,
                          controller: fromDateController,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(
                                bottom:
                                    AppCustomResponsive.isTabletSmall(context)
                                        ? 21
                                        : 16),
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
                  width: 20,
                  height: 1,
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.frenchGrey)),
                ),
                const SizedBox(width: 4),
                Container(
                  width: dateRangeBoxWidth,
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
                          style: AppText.title_14_6
                              .copyWith(color: AppColors.spaceCadet),
                          controller: toDateController,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(
                                bottom:
                                    AppCustomResponsive.isTabletSmall(context)
                                        ? 21
                                        : 16),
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
          ),
          const SizedBox(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              width: 468,
              height: 280.0,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: ScrollableCleanCalendar(
                calendarController: calendarController,
                layout: Layout.BEAUTY,
                calendarCrossAxisSpacing: 0,
                spaceBetweenCalendars: 2,
                calendarMainAxisSpacing: 0,
                spaceBetweenMonthAndCalendar: 0,
                showWeekdays: false,
                monthTextAlign: TextAlign.left,
                monthTextStyle: AppText.title_16_5,
                dayTextStyle: AppText.title_14_4,
                daySelectedBackgroundColor: AppColors.blue,
                daySelectedBackgroundColorBetween: AppColors.aliceBlue,
                dayRadius: 100,
                dayAspectRatio: 1.44,
                padding:
                    const EdgeInsets.symmetric(vertical: 14.0, horizontal: 0.0),
              ),
            ),
          ),
          Container(
            width: AppCustomResponsive.isTabletSmall(context)
                ? double.infinity
                : 468,
            height: 216,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(4),
              border: const Border(
                top: BorderSide(
                  color: AppColors.lavanderLight,
                  width: 1,
                ),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    AppString.suggestions,
                    style: AppText.title_14_7
                        .copyWith(color: AppColors.spaceCadet),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (AppCustomResponsive.isMobileLarge(context) ||
                          AppCustomResponsive.isTabletSmall(context))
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
                            padding:
                                const EdgeInsets.fromLTRB(15.0, 8.0, 15.0, 8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(AppString.today,
                                          style: AppText.title_14_5.copyWith(
                                              color: AppColors.bodyText)),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                          // '10 March 2024',
                                          formatDate(today),
                                          style: AppText.title_12_4.copyWith(
                                              color: AppColors.bodyText)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (AppCustomResponsive.isMobileLarge(context) ||
                          AppCustomResponsive.isTabletSmall(context))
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
                          padding:
                              const EdgeInsets.fromLTRB(15.0, 8.0, 15.0, 8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(AppString.thisWeek,
                                        style: AppText.title_14_5
                                            .copyWith(color: AppColors.blue)),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                        '${formatDate(thisWeek)} - ${formatDate(today)}',
                                        style: AppText.title_12_4
                                            .copyWith(color: AppColors.blue)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  width: AppCustomResponsive.isTabletSmall(context)
                      ? double.infinity
                      : 465,
                  decoration: BoxDecoration(
                    border: const Border(
                      top: BorderSide(
                        color: AppColors.lavanderLight,
                        width: 1,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withOpacity(0.05),
                        spreadRadius: 2,
                        blurRadius: 2,
                        offset: const Offset(0, -1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          width: 167,
                          height: 43,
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
                      SizedBox(
                          width: AppCustomResponsive.isMobileLarge(context) ||
                                  AppCustomResponsive.isTabletSmall(context)
                              ? 16
                              : 8),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
