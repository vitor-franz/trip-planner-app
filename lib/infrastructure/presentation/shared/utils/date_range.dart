import 'package:intl/intl.dart';

/// Formats a period for the user, such as "5 – 9 jun 2027", in the language of
/// [locale]. Without [showYear], it is only "5 – 9 jun".
String formatDateRange(
  DateTime start,
  DateTime end,
  String locale, {
  bool showYear = true,
}) {
  final startText = formatDate(start, locale, showYear: showYear);
  final endText = formatDate(end, locale, showYear: showYear);
  if (start == end) {
    return endText;
  }

  if (start.year != end.year) {
    return '$startText – $endText';
  }

  if (start.month != end.month) {
    return '${formatDate(start, locale, showYear: false)} – $endText';
  }

  return '${start.day} – $endText';
}

/// Formats a day for the user, such as "5 jun 2027", in the language of
/// [locale]. Without [showYear], it is only "5 jun".
String formatDate(DateTime date, String locale, {bool showYear = true}) {
  // Some languages abbreviate the months with a period ("jun.").
  return DateFormat(
    showYear ? 'd MMM y' : 'd MMM',
    locale,
  ).format(date).replaceAll('.', '');
}

/// Counts the nights between [start] and [end].
int countNights(DateTime start, DateTime end) {
  // In UTC, because a day with a clock change doesn't have 24 hours.
  return DateTime.utc(
    end.year,
    end.month,
    end.day,
  ).difference(DateTime.utc(start.year, start.month, start.day)).inDays;
}
