import 'dart:math';

import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/AB_Ladder/services/ladder_rest_api_service.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';

class LadderCashHandler {
  double? rPrior;
  double? rNew;
  double newCashAllocated;
  double? stocksToBeBought;
  double? newCashNeeded;
  LadderCashHandler({required this.newCashAllocated});
  void calculatedFunction() async {
    CurrencyConstants currencyConstants = new CurrencyConstants();
    GetLadderResponse res =
        await LadderRestApiService().getLadder(currencyConstants) ??
            GetLadderResponse();
    for (int i = 0; i < res.data!.length; i++) {
      for (int j = 0; j < res.data![i].ladderData!.length; j++) {
        print("StockName ${res.data![i].stockName}");
        LadderData ladderData = res.data![i].ladderData![j];
        double currenPrice =
            (double.tryParse(res.data![i].currentPrice ?? "0.0") ?? 0.0);

        double targetPrice =
            (double.tryParse(ladderData.ladTargetPrice ?? "0.0") ?? 0.0);

        stocksToBeBought = (newCashAllocated / currenPrice) *
            (1 - (currenPrice / (2 * targetPrice - currenPrice)));

        int initialBuyQuantity = (ladderData.ladInitialBuyQuantity ?? 0);

        rPrior = initialBuyQuantity / (targetPrice - currenPrice);

        rNew = ((newCashAllocated - (currenPrice * stocksToBeBought!)) *
                2 /
                pow(currenPrice, 2)) +
            rPrior!;

        newCashNeeded = (pow(currenPrice, 2) * rNew!) / 2;
        print("here is the calculated currentPrice: $currenPrice");
        print("here is the calculated targetPrice: $targetPrice");
        print("here is the calculated stocksToBeBought: $stocksToBeBought");
        print("here is the calculated initialBuyQuantity: $initialBuyQuantity");
        print("here is the calculated rPrior: $rPrior");
        print("here is the calculated rNew: $rNew");
        print("here is the calculated newCashNeeded: $newCashNeeded");
      }
    }
  }
}

void main() {
  LadderCashHandler ladderCashHandler =
      new LadderCashHandler(newCashAllocated: 500000);
  ladderCashHandler.calculatedFunction();
}
