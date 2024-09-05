import 'package:dozen_diamond/createLadder/models/ladder_creation_tickers_response.dart';
import 'package:flutter/material.dart';

class LadderCreationScreen1 {
  String? clpStockName;
  List<LadderDetails>? stockLadders;
  int? clpStockId;
  TextEditingController? clpInitialPurchasePrice;
  TextEditingController? targetPriceMultiplier;
  TextEditingController? clpTargetPrice;
  TextEditingController? clpMinimumPrice;
  int? ladId;
  int? symSecurityCode;
  LadderCreationScreen1({
    required this.clpStockName,
    required this.stockLadders,
    required this.clpStockId,
    required this.clpInitialPurchasePrice,
    required this.targetPriceMultiplier,
    required this.clpTargetPrice,
    required this.clpMinimumPrice,
    required this.symSecurityCode,
    this.ladId,
  });
}
