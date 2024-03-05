import 'package:dozen_diamond/createLadder/models/ladder_model.dart';

class StockLadderNameModel {
  String? clpStockName;
  List<LadderModel>? stockLadders;
  int? clpId;
  int? clpStockId;
  bool? isLadderCreated;
  String? clpTargetPrice;
  String? clpMinimumPrice;
  String? clpInitialPurchasePrice;
  int? clpDefaultBuySellQuantity;
  int? clpInitialBuyQuantity;
  String? clpCashAllocated;
  String? clpStepSize;
  int? ladId;
  int? symSecurityCode;

  StockLadderNameModel(
      {required this.clpStockName,
      required this.stockLadders,
      required this.clpId,
      required this.clpStockId,
      required this.isLadderCreated,
      required this.clpTargetPrice,
      required this.clpMinimumPrice,
      required this.clpInitialPurchasePrice,
      required this.clpDefaultBuySellQuantity,
      required this.clpInitialBuyQuantity,
      required this.clpCashAllocated,
      required this.clpStepSize,
      required this.symSecurityCode,
      this.ladId});
}


//   int? clpStockId;
//   bool? isLadderCreated;
//   String? clpTargetPrice;
//   String? clpMinimumPrice;
//   String? clpInitialPurchasePrice;
//   int? clpDefaultBuySellQuantity;
//   int? clpInitialBuyQuantity;
//   String? clpCashAllocated;
//   String? clpStockName;
//   List<LadderName>? ladderName;