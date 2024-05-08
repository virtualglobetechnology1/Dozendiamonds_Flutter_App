import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/trade_main_rest_api_service.dart';

enum TradingOptions {
  simulationTradingWithSimulatedPrices,
  simulationTradingWithRealValues,
  tradingWithRealCash,
  paperCash
}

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
  bool? singleActiveLadderStatus;
  // TabController _tradeMainTabController =
  //     TabController(length: 5, vsync: AnimatedListState(), initialIndex: 0);

  // TabController get tradeMainTabController => _tradeMainTabController;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;

  late SharedPreferences _prefs;
  static const String _keyTradingOptions = 'tradingOptions';

  TradeMainProvider() {
    _initPreferences();
  }

  TradingOptions _tradingOptions =
      TradingOptions.simulationTradingWithSimulatedPrices;
  // Declare SharedPreferences instance

  TradingOptions get tradingOptions => _tradingOptions;

  Future<void> _saveTradingOptions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Update the instance variable with the local variable
    _prefs = prefs;
  }

  Future<void> _initPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    await _saveTradingOptions(); // Await saving trading options
    notifyListeners();
  }

  Future<void> _savePreferences() async {
    await _prefs.setString(_keyTradingOptions, tradingOptions.toString());
  }

  set tradingOptions(TradingOptions value) {
    _tradingOptions = value;
    _savePreferences();
    notifyListeners();
  }

  Future<void> getSingleActiveLadderStatus() async {
    await TradeMainRestApiService().isAnyLadderActive().then((res) => {
          singleActiveLadderStatus = res?.data?.anyLadderActive ?? false,
        });
  }

  Future<void> switchingTradeMode(int indexValue) async {
    if (indexValue == 0) {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'RealMarket'));
    } else if (indexValue == 1) {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'Simulation'));
    } else {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'PracticeMarket'));
    }
    notifyListeners();
  }

  Future<void> fetchTradingStatusmode() async {
    final res = await SettingRestApiService().getTradingModeStatus();
    if (res.data!.tradingMode == "Simulation") {
      tradingOptions = TradingOptions.simulationTradingWithSimulatedPrices;
    } else if (res.data!.tradingMode == "PracticeMarket") {
      tradingOptions = TradingOptions.simulationTradingWithRealValues;
    } else {
      tradingOptions = TradingOptions.tradingWithRealCash;
    }
    _savePreferences();
    notifyListeners();
  }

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

  void fetchTradingStatus() {
    try {
      TradeMainRestApiService().getTradingStatus().then((res) {
        if (res?.status == true) {
          updateTradingStatus = res?.data?.regTradingStatus;
          updateSimulationVisibility = res?.data?.regTradingStatus ?? true;
        } else {
          updateTradingStatus = res?.data?.regTradingStatus;
          updateSimulationVisibility = res?.data?.regTradingStatus ?? false;
        }
        notifyListeners();
      });
    } catch (e) {
      print(e);
    }
  }
}
