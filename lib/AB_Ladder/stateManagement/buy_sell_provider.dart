import 'package:dozen_diamond/AB_Ladder/models/stock_historical_data_request.dart';
import 'package:dozen_diamond/AB_Ladder/models/stock_historical_data_response.dart';
import 'package:dozen_diamond/AB_Ladder/services/ladder_rest_api_service.dart';
import 'package:flutter/material.dart';

class BuySellProvider with ChangeNotifier {
  int buy = 0;
  int sell = 0;
  double diff = 0.0;
  double firstBuyingTrade = 0.0;
  Map<String, StockHistoricalDataResponse?> _stocksHistoricalOneMinuteData =
      Map();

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

  void resetAllVariable() {
    buy = 0;
    sell = 0;
    diff = 0.0;
    firstBuyingTrade = 0.0;
  }

  Future<void> fetchOneMinuteHistoricalData({required String stockName}) async {
    try {
      String exchange = "NSE";
      int monthsFromJan2023 =
          calculateMonthsPassed(DateTime(2023, 10, 1), DateTime.now());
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

  void updateBuySells(int buyQty, int sellQty) {
    buy = buyQty;
    sell = sellQty;
  }

  void updatePurchaseCost(double diffBuySellSum) {
    diff = diffBuySellSum;
  }

  void updateFirstBuyingTrade(double fBT) {
    firstBuyingTrade = fBT;
  }

  void updateState() {
    notifyListeners();
  }
}
