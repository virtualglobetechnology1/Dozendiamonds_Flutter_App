class SectorStockSelectedModel {
  String stockName;
  String symExchange;
  String symIssuerName;
  String symSecurityId;
  String symGroup;
  String symSymbol;
  String subStockDetail;
  int symId;
  String currentValue;
  String rebalanceFrequency;
  String changeInValue;
  String percentVariation;
  bool isSelected;
  bool isInProfit;

  SectorStockSelectedModel({
    required this.stockName,
    this.symIssuerName = "",
    this.rebalanceFrequency = "",
    required this.subStockDetail,
    this.currentValue = "",
    required this.percentVariation,
    required this.symSymbol,
    required this.changeInValue,
    required this.symId,
    this.symExchange = "",
    this.symGroup = "",
    this.symSecurityId = "",
    this.isSelected = false,
    this.isInProfit = false,
  });
}
