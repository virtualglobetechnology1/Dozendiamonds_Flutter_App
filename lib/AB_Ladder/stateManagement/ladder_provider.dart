import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';

import '../services/ladder_rest_api_service.dart';

class LadderProvider extends ChangeNotifier {
  List<LadderListModel> _stockLadders = [];
  bool _isLoading = true;
  List<bool> _ladderExpansionControllers = [];

  bool get isLoading => _isLoading;
  List<LadderListModel> get stockLadders => _stockLadders;
  List<bool> get ladderExpansionControllers => _ladderExpansionControllers;

  set initializeExpansionTileControllers(int i) {
    _ladderExpansionControllers.clear();
    for (int j = 0; j < i; j++) {
      _ladderExpansionControllers.add(true);
    }
  }

  set toggleExpandLadderTileAtIndex(int i) {
    _ladderExpansionControllers[i] = !_ladderExpansionControllers[i];
    notifyListeners();
  }

  set toggleExpandLadderExpansionTile(bool expand) {
    for (int i = 0; i < _ladderExpansionControllers.length; i++) {
      _ladderExpansionControllers[i] = expand;
    }
    notifyListeners();
  }

  set defaultVisibilitySOfLadderBtns(int i) {
    for (int j = 0; j < _stockLadders.length; j++) {
      for (int k = 0; k < _stockLadders[j].ladders.length; k++) {
        _stockLadders[j].ladders[k].isVisible = false;
      }
    }
  }

  void toggleVisibilityOfLadderBtns(int stockIndex, int ladderIndex) {
    _stockLadders[stockIndex].ladders[ladderIndex].isVisible =
        !_stockLadders[stockIndex].ladders[ladderIndex].isVisible;
    for (int i = 0; i < _stockLadders.length; i++) {
      for (int j = 0; j < _stockLadders[i].ladders.length; j++) {
        if (stockIndex != i) {
          _stockLadders[i].ladders[j].isVisible = false;
        } else {
          if (ladderIndex != j) {
            _stockLadders[i].ladders[j].isVisible = false;
          }
        }
      }
    }
    notifyListeners();
  }

  set updateStockFilterAtIndex(int index) {
    switch (_stockLadders[index].selectedFilter) {
      case FilterOption.active:
        {
          _stockLadders[index].selectedFilter = FilterOption.inactive;
          notifyListeners();
          break;
        }
      case FilterOption.both:
        {
          _stockLadders[index].selectedFilter = FilterOption.active;
          notifyListeners();
          break;
        }
      case FilterOption.inactive:
        {
          _stockLadders[index].selectedFilter = FilterOption.both;
          notifyListeners();
          break;
        }
    }
  }

  Future<bool> fetchAllLadder(
      CurrencyConstants currencyConstantsProvider) async {
    try {
      GetLadderResponse? res =
          await LadderRestApiService().getLadder(currencyConstantsProvider);
      if (res?.status == true && res?.data != null) {
        initializeExpansionTileControllers = res!.data!.length;
        _isLoading = false;
        List<LadderListModel> stockLadders = [];
        for (var i in res.data!) {
          List<Ladder> ladders = [];
          if (i.ladderData != null) {
            for (var j in i.ladderData!) {
              ladders.add(Ladder(
                  isVisible: false,
                  ladCashAllocated: j.ladCashAllocated ?? "0.0",
                  ladCashGain: j.ladCashGain ?? "0.0",
                  ladCashLeft: j.ladCashLeft ?? "0.0",
                  ladCashNeeded: j.ladCashNeeded ?? "0.0",
                  ladNumOfStepsAbove: j.ladNumOfStepsAbove ?? 0,
                  ladNumOfStepsBelow: j.ladNumOfStepsBelow ?? 0,
                  ladCurrentQuantity: j.ladCurrentQuantity ?? 0,
                  ladDefaultBuySellQuantity: j.ladDefaultBuySellQuantity ?? 0,
                  ladExchange: j.ladExchange ?? "",
                  ladExtraCashGenerated: j.ladExtraCashGenerated ?? "0.0",
                  ladExtraCashLeft: j.ladExtraCashLeft ?? "0.0",
                  ladId: j.ladId ?? 0,
                  ladInitialBuyExecuted: j.ladInitialBuyExecuted ?? 0,
                  ladName: j.ladName ?? "",
                  ladInitialBuyPrice: j.ladInitialBuyPrice ?? "0.0",
                  ladInitialBuyQuantity: j.ladInitialBuyQuantity ?? 0,
                  ladMinimumPrice: j.ladMinimumPrice ?? "0.0",
                  ladRealizedProfit: j.ladRealizedProfit ?? "0.0",
                  ladStatus: j.ladStatus == "InActive"
                      ? FilterOption.active
                      : FilterOption.inactive,
                  ladTargetPrice: j.ladTargetPrice ?? "0.0",
                  ladTicker: j.ladTicker ?? "",
                  ladTickerId: j.ladTickerId ?? 0,
                  ladTradingMode: j.ladTradingMode ?? "Simulation",
                  ladUserId: j.ladUserId ?? 0,
                  ladDefinitionId: j.ladDefinitionId ?? 0,
                  ladLastTradeOrderPrice: j.ladLastTradeOrderPrice ?? 0,
                  ladLastTradePrice: j.ladLastTradePrice ?? 0,
                  ladPositionId: j.ladPositionId,
                  ladRecentTradeId: j.ladRecentTradeId));
              print("test 1");
            }
            stockLadders.add(LadderListModel(
                ladders: ladders,
                stockName: i.stockName,
                currentPrice: i.currentPrice));
          }
        }
        _stockLadders = stockLadders;
        notifyListeners();
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
