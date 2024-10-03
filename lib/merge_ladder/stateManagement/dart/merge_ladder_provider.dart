
import 'package:flutter/material.dart';

import '../../model/ladder_list_model.dart';

class MergeLadderProvider extends ChangeNotifier {
  MergeLadderProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  double availableCashInAccount = 1000000;
  double target = 8630.30;
  double cashAlreadyAllocated = 975223.90;
  double stepSize = 113.56;
  int orderSize = 4;
  double currentPrice = 4437.44;
  int currentStockOwn = 156;
  double cashNeeded = 319321.10;

  String _selectedLadder = "";

  String get selectedLadder => _selectedLadder;

  set selectedLadder(String value) {
    _selectedLadder = value;
    notifyListeners();
  }

  List<LadderListModel> stockLadders = [
    LadderListModel(
      stockName: 'TCS',
      currentPrice: "5000.00",
      ladders: [
        Ladder(
            ladId: 351,
            ladUserId: 717,
            ladDefinitionId: 406,
            ladPositionId: null,
            ladTicker: 'TCS',
            ladName: '001',
            ladStatus: FilterOption.active,
            ladTickerId: 9418,
            ladExchange: 'BSE',
            ladTradingMode: 'SIMULATION',
            ladCashAllocated: '495000.0',
            ladCashGain: '75.76',
            ladCashLeft: '0.0',
            ladLastTradePrice: 495000.0,
            ladLastTradeOrderPrice: 0.0,
            ladMinimumPrice: '0.0',
            ladExtraCashGenerated: '0.0',
            ladExtraCashLeft: '',
            ladRealizedProfit: '0.0',
            ladInitialBuyQuantity: 66,
            ladDefaultBuySellQuantity: 1,
            ladTargetPrice: '10000.0',
            ladNumOfStepsAbove: 40,
            ladNumOfStepsBelow: 40,
            ladCashNeeded: '165000.0',
            ladInitialBuyPrice: '5000.0',
            ladCurrentQuantity: 0,
            ladInitialBuyExecuted: 0
        )
      ]

    ),

    LadderListModel(
        stockName: 'ATGL',
        currentPrice: "5000.00",
        ladders: [
          Ladder(
              ladId: 352,
              ladUserId: 717,
              ladDefinitionId: 407,
              ladPositionId: null,
              ladTicker: 'ATGL',
              ladName: '001',
              ladStatus: FilterOption.active,
              ladTickerId: 6144,
              ladExchange: 'BSE',
              ladTradingMode: 'SIMULATION',
              ladCashAllocated: '495000.0',
              ladCashGain: '75.76',
              ladCashLeft: '0.0',
              ladLastTradePrice: 495000.0,
              ladLastTradeOrderPrice: 0.0,
              ladMinimumPrice: '0.0',
              ladExtraCashGenerated: '0.0',
              ladExtraCashLeft: '',
              ladRealizedProfit: '0.0',
              ladInitialBuyQuantity: 66,
              ladDefaultBuySellQuantity: 1,
              ladTargetPrice: '10000.0',
              ladNumOfStepsAbove: 40,
              ladNumOfStepsBelow: 40,
              ladCashNeeded: '165000.0',
              ladInitialBuyPrice: '5000.0',
              ladCurrentQuantity: 0,
              ladInitialBuyExecuted: 0
          )
        ]

    )
  ];
}