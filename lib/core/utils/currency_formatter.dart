import 'package:fuel_control_app/core/constants/app_constants.dart';
import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String format(double amount) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '${AppConstants.currency}${formatter.format(amount)}';
  }

  static String formatWithoutSymbol(double amount) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return formatter.format(amount);
  }
}
