class LadderData {
  int? ladId;
  int? ladUserId;
  int? ladDefinitionId;
  int? ladPositionId;
  String? ladTicker;
  String? ladName;
  String? ladStatus;
  int? ladTickerId;
  String? ladExchange;
  String? ladTradingMode;
  double? ladCashAllocated;
  double? ladStepSize;
  double? ladCashGain;
  double? ladCashLeft;
  double? ladLastTradePrice;
  double? ladLastTradeOrderPrice;
  double? ladMinimumPrice;
  double? ladExtraCashGenerated;
  double? ladRealizedProfit;
  int? ladInitialBuyQuantity;
  int? ladDefaultBuySellQuantity;
  String? ladTargetPrice;
  int? ladNumOfStepsAbove;
  int? ladNumOfStepsBelow;
  String? ladCashNeeded;
  String? ladInitialBuyPrice;
  int? ladCurrentQuantity;
  int? ladInitialBuyExecuted;
  int? ladRecentTradeId;
  int? ladReinvestExtraCash;

  LadderData(
      {this.ladId,
      this.ladUserId,
      this.ladDefinitionId,
      this.ladPositionId,
      this.ladTicker,
      this.ladName,
      this.ladStatus,
      this.ladTickerId,
      this.ladExchange,
      this.ladTradingMode,
      this.ladCashAllocated,
      this.ladStepSize,
      this.ladCashGain,
      this.ladCashLeft,
      this.ladLastTradePrice,
      this.ladLastTradeOrderPrice,
      this.ladMinimumPrice,
      this.ladExtraCashGenerated,
      this.ladRealizedProfit,
      this.ladInitialBuyQuantity,
      this.ladDefaultBuySellQuantity,
      this.ladTargetPrice,
      this.ladNumOfStepsAbove,
      this.ladNumOfStepsBelow,
      this.ladCashNeeded,
      this.ladInitialBuyPrice,
      this.ladCurrentQuantity,
      this.ladInitialBuyExecuted,
      this.ladRecentTradeId,
      this.ladReinvestExtraCash});
}
