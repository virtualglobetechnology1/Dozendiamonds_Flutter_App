import 'package:dozen_diamond/F_Funds/models/account_detail_response.dart';
import 'package:dozen_diamond/F_Funds/models/get_user_account_details_respone_addFunds.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/F_Funds/services/funds_rest_api_service.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../AB_Ladder/models/ladder_list_model.dart';
import '../models/get_ladder_response.dart';

class FundsProvider extends ChangeNotifier {
  List<LadderListModel> _stockLadders = [];
  GetUserAccountDetailsResponse? _getUserAccountDetails;
  bool _isLoading = true;
  List<bool> _ladderExpansionControllers = [];
  AccountDetailResponse? _accountDetails;
  PortfolioCashDetails _portfolioCashDetails = PortfolioCashDetails();

  PortfolioCashDetails get portfolioCashDetails => _portfolioCashDetails;

  List<LadderListModel> get stockLadders => _stockLadders;

  GetUserAccountDetailsResponse? get getUserAccountDetails =>
      _getUserAccountDetails;

  set updatePortfolioCashDetails(PortfolioCashDetails newValues) {
    _portfolioCashDetails = newValues;
    notifyListeners();
  }

  set initializeExpansionTileControllers(int i) {
    _ladderExpansionControllers.clear();
    for (int j = 0; j < i; j++) {
      _ladderExpansionControllers.add(true);
    }
  }

  void calculatePortfolioCashDetails(List<LadderListModel> _stockLadders,
      GetUserAccountDetailsResponse _getUserAccountDetails) {
    double cashLeftInActiveLadders = 0.0;
    double unallocatedCashLeftForTrading = double.tryParse(
            _getUserAccountDetails!.data!.userAccntDeposite ?? "0.0") ??
        0.0;
    double extraCashLeft = 0;
    double totalCashNeededByActiveLadders = 0.0;
    double totalCashGain = 0.0;

    for (int i = 0; i < _stockLadders.length; i++) {
      for (int j = 0; j < _stockLadders[i].ladders.length; j++) {
        if (_stockLadders[i].ladders[j].status == FilterOption.active) {
          double tempStepSize = (_stockLadders[i].ladders[j].targetPrice -
                  _stockLadders[i].ladders[j].initialPurchasePrice) /
              _stockLadders[i].ladders[j].numberOfStepAboveInitialPurchase;
          double lastTradePrice = 0.0;
          lastTradePrice = _stockLadders[i].ladders[j].ladLastStepPrice != null
              ? _stockLadders[i].ladders[j].ladLastStepPrice!
              : _stockLadders[i].ladders[j].initialPurchasePrice;

          double cashNeeded = 0.0;
          double averagePurchasePrice = lastTradePrice / 2;
          double numberOfStepsTillMinimumPriceFromCurrentPrice =
              (lastTradePrice / tempStepSize);
          cashNeeded = numberOfStepsTillMinimumPriceFromCurrentPrice *
              _stockLadders[i].ladders[j].defaultBuySellQty *
              averagePurchasePrice;
          if (_stockLadders[i].ladders[j].ladCurrentQuantiy == 0) {
            cashNeeded += _stockLadders[i].ladders[j].iBq *
                _stockLadders[i].ladders[j].initialPurchasePrice;
          }
          totalCashNeededByActiveLadders += cashNeeded;
          double cashLeft = _stockLadders[i].ladders[j].ladMaxPurchaseCashGain +
              (double.tryParse(
                      _stockLadders[i].ladders[j].ladCashGain ?? "0.0") ??
                  0.0);
          extraCashLeft += cashLeft - cashNeeded;
          totalCashGain += double.tryParse(
                  _stockLadders[i].ladders[j].ladCashGain ?? "0.0") ??
              0.0;
          print("paneer ${totalCashGain}");
          unallocatedCashLeftForTrading -=
              _stockLadders[i].ladders[j].ladMaxPurchaseCashGain;
          cashLeftInActiveLadders += cashLeft;
        }
      }
    }
    updatePortfolioCashDetails = PortfolioCashDetails(
      cashForNewLadders: unallocatedCashLeftForTrading + extraCashLeft,
      cashLeft: unallocatedCashLeftForTrading + cashLeftInActiveLadders,
      cashLeftInActiveLadders: cashLeftInActiveLadders,
      cashNeededForActiveLadders: totalCashNeededByActiveLadders,
      extraCashLeft: extraCashLeft,
      fundsInplay: unallocatedCashLeftForTrading +
          cashLeftInActiveLadders -
          totalCashGain,
      totalCashGain: totalCashGain,
      unallocatedCashLeftForTrading: unallocatedCashLeftForTrading,
    );
  }

  bool get isLoading => _isLoading;
  AccountDetailResponse? get accountDetails => _accountDetails;

  set updateApiStatus(bool newStatus) {
    _isLoading = newStatus;
    notifyListeners();
  }

  Future<bool> fetchAllLadderForAddFunds() async {
    try {
      GetLadderResponse? res = await FundsRestApiService().getLadder();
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
              print("test 1");
            }
            stockLadders
                .add(LadderListModel(ladders: ladders, stockName: i.stockName));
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

  Future<bool> fetchUserAccountDetailsForAddFunds() async {
    try {
      _getUserAccountDetails =
          await FundsRestApiService().getUserAccountDetails();
      ApiStateProvider().resetApiRetry();
      notifyListeners();
      if (_getUserAccountDetails!.status!) {
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> getAllDetailsForFunds() async {
    await fetchAllLadderForAddFunds();
    await fetchUserAccountDetailsForAddFunds();
    return calculatePortfolioCashDetails(
        _stockLadders, _getUserAccountDetails!);
  }
}
