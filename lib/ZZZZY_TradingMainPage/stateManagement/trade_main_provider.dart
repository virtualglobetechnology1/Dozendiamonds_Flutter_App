import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/active_ladder_list_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/get_start_trading_response.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';

import '../services/trade_main_rest_api_service.dart';

class TradeMainProvider extends ChangeNotifier {
  bool _isLoading = true;
  bool _togglePriceAboveTradeReturn = true;
  bool _isStartTrading = false;
  bool _expandWidget = true;
  List<String> _activeLadderTickers = [];
  String _selectedTickerForSimulation = "";
  bool simulationVisibility = false;
  bool startTradingVisibility = false;
  bool? tradingStatus;

  // TabController _tradeMainTabController =
  //     TabController(length: 5, vsync: AnimatedListState(), initialIndex: 0);

  // TabController get tradeMainTabController => _tradeMainTabController;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;

  Future<bool> getActiveLadderTickers() async {
    try {
      ActiveLadderListResponse? value =
          await TradeMainRestApiService().activeLadderList();

      if (value!.status!) {
        int i = 0;
        _isLoading = false;
        _activeLadderTickers.clear();
        _activeLadderTickers = ["Select ticker"];
        _activeLadderTickers += value.data!;
        i = activeLadderTickers.indexOf(_selectedTickerForSimulation);
        _selectedTickerForSimulation = activeLadderTickers[i == -1 ? 0 : i];
        notifyListeners();
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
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

  set updateSimulationVisibility(bool visibility) {
    simulationVisibility = visibility;
    notifyListeners();
  }

  set updateStartTradingVisibility(bool visibility) {
    simulationVisibility = visibility;
    notifyListeners();
  }

  set updateTradingStatus(bool? status) {
    tradingStatus = status;
    notifyListeners();
  }

  Future<void> fetchTradingStatus() async {
    try {
      GetStartTradingResponse? res =
          await TradeMainRestApiService().getTradingStatus();
      if (res?.status == true) {
        updateTradingStatus = res?.data?.regTradingStatus;
        updateSimulationVisibility = res?.data?.regTradingStatus ?? true;
      } else {
        updateTradingStatus = res?.data?.regTradingStatus;
        updateSimulationVisibility = res?.data?.regTradingStatus ?? false;
      }
      notifyListeners();
    } catch (e) {
      throw e;
    }
  }
}
