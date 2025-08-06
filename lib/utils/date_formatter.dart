// lib/utils/date_formatter.dart

import 'package:intl/intl.dart';

String formatTimestampToTime(int timestamp) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  return DateFormat('h a').format(dateTime); // e.g., "12 PM"
}

String formatTimestampToDay(int timestamp) {
  final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
  return DateFormat('EEE').format(dateTime); // e.g., "Mon"
}