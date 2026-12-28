import 'package:intl/intl.dart';

/// Formats a period for the user, such as "5 – 9 jun 2027", in the language of
/// [locale].
///
/// [start] and [end] are dates as the trips keep them (day/month/year). If one
/// of them can't be read, both are shown as they are.
String formatDateRange(String start, String end, String locale) {
  final storedFormat = DateFormat('d/M/yyyy');
  final startDate = storedFormat.tryParse(start);
  final endDate = storedFormat.tryParse(end);
  if (startDate == null || endDate == null) {
    return '$start – $end';
  }

  // Some languages abbreviate the months with a period ("jun.").
  String format(String pattern, DateTime date) {
    return DateFormat(pattern, locale).format(date).replaceAll('.', '');
  }

  final endText = format('d MMM y', endDate);
  if (startDate == endDate) {
    return endText;
  }

  if (startDate.year != endDate.year) {
    return '${format('d MMM y', startDate)} – $endText';
  }

  if (startDate.month != endDate.month) {
    return '${format('d MMM', startDate)} – $endText';
  }

  return '${startDate.day} – $endText';
}
