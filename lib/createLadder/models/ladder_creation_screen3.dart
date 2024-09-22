import 'package:flutter/material.dart';

class LadderCreationScreen3 {
  // Initialized within the class, no need to pass via constructor.
  TextEditingController clpInitialBuyQuantity;
  TextEditingController? numberOfStepsAbove;
  TextEditingController? clpStepSize;
  int? numberOfStepsBelow;
  TextEditingController? clpDefaultBuySellQuantity;
  double? cashNeeded;
  double? cashLeft;
  double? actualCashAllocated;

  LadderCreationScreen3({
    TextEditingController? clpInitialBuyQuantity, // Optional initialization
    required this.numberOfStepsAbove,
    required this.clpStepSize,
    required this.numberOfStepsBelow,
    required this.clpDefaultBuySellQuantity,
    required this.cashNeeded,
    required this.cashLeft,
    required this.actualCashAllocated,
  }) : clpInitialBuyQuantity = clpInitialBuyQuantity ??
            TextEditingController(text: "0"); // Non-const initialization
}
