import 'package:flutter/material.dart';

import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../../authentication/services/authentication_rest_api_service.dart';

class SocketProvider extends ChangeNotifier {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();

  List<SectorStockSelectedModel> stockList = [];

  void updateSectorList(List<SectorStockSelectedModel> tempList) {
    stockList = tempList;
    notifyListeners();
  }

  void updateSelectedStock(int index, bool isStockSelected) {
    stockList[index].isSelected = isStockSelected;
    notifyListeners();
  }

  void removeFromList(int index) {
    stockList.removeAt(index);
    notifyListeners();
  }

  void clearList() {
    stockList.clear();
    notifyListeners();
  }
}
