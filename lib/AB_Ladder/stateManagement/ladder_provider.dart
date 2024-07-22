import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';

import '../services/ladder_rest_api_service.dart';

class LadderProvider extends ChangeNotifier {
  List<LadderListModel> _ladders = [];
  bool _isLoading = true;
  List<bool> _ladderExpansionControllers = [];

  bool get isLoading => _isLoading;
  List<LadderListModel> get ladders => _ladders;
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
    for (int j = 0; j < _ladders.length; j++) {
      for (int k = 0; k < _ladders[j].ladders.length; k++) {
        _ladders[j].ladders[k].isVisible = false;
      }
    }
  }

  void toggleVisibilityOfLadderBtns(int stockIndex, int ladderIndex) {
    _ladders[stockIndex].ladders[ladderIndex].isVisible =
        !_ladders[stockIndex].ladders[ladderIndex].isVisible;
    for (int i = 0; i < _ladders.length; i++) {
      for (int j = 0; j < _ladders[i].ladders.length; j++) {
        if (stockIndex != i) {
          _ladders[i].ladders[j].isVisible = false;
        } else {
          if (ladderIndex != j) {
            _ladders[i].ladders[j].isVisible = false;
          }
        }
      }
    }
    notifyListeners();
  }

  set updateStockFilterAtIndex(int index) {
    switch (_ladders[index].selectedFilter) {
      case FilterOption.active:
        {
          _ladders[index].selectedFilter = FilterOption.inactive;
          notifyListeners();
          break;
        }
      case FilterOption.both:
        {
          _ladders[index].selectedFilter = FilterOption.active;
          notifyListeners();
          break;
        }
      case FilterOption.inactive:
        {
          _ladders[index].selectedFilter = FilterOption.both;
          notifyListeners();
          break;
        }
    }
  }

  Future<bool> fetchAllLadder() async {
    try {
      GetLadderResponse? res = await LadderRestApiService().getLadder();
      ApiStateProvider().resetApiRetry();
      if (res?.status == true && res?.data != null) {
        initializeExpansionTileControllers = res!.data!.length;
        _isLoading = false;
        List<LadderListModel> stockLadders = [];
        for (var i in res.data!) {
          List<Ladder> ladders = [];
          if (i.ladderData != null) {
            for (var j in i.ladderData!) {
              ladders.add(Ladder(
                initialPurchasePrice:
                    double.tryParse(j.initialPurchasePrice ?? "0.0") ?? 0.0,
                numberOfStepAboveInitialPurchase:
                    j.ladNumOfStepsAboveInitial ?? 0,
                ladCostForAllStock:
                    double.tryParse(j.ladCashGainForAllStock ?? "0.0") ?? 0.0,
                ladCashGainForNewStock:
                    double.tryParse(j.ladCashGainForNewStock ?? "0.0") ?? 0.0,
                ladName: j.ladLadderName.toString(),
                ladStockName: j.ladStockName.toString(),
                stockBoughtAfterInitialPurchase:
                    j.ladStocksBoughtAfterInitalPurchase ?? 0,
                ladderId: j.ladId ?? 0,
                title: j.ladStockName.toString(),
                status: j.ladStatus.toString() == "INACTIVE"
                    ? FilterOption.inactive
                    : FilterOption.active,
                subTitle: j.ladLadderName.toString(),
                trailingcolor: Colors.green,
                ladCashInitialAllocated:
                    double.tryParse(j.ladCashInitialAllocated ?? "0.0") ?? 0.0,
                currentPrice: double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                iBq: j.ladInitialBuyQuantity ?? 0,
                ladMaxPurchaseCashGain:
                    double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ?? 0.0,
                minimumPrice:
                    double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                targetPrice: double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                reinvestProfit: j.ladReinvestProfit ?? false,
                isVisible: false,
                marketOrder: j.ladMarketOrder ?? false,
                ladCashNeeded: j.ladCashNeeded ?? "",
                ladCashAllocated: j.ladCashAllocated,
                ladCashGain: j.ladCashGain ?? "0.0",
                ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                ladCashAvailable: j.ladAvailableCash ?? "0.0",
                ladExtraCash: j.ladExtraCash ?? "0.0",
                ladLastStepPrice: double.tryParse(j.ladLastStepPrice ?? "null"),
                ladLastTradePrice:
                    double.tryParse(j.ladLastTradePrice ?? "null"),
              ));
            }
            stockLadders
                .add(LadderListModel(ladders: ladders, stockName: i.stockName));
          }
        }
        _ladders = stockLadders;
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
