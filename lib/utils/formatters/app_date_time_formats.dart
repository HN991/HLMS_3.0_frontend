import 'package:intl/intl.dart';

class AppDateTimeFormats {
  // Date formats
  static const String dateEDMMMM = 'E d MMMM';
  static const String dateEDMM = 'E d MM';

  static String formatDate(String dateString, String format) {
    final dateConvert = DateTime.parse(dateString);
    return DateFormat(format).format(dateConvert);
  }

  //Define methods for date formats
  static String formatDateEDMMMM(String dateString) {
    return formatDate(dateString, dateEDMMMM);
  }

  static String formatDateEDMM(String dateString) {
    return formatDate(dateString, dateEDMM);
  }

  static String formatTimestampToReadableDate(int timestamp) {
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return formatDate(dateTime.toString(), dateEDMM);
  }
}
