import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:flutter/material.dart';

class TradingStatusProvider extends ChangeNotifier {
  late SharedPreferences _prefs;
  static const String _keySimulationTradingValue = 'simulationTradingValue';
  static const String _keySimulationTradingValueWithRealValue =
      'simulationTradingValueWithRealValue';
  static const String _keyRealMarketValue = 'realMarketValue';

  TradingStatusProvider() {
    _initPreferences();
  }

  bool _simulationTradingValue = true;
  bool? _simulationTradingValueWithRealValue;
  bool? _realMarketValue;
  TradingMode test = TradingMode.simulationTradingValue;
  bool? get simulationTradingValue => _simulationTradingValue;
  bool get simulationTradingValueWithRealValue =>
      _simulationTradingValueWithRealValue ?? false;
  bool get realMarketValue => _realMarketValue ?? false;

  Future<void> _initPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    _simulationTradingValue =
        _prefs.getBool(_keySimulationTradingValue) ?? true;
    _simulationTradingValueWithRealValue =
        _prefs.getBool(_keySimulationTradingValueWithRealValue);
    _realMarketValue = _prefs.getBool(_keyRealMarketValue);
    notifyListeners();
  }

  Future<void> _savePreferences() async {
    await _prefs.setBool(_keySimulationTradingValue, _simulationTradingValue);
    await _prefs.setBool(_keySimulationTradingValueWithRealValue,
        _simulationTradingValueWithRealValue!);
    await _prefs.setBool(_keyRealMarketValue, _realMarketValue!);
  }

  set simulationTradingValue(bool? value) {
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
    try {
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
      fetchTradingStatus();
    } catch (e) {
      throw e;
    }
  }

  Future<void> fetchTradingStatus() async {
    try {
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
      notifyListeners();
    } catch (e) {
      throw e;
    }
  }
}
