import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

String numToCurrency(dynamic price) {
  return NumberFormat.currency(locale: 'HI', symbol: '₹').format(price);
}

String intToUnits(int units) {
  return NumberFormat('##,##,##,###').format(units);
}

String numToComma(dynamic price) {
  return NumberFormat.currency(locale: 'HI', symbol: ' ').format(price);
}

class NumberToCurrencyFormatter extends TextInputFormatter {
  String? amountToInrFormat(double? amount) {
    return amount == null
        ? null
        : NumberFormat.currency(locale: 'en_IN', symbol: "", decimalDigits: 0)
            .format(amount);
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return TextEditingValue()
          .copyWith(text: "", selection: TextSelection.collapsed(offset: 0));
    }
    String? formattedAmount = "";
    formattedAmount =
        amountToInrFormat(double.tryParse(newValue.text.replaceAll(',', '')));
    if (formattedAmount == null) {
      return oldValue;
    } else {
      return TextEditingValue().copyWith(
        text: formattedAmount,
        selection: TextSelection.collapsed(offset: formattedAmount.length),
      );
    }
  }
}
