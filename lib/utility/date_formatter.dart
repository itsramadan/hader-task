
// Helper function to format minutes into HH:mm
import 'package:intl/intl.dart';

String formatTime(int minutes) {
  final hours = (minutes ~/ 60).toString().padLeft(2, '0');
  final mins = (minutes % 60).toString().padLeft(2, '0');
  return "$hours:$mins";
}

extension DateFormatter on DateTime {
  /// yyyy-MM-dd
  String toYearMonthDayFormat() {
    return "${year.toString()}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}";
  }

  /// yyyy-MM-dd HH:mm: a
  String toYearMonthDayHourMinuteSecondFormat() {
    return "${year.toString()}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')} . ${DateFormat('hh:mm a').format(this)}";
  }

  /// HH:mm:ss
  String toHoursMinutesSeconds() =>
      "${this.hour} : ${this.minute} : ${this.second}";

  /// HH:mm:ss
  String toNumbersOfYears() {
    final now = DateTime.now();
    return "${now.year - this.year}";
  }

  // /// HH:mm a
  // String toHoursMinutesPer() {
  //   String lang = CustomNavigator.navigatorState.currentContext!.locale.languageCode;
  //   String hours = "${this.hour > 12 ? ((this.hour - 12).toString().length == 1 ? "0${this.hour - 12}" : this.hour - 12) : this.hour}";
  //   if(lang == "ar") {
  //     return "${this.minute} : $hours ${this.hour > 12 ? "م" : "ص"}";
  //   } else {
  //     return "$hours : ${this.minute} ${this.hour > 12 ? "PM" : "AM"}";
  //   }
  // }


  /// HH:mm
  String toHoursMinutes() =>
      "${this.minute} : ${this.hour > 12 ? this.hour - 12 : this.hour}";

  /// HH:mm a
  String toFormattedTime() {
    final now = DateTime.now();
    final dateTime = DateTime(now.year, now.month, now.day, this.hour, this.minute);
    final formattedTime = DateFormat('hh:mm a').format(dateTime);
    return formattedTime;
  }
}