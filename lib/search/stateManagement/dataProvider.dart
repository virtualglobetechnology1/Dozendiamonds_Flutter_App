import 'package:flutter/widgets.dart';

import '../../ZI_search/models/add_stocks_list_model.dart';

class DataProvider with ChangeNotifier {
  List<AddStockListModel> selectedStocks = [];

  addStockToList(AddStockListModel selectedStock) {
    selectedStocks.add(selectedStock);
    notifyListeners();
  }

  removeStockToList(AddStockListModel selectedStock) {
    selectedStocks.removeWhere(
      (element) => element.stockName == selectedStock.stockName,
    );
    notifyListeners();
  }

  removeStockToListThorughIndex(int index) {
    selectedStocks.removeAt(index);
    notifyListeners();
  }
}
