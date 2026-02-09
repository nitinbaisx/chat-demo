import 'package:intl/intl.dart';

class TimeFormatter {
  static String format(String time) {
    return DateFormat("HH:mm").format(DateTime.parse(time));
  }
}
