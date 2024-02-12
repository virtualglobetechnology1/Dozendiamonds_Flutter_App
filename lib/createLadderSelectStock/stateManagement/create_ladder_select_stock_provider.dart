import 'package:dozen_diamond/createLadderSelectStock/models/provider_models/stock_ladder_parameter_values.dart';
import 'package:flutter/material.dart';

import '../models/provider_models/stock_ladder_name_model.dart';

class CreateLadderSelectStockProvider extends ChangeNotifier {
  List<StockLadderNameModel> _stockAndLadderList = [];
  // List<StockLadderParameterValues> _stockLadderParameterValues = [];

  List<StockLadderNameModel> get stockAndLadderList => _stockAndLadderList;
  // List<StockLadderParameterValues> get stockLadderParameterValues =>
  //     _stockLadderParameterValues;
  String _warningMessage = "";

  String get warningMessage => _warningMessage;

  set warningMessage(String warningMessageBunch) {
    _warningMessage = warningMessageBunch;
    notifyListeners();
  }

  void updateWarningMessage(String warningMessageBunch) {
    _warningMessage = warningMessageBunch;
    notifyListeners();
  }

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

  // void addStockLadderParameterValues(
  //     List<StockLadderParameterValues> stockLadderParameterValuesBunch) {
  //   print("test");
  //   _stockLadderParameterValues = stockLadderParameterValuesBunch;
  //   notifyListeners();
  // }
}
