import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension TimeOfDayExtensions on TimeOfDay {
  String formatTime(BuildContext context) {
    return DateFormat.jm().format(
      DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
        hour,
        minute,
      ),
    );
  }
}
