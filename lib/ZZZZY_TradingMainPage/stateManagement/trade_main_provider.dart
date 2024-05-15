import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/active_ladder_list_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/get_trade_menu_button_visibility_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/get_current_trading_status_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/is_any_ladder_active_response.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../AB_Ladder/services/ladder_rest_api_service.dart';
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
  bool? _singleActiveLadderStatus = false;
  int _tabBarIndex = 0;
  bool _singleLadderExist = false;

  IsAbleToSendCsv _isAbleToSendCsv = IsAbleToSendCsv(
    position: false,
    trade: false,
    ladder: false,
    openOrder: false,
    activity: false,
  );

  int get tabBarIndex => _tabBarIndex;
  List<String> get activeLadderTickers => _activeLadderTickers;
  String get selectedTickerForSimulation => _selectedTickerForSimulation;
  bool get isLoading => _isLoading;
  bool get expandWidget => _expandWidget;
  bool get isStartTrading => _isStartTrading;
  bool get togglePriceAboveTradeReturn => _togglePriceAboveTradeReturn;
  bool get singleLadderExist => _singleLadderExist;

  IsAbleToSendCsv get isAbleToSendCsv => _isAbleToSendCsv;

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

  bool? get singleActiveLadderStatus => _singleActiveLadderStatus;

  Future<void> _initPreferences() async {
    _prefs = await SharedPreferences.getInstance();
    await _saveTradingOptions(); // Await saving trading options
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
    await _prefs.setString(_keyTradingOptions, tradingOptions.toString());
  }

  set tradingOptions(TradingOptions value) {
    _tradingOptions = value;
    _savePreferences();
    notifyListeners();
  }

  Future<void> switchingTradeMode(int indexValue) async {
    if (indexValue == 0) {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'Simulation'));
    } else if (indexValue == 1) {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'PracticeMarket'));
    } else {
      await SettingRestApiService().switchingTradeMode(
          SwitchingTradingModeRequest(tradingMode: 'RealMarket'));
    }
    notifyListeners();
  }

  // convert it into one api
  // Future<void> fetchTradingStatusmode() async {
  //   final res = await SettingRestApiService().getTradingModeStatus();
  //   if (res.data!.tradingMode == "Simulation") {
  //     tradingOptions = TradingOptions.simulationTradingWithSimulatedPrices;
  //   } else if (res.data!.tradingMode == "PracticeMarket") {
  //     tradingOptions = TradingOptions.simulationTradingWithRealValues;
  //   } else {
  //     tradingOptions = TradingOptions.tradingWithRealCash;
  //   }
  //   _savePreferences();
  //   notifyListeners();
  // }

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

  //put it into one single api
  // Future<bool> getSingleActiveLadderStatus() async {
  //   try {
  //     IsAnyLadderActiveResponse? res =
  //         await TradeMainRestApiService().isAnyLadderActive();
  //     _singleActiveLadderStatus = res?.data?.anyLadderActive ?? false;
  //     notifyListeners();
  //     return true;
  //   } catch (e) {
  //     throw e;
  //   }
  // }

  set updateSelectedTickerForSimulation(String? newTicker) {
    _selectedTickerForSimulation = newTicker ?? _activeLadderTickers[0];
    notifyListeners();
  }

  void toggleExpandWidget() {
    _expandWidget = !_expandWidget;
    notifyListeners();
  }

  set updateIsAbleToSendCsv(IsAbleToSendCsv isAbleToSendCsvBunch) {
    _isAbleToSendCsv = isAbleToSendCsvBunch;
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

  Future<void> getTradeMenuButtonsVisibilityStatus() async {
    try {
      GetTradeMenuButtonVisibilityResponse? res =
          await TradeMainRestApiService().getTradeMenuButtonVisibility();
      if (res.status == true) {
        updateTradingStatus = res.data?.isStartTradingOn ?? false;
        _singleActiveLadderStatus = res.data?.anyLadderActive ?? false;
        updateSimulationVisibility = res.data?.isStartTradingOn ?? false;
        _isAbleToSendCsv = res.data!.isAbleToSendCsv!;
        _singleLadderExist = res.data!.anyLadderExists!;

        if (res.data!.currentTradingStatus == "Simulation") {
          tradingOptions = TradingOptions.simulationTradingWithSimulatedPrices;
        } else if (res.data!.currentTradingStatus == "PracticeMarket") {
          tradingOptions = TradingOptions.simulationTradingWithRealValues;
        } else {
          tradingOptions = TradingOptions.tradingWithRealCash;
        }
        notifyListeners();
      }
      _savePreferences();
      notifyListeners();
    } catch (e) {}
  }

  // Future<bool> fetchTradingStatus() async {
  //   try {
  //     GetCurrentTradingStatusResponse? res =
  //         await TradeMainRestApiService().getTradingStatus();
  //     if (res?.status == true) {
  //       updateTradingStatus = res?.data?.regTradingStatus;
  //       updateSimulationVisibility = false;
  //     } else {
  //       updateTradingStatus = res?.data?.regTradingStatus;
  //       updateSimulationVisibility = res?.data?.regTradingStatus ?? false;
  //     }
  //     notifyListeners();
  //     return true;
  //   } catch (e) {
  //     throw e;
  //   }
  // }
}
