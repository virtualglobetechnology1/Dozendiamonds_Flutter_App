import 'package:flutter/material.dart';

import '../services/trade_main_rest_api_service.dart';

class TradeMainProvider extends ChangeNotifier {
  bool _isLoading = true;
  bool _togglePriceAboveTradeReturn = true;
  bool _isStartTrading = false;
  bool _expandWidget = true;
  List<String> _activeLadderTickers = [];
  String _selectedTickerForSimulation = "";
  // TabController _tradeMainTabController =
  //     TabController(length: 5, vsync: AnimatedListState(), initialIndex: 0);

  // TabController get tradeMainTabController => _tradeMainTabController;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;

  void getActiveLadderTickers() {
    try {
      TradeMainRestApiService().activeLadderList().then((value) {
        if (value!.status!) {
          int i = 0;
          _isLoading = false;
          _activeLadderTickers.clear();
          _activeLadderTickers = ["Select ticker"];
          _activeLadderTickers += value.data!;
          i = activeLadderTickers.indexOf(_selectedTickerForSimulation);
          _selectedTickerForSimulation = activeLadderTickers[i == -1 ? 0 : i];
          notifyListeners();
        }
      });
    } catch (e) {
      print(e);
    }
  }

  set updateSelectedTickerForSimulation(String? newTicker) {
    _selectedTickerForSimulation = newTicker ?? _activeLadderTickers[0];
    notifyListeners();
  }

  void toggleExpandWidget() {
    _expandWidget = !_expandWidget;
    notifyListeners();
  }

  set updateStartTrading(bool tradingStatus) {
    _isStartTrading = tradingStatus;
    notifyListeners();
  }

  void updatePriceAboveTradeReturn() {
    _togglePriceAboveTradeReturn = !_togglePriceAboveTradeReturn;
    notifyListeners();
  }
}
