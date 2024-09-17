import 'package:flutter/material.dart';

class CurrencyConstants extends ChangeNotifier {
  bool _isCountryUsa = false;
  String? _currency;
  String? _selectedCountry;

  // Getter for isCountryUsa
  bool get isCountryUsa => _isCountryUsa;

  // Setter for isCountryUsa with notifyListeners
  set isCountryUsa(bool value) {
    _isCountryUsa = value;
    _updateCurrencyAndCountry();
    notifyListeners();
  }

  // Getter for currency
  String get currency => _currency ?? '₹'; // Defaults to ₹ if null

  // Getter for selectedCountry
  String get selectedCountry =>
      _selectedCountry ?? 'India'; // Defaults to India if null

  // Constructor
  CurrencyConstants() {
    _updateCurrencyAndCountry(); // Initialize currency and country values based on the current _isCountryUsa value
  }

  // Private method to update currency and country based on isCountryUsa value
  void _updateCurrencyAndCountry() {
    _currency = _isCountryUsa ? "\$" : "₹";
    _selectedCountry = _isCountryUsa ? "USA" : "India";
  }
}

class CurrencyIcon extends StatelessWidget {
  final double size; // Add size as a parameter
  final Color color; // Add color as a parameter

  const CurrencyIcon({
    Key? key,
    this.size = 24.0, // Provide default size
    this.color = Colors.black, // Provide default color
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Icon(
      (CurrencyConstants().currency == "₹")
          ? Icons.currency_rupee_sharp
          : Icons.attach_money,
      // Icons.attach_money,
      size: size, // Use the size parameter
      color: color, // Use the color parameter
    );
  }
}
