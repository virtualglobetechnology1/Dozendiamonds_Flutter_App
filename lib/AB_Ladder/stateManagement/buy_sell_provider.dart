import 'package:dozen_diamond/AB_Ladder/models/stock_historical_data_request.dart';
import 'package:dozen_diamond/AB_Ladder/models/stock_historical_data_response.dart';
import 'package:dozen_diamond/AB_Ladder/services/ladder_rest_api_service.dart';
import 'package:flutter/material.dart';

class BuySellProvider with ChangeNotifier {
  int _sharesBoughtSoldPerTrade = 10;
  int _buyInSimulation = 0;
  int _sellInSimulation = 0;
  int _netShareQty = 0;
  double _simulationTradesCashGain = 0.0;
  double _extraCashInSimulation = 0.0;
  double firstBuyingTrade = 0.0;
  Map<String, StockHistoricalDataResponse?> _stocksHistoricalOneMinuteData =
      Map();

  int get sharesBoughtSoldPerTrade => _sharesBoughtSoldPerTrade;
  int get buyInSimulation => _buyInSimulation;
  int get sellInSimulation => _sellInSimulation;
  double get simulationTradesCashGain => _simulationTradesCashGain;
  double get extraCashInSimulation => _extraCashInSimulation;
  int get netShareQty => _netShareQty;

  void resetAllVariable() {
    _buyInSimulation = 0;
    _sellInSimulation = 0;
    _netShareQty = 0;
    _simulationTradesCashGain = 0.0;
    _extraCashInSimulation = 0.0;
    firstBuyingTrade = 0.0;
  }

  void updateBuySells(int buyQty, int sellQty) {
    _buyInSimulation = buyQty;
    _sellInSimulation = sellQty;
  }

  set updateNetShareQty(int qty) {
    _netShareQty = qty;
  }

  void updateTradesCashGain(double cashGain) {
    _simulationTradesCashGain = cashGain;
  }

  void updateFirstBuyingTrade(double fBT) {
    firstBuyingTrade = fBT;
  }

  void updateState() {
    notifyListeners();
  }

  double calculateCashNeededForCurrentPrice(
      double initialBuyPrice, double stepSize) {
    double numberOfStepsBelow = initialBuyPrice / stepSize;
    double averagePurchasePrice = initialBuyPrice / 2;
    int buySellQty = _sharesBoughtSoldPerTrade;
    // Cash needed equals Cash left for initial trade
    double cashNeeded = numberOfStepsBelow * averagePurchasePrice * buySellQty;
    // print(
    //     "In calculate cash needed func initial buy price $initialBuyPrice step size $stepSize nummber of steps below $numberOfStepsBelow average purchase price $averagePurchasePrice buy sell qty $buySellQty cash needed $cashNeeded extra cash nil");
    print(
        "In calculate cash needed func  nummber of steps below $numberOfStepsBelow average purchase price $averagePurchasePrice cash needed $cashNeeded extra cash nil");
    return cashNeeded;
  }

  void calculateExtraCashForSimulation(
      List<double> buySellTradesInSequence, double stepsize) {
    _extraCashInSimulation = 0;
    // Cash needed equals Cash left for initial trade
    double cashLeft = calculateCashNeededForCurrentPrice(
        buySellTradesInSequence[0] + stepsize, stepsize);
    print("Initial buy extra cash $cashLeft");
    for (int i = 0; i < buySellTradesInSequence.length; i++) {
      // Assuming first trade will always be buy
      bool isThisTradeBuy = i == 0
          ? true
          : (buySellTradesInSequence[i - 1] > buySellTradesInSequence[i]
              ? true
              : false);
      if (isThisTradeBuy) {
        cashLeft -= buySellTradesInSequence[i] * _sharesBoughtSoldPerTrade;
        double cashNeeded = calculateCashNeededForCurrentPrice(
            buySellTradesInSequence[i], stepsize);
        double extraCashForOrder =
            (cashLeft - cashNeeded) - _extraCashInSimulation;
        _extraCashInSimulation = cashLeft - cashNeeded;
        // print(
        //     "Cash left $cashLeft, Cash needed $cashNeeded, extra cash for order $extraCashForOrder, extra cash for ladder $_extraCashInSimulation");
        print(
            "Cash left $cashLeft, Cash needed $cashNeeded, price ${buySellTradesInSequence[i]}, extra cash for order $extraCashForOrder");
        // print(
        //     " extra cash for order $extraCashForOrder, extra cash for ladder $_extraCashInSimulation");
      } else {
        cashLeft += buySellTradesInSequence[i] * _sharesBoughtSoldPerTrade;
        double cashNeeded = calculateCashNeededForCurrentPrice(
            buySellTradesInSequence[i], stepsize);
        double extraCashForOrder =
            (cashLeft - cashNeeded) - _extraCashInSimulation;
        _extraCashInSimulation = cashLeft - cashNeeded;
        // print(
        //     "Cash left $cashLeft, Cash needed $cashNeeded, extra cash for order $extraCashForOrder, extra cash for ladder $_extraCashInSimulation");
        print(
            "Cash left $cashLeft, Cash needed $cashNeeded, price ${buySellTradesInSequence[i]}, extra cash for order $extraCashForOrder");
        // print(
        //     " extra cash for order $extraCashForOrder, extra cash for ladder $_extraCashInSimulation");
      }
    }
  }

  Future<StockHistoricalDataResponse?> getHistoricalDataOfStock(
      String stockName) async {
    try {
      if (_stocksHistoricalOneMinuteData.containsKey(stockName)) {
        return _stocksHistoricalOneMinuteData[stockName];
      } else {
        await fetchOneMinuteHistoricalData(stockName: stockName);
        return getHistoricalDataOfStock(stockName);
      }
    } catch (e) {
      throw e;
    }
  }

  int calculateMonthsPassed(DateTime fromDate, DateTime toDate) {
    int yearsDifference = toDate.year - fromDate.year;
    int monthsDifference = toDate.month - fromDate.month;
    return yearsDifference * 12 + monthsDifference;
  }

  void clearHistoricalData() {
    _stocksHistoricalOneMinuteData.clear();
  }

  Future<void> fetchOneMinuteHistoricalData({required String stockName}) async {
    try {
      String exchange = "NSE";
      int monthsFromJan2023 =
          calculateMonthsPassed(DateTime(2023, 6, 1), DateTime.now());
      StockHistoricalDataResponse? historicalData = await LadderRestApiService()
          .getStockHistoricalData(StockHistoricalDataRequest(
              symbolName: stockName,
              exchange: exchange,
              monthframe: monthsFromJan2023));

      _stocksHistoricalOneMinuteData[stockName] = historicalData;
    } catch (e) {
      throw e;
    }
  }

  Future<StockHistoricalDataResponse?> fetchOneMinuteHistoricalDataForWeb(
      {required String stockName}) async {
    try {
      String exchange = "NSE";
      int monthsFromJan2023 =
          calculateMonthsPassed(DateTime(2023, 12, 1), DateTime.now());
      StockHistoricalDataResponse? historicalData = await LadderRestApiService()
          .getStockHistoricalData(StockHistoricalDataRequest(
              symbolName: stockName,
              exchange: exchange,
              monthframe: monthsFromJan2023));

      return historicalData;
    } catch (e) {
      throw e;
    }
  }
}
