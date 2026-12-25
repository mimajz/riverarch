import 'package:material_ui/material_ui.dart';

extension DateTimeExtensions on DateTime {
  DateTime get date => DateTime(year, month, day);
  TimeOfDay get timeOfDay => TimeOfDay.fromDateTime(this);
  int get weekNumber {
    final firstDayOfYear = DateTime(year);
    final daysSinceFirstDay = difference(firstDayOfYear).inDays;
    return (daysSinceFirstDay / 7).ceil();
  }

  DateTime addTime(TimeOfDay timeOfDay) =>
      DateTime(year, month, day, timeOfDay.hour, timeOfDay.minute);

  bool isAfterOrEqualTo(DateTime other) => isAfter(other) || this == other;
  bool isBeforeOrEqualTo(DateTime other) => isBefore(other) || this == other;
}
