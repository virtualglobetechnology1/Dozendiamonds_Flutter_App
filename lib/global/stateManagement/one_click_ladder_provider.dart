import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/past_data_graphical_view/statemangement/past_data_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../AB_ladder/models/create_ladder_request.dart';
import '../../AB_ladder/models/create_ladder_response.dart';
import '../../AB_ladder/services/ladder_rest_api_service.dart';
import '../../ZI_Search/models/selected_stock_model.dart';
import '../../create_ladder_detailed/stateManagement/create_ladder_provider.dart';

class OneClickLadderProvider extends ChangeNotifier {

  double targetPriceMultiplier = 1.2;
  double cashAllocated = 500000;
  double initialBuyPrice = 0.0;
  double targetPrice = 0.0;
  double initialBuyCash = 0.0;
  double actualInitialBuyCash = 0.0;
  int initialBuyQty = 0;
  double stepSize = 0.0;
  double numberOfStepsAbove = 40;
  int numberOfStepsBelow = 0;
  int buySellQty = 0;
  double cashNeeded = 0;
  double cashLeft = 0;
  double actualCashAllocated = 0;


  Future<void> creteOneClickLadder(int tickerId, String ticker, double tickerPrice, BuildContext context) async {


    try {

      CreateLadderProvider? createLadderProvider;

      createLadderProvider = Provider.of<CreateLadderProvider>(context, listen: false);

      await createLadderProvider.stockRecommendationParameters([SelectedTickerModel(ssTicker: ticker)]);

      if(createLadderProvider.stockRecommendedParametersData[ticker] != null) {
        targetPriceMultiplier = double.tryParse(createLadderProvider.stockRecommendedParametersData[ticker]?.targetPriceMultipler ?? "0.0") ?? 0.0;
        numberOfStepsAbove = (double.tryParse(createLadderProvider.stockRecommendedParametersData[ticker]!.stepsAbove.toString()) ?? 40);
      }

      targetPrice = targetPriceMultiplier * tickerPrice;
      initialBuyPrice = tickerPrice;
      double k = targetPrice / initialBuyPrice;
      initialBuyCash = (((2 * k) - 2) / ((2 * k) - 1)) * cashAllocated;
      initialBuyQty = (initialBuyCash / initialBuyPrice).floor();
      actualInitialBuyCash = initialBuyQty * initialBuyPrice;
      stepSize = ((targetPrice - initialBuyPrice) / numberOfStepsAbove);
      numberOfStepsBelow = (initialBuyPrice / stepSize).floor();
      buySellQty = (initialBuyQty / numberOfStepsAbove).ceil();
      cashNeeded = buySellQty * numberOfStepsBelow * (initialBuyPrice / targetPriceMultiplier);
      cashLeft = cashAllocated - initialBuyQty * initialBuyPrice;
      actualCashAllocated = (initialBuyQty * initialBuyPrice) + cashNeeded;

      double extraCash = await getExtraCashPerMonthOfAStock(
          stockName: ticker,
          initialBuyPrice: tickerPrice,
          targetPrice: targetPrice,
          noOfStepsAbove: numberOfStepsAbove,
          noOfStepsBelow: numberOfStepsBelow,
          defaultBuySellQty: buySellQty,
          stepSize: stepSize,
          initialBuyQty: initialBuyQty);

      CreateLadderResponse? res = await LadderRestApiService().createLadder(
        CreateLadderRequest(
            ladTickerId: tickerId,
            ladDefaultBuySellQuantity: buySellQty,
            ladInitialBuyQuantity: initialBuyQty,
            ladInitialBuyPrice: initialBuyPrice,
            ladMinimumPrice: 0,
            ladTargetPrice: targetPrice,
            ladCashAllocated: actualCashAllocated,
            ladCashNeeded: cashNeeded,
            ladNumOfStepsAbove: numberOfStepsAbove,
            ladNumOfStepsBelow: numberOfStepsBelow,
            ladStepSize: stepSize,
            targetPriceMultiplier: targetPriceMultiplier,
            continueTradingAfterHittingTargetPrice: true,
            ladCashAssigned: actualCashAllocated,
            estimatedExtraCashPerMonth: extraCash
        ),
      );

      Fluttertoast.showToast(msg: res!.message!);

    } on HttpApiException catch (err) {

      showDialog(
        context: context,
        builder: (context) {
          return errorDialog(err.errorTitle, context);
        },
      );

    }

  }

  Widget errorDialog(String msg, BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  msg,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () async {
                        Navigator.of(context).pop("ladderCreated");
                      },
                      child: const Text(
                        "OK",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}