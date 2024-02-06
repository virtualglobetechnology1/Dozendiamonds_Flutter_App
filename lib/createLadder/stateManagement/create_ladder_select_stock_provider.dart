import 'package:flutter/material.dart';

import '../../createLadder/models/stock_ladder_name_model.dart';

class CreateLadderSelectStockProvider extends ChangeNotifier {
  List<StockLadderNameModel> _stockAndLadderList = [];

  List<StockLadderNameModel> get stockAndLadderList => _stockAndLadderList;
  void addListOfStocksAndLadders(
      List<StockLadderNameModel> stockAndLaddersBunch) {
    _stockAndLadderList = stockAndLaddersBunch;
    notifyListeners();
  }

  void removeSingleStockAndLadders(int index) {
    _stockAndLadderList.removeAt(index);
    notifyListeners();
  }

  void clearAllStockAndLadders() {
    _stockAndLadderList.clear();
  }
}
