import 'package:intl/intl.dart';

abstract final class CurrencyFormatter {
  static final _formatter = NumberFormat.currency(
    locale: 'en_GH',
    symbol: 'GH₵',
    decimalDigits: 2,
  );

  static String format(double amount) {
    return _formatter.format(amount);
  }

  static String formatCompact(double amount) {
    if (amount == 0) return 'Free';
    return _formatter.format(amount);
  }

  static String formatRange(double min, double max) {
    if (min == max) return format(min);
    if (min == 0) return 'Free - ${format(max)}';
    return '${format(min)} - ${format(max)}';
  }
}
