import 'package:intl/intl.dart';

String numToCurrency(dynamic price) {
  return NumberFormat.currency(locale: 'HI', symbol: '₹').format(price);
}

String numToComma(dynamic price) {
  return NumberFormat.currency(locale: 'HI', symbol: ' ').format(price);
}
