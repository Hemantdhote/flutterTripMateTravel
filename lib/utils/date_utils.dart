
import 'package:intl/intl.dart';

class DateHelper {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    String start = DateFormat('dd MMM').format(startDate);
    String end = DateFormat('dd MMM yyyy').format(endDate);

    return '$start - $end';
  }
}
