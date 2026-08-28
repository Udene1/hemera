import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _formatter = NumberFormat('#,##0', 'en_US');

  static String format(num amount) {
    return '₦${_formatter.format(amount)}';
  }

  static String formatNoSymbol(num amount) {
    return _formatter.format(amount);
  }
}
