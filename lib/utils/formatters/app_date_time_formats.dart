import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

class AppDateTimeFormats {
  // Date formats
  static const String dateEDMMMM = 'E d MMMM';
  static const String dateEDMM = 'E d MM';
  static const String dateYYYYMMDD = 'yyyy-MM-dd';

  // Date-time formats
  static const String dateTimeEDMMMM = 'E d MMMM, hh:mm a';
  static const String dateTimeEDMM = 'E d MM, hh:mm a';
  static const String dateTimeYYYYMMDD = 'yyyy-MM-dd, hh:mm a';
  static const String dateTimeDDMMYY = 'dd-MM-yy, hh:mm a';
  static const String dateTimeEEEEDMMMMYYYY = 'EEEE, d MMMM yyyy, hh:mm a';

  static String formatDate(String dateString, String format) {
    final dateConvert = DateTime.parse(dateString);
    return DateFormat(format).format(dateConvert);
  }

  // Define methods for date formats
  static String formatDateEDMMMM(String dateString) {
    return formatDate(dateString, dateEDMMMM);
  }

  static String formatDateEDMM(String dateString) {
    return formatDate(dateString, dateEDMM);
  }

  static String formatdateYYYYMMDD(String dateString) {
    return formatDate(dateString, dateYYYYMMDD);
  }

  // Define methods for date-time formats
  static String formatDateTimeEDMMMM(String dateString) {
    return formatDate(dateString, dateTimeEDMMMM);
  }

  static String formatDateTimeEDMM(String dateString) {
    return formatDate(dateString, dateTimeEDMM);
  }

  static String formatDateTimeYYYYMMDD(String dateString) {
    return formatDate(dateString, dateTimeYYYYMMDD);
  }

  static String formatDateTimeEEEEDMMMMYYYY(String dateString) {
    return formatDate(dateString, dateTimeEEEEDMMMMYYYY);
  }

  static String formatTimestampToReadableDate(int timestamp) {
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return formatdateYYYYMMDD(
      dateTime.toString(),
    );
  }

  static String formatTimestampToReadableDateTime(
      int timestamp, String format) {
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return formatDate(dateTime.toString(), format);
  }

  // Duration into human-readable format
  static String formatTimeLimit(int timeInSeconds) {
    Duration duration = Duration(seconds: timeInSeconds);
    List<String> parts = [];

    if (duration.inDays > 0) {
      parts.add('${duration.inDays} ${duration.inDays == 1 ? 'day' : 'days'}');
      duration -= Duration(days: duration.inDays);
    }
    if (duration.inHours > 0) {
      parts.add(
          '${duration.inHours} ${duration.inHours == 1 ? 'hour' : 'hours'}');
      duration -= Duration(hours: duration.inHours);
    }
    if (duration.inMinutes > 0) {
      parts.add(
          '${duration.inMinutes} ${duration.inMinutes == 1 ? 'min' : 'mins'}');
      duration -= Duration(minutes: duration.inMinutes);
    }
    if (duration.inSeconds > 0) {
      parts.add(
          '${duration.inSeconds} ${duration.inSeconds == 1 ? 'sec' : 'secs'}');
    }

    return parts.join(', ');
  }

  static String formatToCustomPostTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays >= 365) {
      int years = (difference.inDays / 365).floor();
      return '${years}y';
    } else if (difference.inDays >= 7) {
      int weeks = (difference.inDays / 7).floor();
      return '${weeks}w';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return '${difference.inSeconds}s';
    }
  }

  static String formatTimeDifference(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inHours < 24) {
      // Return "time ago" if within the last 24 hours
      final formattedDate = formatDateEDMMMM(dateTime.toString());
      final timeAgo = timeago.format(dateTime);
      return '$formattedDate  .  $timeAgo';
    } else {
      // Return date and time if older than 24 hours
      final formattedDate = formatDateEDMMMM(dateTime.toString());
      final time = DateFormat('hh:mm a').format(dateTime);
      return '$formattedDate  .  $time';
    }
  }
}
