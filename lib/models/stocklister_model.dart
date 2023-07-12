class StockLister {
  final String stockName;
  final String stockCompanyName;
  final String allocatedPrice;
  final String stockSecurityId;
  final String remainingAmount;

  StockLister({
    required this.stockName,
    required this.stockCompanyName,
    required this.allocatedPrice,
    required this.remainingAmount,
    required this.stockSecurityId,
  });
}
