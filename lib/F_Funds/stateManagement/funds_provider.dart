import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/F_Funds/models/account_detail_response.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../AB_Ladder/models/ladder_list_model.dart';
import '../../global/functions/helper.dart';
import '../services/funds_rest_api_service.dart';

class FundsProvider extends ChangeNotifier {
  bool _isLoading = true;
  AccountDetailResponse? _accountDetails;
  PortfolioCasDetails _portfolioCashDetails = PortfolioCasDetails();

  PortfolioCasDetails get portfolioCasDetails => _portfolioCashDetails;

  set updatePortfolioCashDetails(PortfolioCasDetails newValues) {
    _portfolioCashDetails = newValues;
    notifyListeners();
  }

  PortfolioCasDetails calculatePortfolioCashDetails(
      LadderProvider ladderProvider,
      CustomHomeAppBarProvider customHomeAppBarProvider) {
    double cashLeftInActiveLadders = 0.0;
    double unallocatedCashLeftForTrading = double.tryParse(
            customHomeAppBarProvider
                    .getUserAccountDetails!.data!.userAccntDeposite ??
                "0.0") ??
        0.0;
    double extraCashLeft = 0;
    double totalCashNeededByActiveLadders = 0.0;
    double totalCashGain = 0.0;

    for (int i = 0; i < ladderProvider.stockLadders.length; i++) {
      for (int j = 0; j < ladderProvider.stockLadders[i].ladders.length; j++) {
        if (ladderProvider.stockLadders[i].ladders[j].status ==
            FilterOption.active) {
          double tempStepSize =
              (ladderProvider.stockLadders[i].ladders[j].targetPrice -
                      ladderProvider
                          .stockLadders[i].ladders[j].initialPurchasePrice) /
                  ladderProvider.stockLadders[i].ladders[j]
                      .numberOfStepAboveInitialPurchase;
          double lastTradePrice = 0.0;
          lastTradePrice =
              ladderProvider.stockLadders[i].ladders[j].ladLastStepPrice != null
                  ? ladderProvider.stockLadders[i].ladders[j].ladLastStepPrice!
                  : ladderProvider
                      .stockLadders[i].ladders[j].initialPurchasePrice;

          double cashNeeded = 0.0;
          double averagePurchasePrice = lastTradePrice / 2;
          double numberOfStepsTillMinimumPriceFromCurrentPrice =
              (lastTradePrice / tempStepSize);
          cashNeeded = numberOfStepsTillMinimumPriceFromCurrentPrice *
              ladderProvider.stockLadders[i].ladders[j].defaultBuySellQty *
              averagePurchasePrice;
          if (ladderProvider.stockLadders[i].ladders[j].ladCurrentQuantiy ==
              0) {
            cashNeeded += ladderProvider.stockLadders[i].ladders[j].iBq *
                ladderProvider.stockLadders[i].ladders[j].initialPurchasePrice;
          }
          totalCashNeededByActiveLadders += cashNeeded;
          double cashLeft = ladderProvider
                  .stockLadders[i].ladders[j].ladMaxPurchaseCashGain +
              (double.tryParse(
                      ladderProvider.stockLadders[i].ladders[j].ladCashGain ??
                          "0.0") ??
                  0.0);
          extraCashLeft += cashLeft - cashNeeded;
          print(
              "paneer ${ladderProvider.stockLadders[i].ladders[j].ladMaxPurchaseCashGain} ${(double.tryParse(ladderProvider.stockLadders[i].ladders[j].ladCashGain ?? "0.0") ?? 0.0)} ${floorToSpecifiedPrecision(value: cashNeeded)},,,,${extraCashLeft}");
          unallocatedCashLeftForTrading -=
              ladderProvider.stockLadders[i].ladders[j].ladMaxPurchaseCashGain;
          cashLeftInActiveLadders += cashLeft;
        }
      }
    }
    return PortfolioCasDetails(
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

  Future<void> getAccountDetail() async {
    try {
      AccountDetailResponse? value =
          await FundsRestApiService().accountDetails();
      if (value!.status!) {
        _accountDetails = value;
        updateApiStatus = false;
        notifyListeners();
      }
    } catch (e) {
      throw e;
    }
  }
}
