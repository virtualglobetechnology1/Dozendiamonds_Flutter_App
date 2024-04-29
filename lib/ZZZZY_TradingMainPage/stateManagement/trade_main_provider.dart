import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/active_ladder_list_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/get_start_trading_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/is_any_ladder_active_response.dart';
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
  bool? _singleActiveLadderStatus = false;
  int _tabBarIndex = 0;

  int get tabBarIndex => _tabBarIndex;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;
  bool? get singleActiveLadderStatus => _singleActiveLadderStatus;

  set tabBarIndex(int i) {
    _tabBarIndex = i;
    notifyListeners();
  }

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

  Future<bool> getSingleActiveLadderStatus() async {
    try {
      IsAnyLadderActiveResponse? res =
          await TradeMainRestApiService().isAnyLadderActive();
      _singleActiveLadderStatus = res?.data?.anyLadderActive ?? false;
      notifyListeners();
      return true;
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

  Future<bool> fetchTradingStatus() async {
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
      return true;
    } catch (e) {
      throw e;
    }
  }
}
