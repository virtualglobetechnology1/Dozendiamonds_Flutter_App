class PortfolioCashDetails {
  double unallocatedCashLeftForTrading;
  double cashLeftInActiveLadders;
  double cashNeededForActiveLadders;
  double extraCashLeft;
  double cashForNewLadders;
  double cashLeft;
  double fundsInplay;
  double totalCashGain;

  PortfolioCashDetails({
    this.cashForNewLadders = 0.0,
    this.cashLeft = 0.0,
    this.cashLeftInActiveLadders = 0.0,
    this.cashNeededForActiveLadders = 0.0,
    this.extraCashLeft = 0.0,
    this.fundsInplay = 0.0,
    this.totalCashGain = 0.0,
    this.unallocatedCashLeftForTrading = 0.0,
  });
}
