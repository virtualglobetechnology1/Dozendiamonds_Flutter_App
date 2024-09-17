import 'package:flutter/material.dart';

class CurrencyConstants {
  String currency = "\$"; // Use ₹ or $
  String? selectedCountry;

  CurrencyConstants() {
    selectedCountry = currency == "₹" ? "India" : "USA";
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
