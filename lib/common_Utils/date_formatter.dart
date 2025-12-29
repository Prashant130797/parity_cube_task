import 'package:intl/intl.dart';
class DateFormatter {
  static String toDdMmmYyyy(String value) {
    final dateTime = DateTime.parse(value);
    return DateFormat('dd MMM yyyy').format(dateTime);
  }
}
