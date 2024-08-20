import 'package:dozen_diamond/createLadder/models/ladder_model.dart';
import 'package:flutter/material.dart';

class LadderCreationScreen1 {
  String? clpStockName;
  List<LadderModel>? stockLadders;
  int? clpId;
  int? clpStockId;
  bool? isLadderCreated;
  TextEditingController? clpInitialPurchasePrice;
  TextEditingController? targetPriceMultiplier;
  TextEditingController? clpTargetPrice;
  TextEditingController? clpMinimumPrice;
  int? ladId;
  int? symSecurityCode;
  LadderCreationScreen1({
    required this.clpStockName,
    required this.stockLadders,
    required this.clpId,
    required this.clpStockId,
    required this.isLadderCreated,
    required this.clpInitialPurchasePrice,
    required this.targetPriceMultiplier,
    required this.clpTargetPrice,
    required this.clpMinimumPrice,
    required this.symSecurityCode,
    this.ladId,
  });
}
