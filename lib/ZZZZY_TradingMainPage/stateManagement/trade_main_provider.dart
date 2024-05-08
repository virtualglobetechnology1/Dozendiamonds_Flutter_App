import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/active_ladder_list_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/get_current_trading_status_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/is_any_ladder_active_response.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../AB_Ladder/services/ladder_rest_api_service.dart';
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
  bool _singleLadderExist = false;

  int get tabBarIndex => _tabBarIndex;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;
  bool get singleLadderExist => _singleLadderExist;

  late SharedPreferences _prefs;
  static const String _keySimulationTradingValue = 'simulationTradingValue';
  static const String _keySimulationTradingValueWithRealValue =
      'simulationTradingValueWithRealValue';
  static const String _keyRealMarketValue = 'realMarketValue';

  TradeMainProvider() {
    _initPreferences();
  }

  bool _simulationTradingValue = true;
  bool? _simulationTradingValueWithRealValue;
  bool? _realMarketValue;

  bool get simulationTradingValue => _simulationTradingValue ?? false;
  bool get simulationTradingValueWithRealValue =>
      _simulationTradingValueWithRealValue ?? false;
  bool get realMarketValue => _realMarketValue ?? false;
  bool? get singleActiveLadderStatus => _singleActiveLadderStatus;

  Future<void> _initPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    _simulationTradingValue =
        _prefs.getBool(_keySimulationTradingValue) ?? true;
    _simulationTradingValueWithRealValue =
        _prefs.getBool(_keySimulationTradingValueWithRealValue);
    _realMarketValue = _prefs.getBool(_keyRealMarketValue);
    notifyListeners();
  }

  set updateTabBarIndex(int i) {
    _tabBarIndex = i;
    notifyListeners();
  }

  Future<bool> initialGetLadderData() async {
    try {
      GetLadderResponse? res = await LadderRestApiService().getLadder();
      if (res!.data!.isNotEmpty) {
        _singleLadderExist = true;
      } else {
        _singleLadderExist = false;
      }
      notifyListeners();
      return _singleLadderExist;
    } catch (e) {
      throw e;
    }
  }

  Future<void> _savePreferences() async {
    await _prefs.setBool(_keySimulationTradingValue, _simulationTradingValue);
    await _prefs.setBool(_keySimulationTradingValueWithRealValue,
        _simulationTradingValueWithRealValue!);
    await _prefs.setBool(_keyRealMarketValue, _realMarketValue!);
  }

  set simulationTradingValue(bool value) {
    _simulationTradingValue = value;
    _savePreferences();
    notifyListeners();
  }

  set simulationTradingValueWithRealValue(bool value) {
    _simulationTradingValueWithRealValue = value;
    _savePreferences();
    notifyListeners();
  }

  set realMarketValue(bool value) {
    _realMarketValue = value;
    _savePreferences();
    notifyListeners();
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
      _simulationTradingValue = true;
      _simulationTradingValueWithRealValue = false;
      _realMarketValue = false;
    } else if (res.data!.tradingMode == "PracticeMarket") {
      _simulationTradingValueWithRealValue = true;
      _simulationTradingValue = false;
      _realMarketValue = false;
    } else {
      _realMarketValue = true;
      _simulationTradingValueWithRealValue = false;
      _simulationTradingValue = false;
    }
    _savePreferences();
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
      GetCurrentTradingStatusResponse? res =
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
