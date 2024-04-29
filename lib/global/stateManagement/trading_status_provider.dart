import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:flutter/material.dart';

enum TradingMode {
  simulationTradingValue,
  simulationTradingValueWithRealValue,
  realMarketValue
}

class TradingStatusProvider extends ChangeNotifier {
  bool? _simulationTradingValue;
  bool? _simulationTradingValueWithRealValue;
  bool? _realMarketValue;
  TradingMode test = TradingMode.simulationTradingValue;
  bool? get simulationTradingValue => _simulationTradingValue;
  bool get simulationTradingValueWithRealValue =>
      _simulationTradingValueWithRealValue ?? false;
  bool get realMarketValue => _realMarketValue ?? false;

  set simulationTradingValue(bool? value) {
    _simulationTradingValue = value;
    notifyListeners();
  }

  set simulationTradingValueWithRealValue(bool value) {
    _simulationTradingValueWithRealValue = value;
    notifyListeners();
  }

  set realMarketValue(bool value) {
    _realMarketValue = value;
    notifyListeners();
  }

  //updateing the trade mode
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
