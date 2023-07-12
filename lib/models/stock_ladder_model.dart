class StockLadderModel {
  final String initialBuyQty;
  final String sellPrice;
  final String currentPrice;
  final String buyPrice;

  StockLadderModel({
    required this.buyPrice,
    required this.currentPrice,
    required this.initialBuyQty,
    this.sellPrice = "",
  });
}
