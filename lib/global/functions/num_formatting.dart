import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

String numToCurrency(dynamic price) {
  return NumberFormat.currency(locale: 'HI', symbol: '₹').format(price);
}

String? formatUtcToLocalDate(String? utcTime) {
  DateTime unFormatedUtcTime =
      new DateFormat("dd/MM/yyyy").parse(utcTime!, true);
  DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
  DateFormat outputFormat = DateFormat('dd-MM-yy');

  String localTime =
      outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
  return localTime;
}

String intToUnits(int units) {
  return NumberFormat('##,##,##,###').format(units);
}

String numToComma(dynamic price) {
  String formattedPrice =
      NumberFormat.currency(locale: 'HI', symbol: ' ').format(price);

  // Remove decimal point and trailing zeros after the decimal point
  formattedPrice = formattedPrice.replaceAll(RegExp(r"(\.0+)?"), "");

  return formattedPrice;
}

String amountToInrFormat(double amount, {bool showSymbol = false}) {
  return NumberFormat.currency(
    locale: 'en_IN',
    symbol: showSymbol ? "₹" : "",
    // decimalDigits: 2,
  ).format(amount);
}

class NumberToCurrencyFormatter extends TextInputFormatter {
  String? amountToInrFormat(double? amount) {
    return amount == null
        ? null
        : NumberFormat.currency(locale: 'en_IN', symbol: "", decimalDigits: 2)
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
        selection:
            TextSelection.collapsed(offset: formattedAmount.indexOf('.') - 1),
      );
    }
  }
}
