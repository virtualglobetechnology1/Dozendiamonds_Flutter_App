// import 'package:dozen_diamond/AB_Ladder/stateManagement/buy_sell_provider.dart';
// import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
// import 'package:dozen_diamond/global/models/http_api_exception.dart';

// import '../../global/services/num_formatting.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:provider/provider.dart';

// // import '../models/create_ladder_response.dart';
// // import '../models/delete_ladder_request.dart';
// import '../../AB_ladder/models/ladder_list_model.dart';
// import '../../AB_ladder/widgets/line_chart_sample4.dart';
// import '../../AB_ladder/widgets/stockladder1.dart';

// // import '../models/toggle_laddder_activation_status_request.dart';
// // import '../models/update_ladder_request.dart';
// // import '../models/update_ladder_response.dart';
// // import '../services/ladder_rest_api_service.dart';

// class CurrentStepSize {
//   double currentStepSize = 5.0;
// }

// bool _isVisible = true;

// var noOfSharesBoughtAndSoldAtEveryStep = 2.0;

// class ReviewLadderDialog extends StatefulWidget {
//   final int tickerId;
//   final double initialyProvidedTargetPrice;
//   final String stockName;
//   final String initialPurchasePrice;
//   final String currentStockPrice;
//   final double minimumPriceForUpdateLadder;
//   final double allocatedCash;
//   final Function? updateLadderList;
//   final int? ladderId;
//   final String? ladStatus;
//   final String? ladderName;
//   final bool? isMarketOrder;
//   final int setDefaultBuySellQty;
//   final int initialBuyQty;
//   final bool? newLadder;
//   final int? symSecurityCode;
//   final double stepSize;
//   final double cashNeeded;
//   final int numberOfStepsAbove;
//   final int numberOfStepsBelow;
//   final double actualCashAllocated;
//   final double actualInitialBuyCash;

//   ReviewLadderDialog({
//     Key? key,
//     required this.initialyProvidedTargetPrice,
//     required this.numberOfStepsAbove,
//     required this.numberOfStepsBelow,
//     required this.actualInitialBuyCash,
//     this.initialPurchasePrice = "0.0",
//     required this.currentStockPrice,
//     required this.allocatedCash,
//     this.stockName = "",
//     required this.tickerId,
//     required this.stepSize,
//     this.minimumPriceForUpdateLadder = 0.0,
//     this.updateLadderList,
//     this.ladderId,
//     this.ladStatus,
//     this.ladderName,
//     required this.cashNeeded,
//     this.isMarketOrder = false,
//     required this.initialBuyQty,
//     required this.setDefaultBuySellQty,
//     this.newLadder = true,
//     this.symSecurityCode,
//     required this.actualCashAllocated,
//   }) : super(key: key);

//   @override
//   State<ReviewLadderDialog> createState() => _ReviewLadderDialogState();
// }

// class _ReviewLadderDialogState extends State<ReviewLadderDialog> {
//   late TradeMainProvider tradeMainProvider;
//   // final CurrentStepSize _currentStepSize = CurrentStepSize();
//   ScrollController _dialogBoxScrollController = ScrollController();
//   BuySellProvider? _buySellProvider;
//   var graphicalModeEnable = false;
//   // final iBQTEditingContoller = TextEditingController();
//   // final minimumPriceEditingContoller = TextEditingController();
//   // final targetPriceEditingController = TextEditingController();
//   // final maxPurchaseCashGainEditingContoller = TextEditingController();
//   // final initialPurchasePriceController = TextEditingController();
//   // final defaultBuySellQtyController = TextEditingController();
//   double _initialBuyPrice = 0.0;
//   double _stepSize = 0.0;
//   double _minimumPrice = 0.0;
//   double _targetPrice = 0.0;
//   int _noOfStepsAboveInitialPurchasePrice = 0;
//   int _noOfStepsBelowPurchasePrice = 0;
//   int _initialBuyQty = 0;
//   int _defaultBuySellQty = 0;
//   bool _loadingHistoricalData = true;
//   bool _symbolDataAvailable = true;

//   // bool? marketOrder;
//   // bool optimizeSTM = true;
//   // var defaultBuySellQty = 0;
//   // var _initialBuyQty = 0;
//   // var minimumPrice = 0.0;
//   // var _maxPurchaseCashGain = 0.0;
//   // var _avgPrice = 0.0;
//   // var _stepSize = 0.0;
//   // var _noOfStocksBoughtAfterFirstPurchase = 0;
//   // var _cashGainAfterInitialPurchase = 0.0;
//   // var _initialPurchaseCashGain = 0.0;
//   // var k = 0.0;
//   // bool acceptOptimizedValues = true;

//   // double allocatedCashByIncreasingBuySellQty = 0.0;
//   // double allocatedCashByDecreasingBuySellQty = 0.0;

//   // String? targetPriceErrorText;
//   // String? minimumPriceErrorText;
//   // String? initPurchPriceErrorText;
//   // String? defaultBuySellQtyErrorText;

//   final List<double> _ladderLinesValueAboveCP = [];
//   final List<double> _ladderLinesValueBelowCP = [];
//   final List<String> _stoocksBoughtSoldQtyAboveCp = [];
//   final List<String> _stoocksBoughtSoldQtyBelowCp = [];
//   final List<int> _stocksHeldAboveCP = [];
//   final List<int> _stocksHeldBelowCP = [];
//   // var _initialBuyPrice = 0.0;
//   // int _noOfStepsAboveInitialPurchasePrice = 0;
//   // int _noOfStepsBelowPurchasePrice = 0;
//   VoidCallback? _updateSrollToCpCellFunction;

//   @override
//   void initState() {
//     super.initState();
//     _buySellProvider = Provider.of(context, listen: false);
//     getHistoricalData();
//     assignInitialValuesToVariables();
//   }

//   void assignInitialValuesToVariables() {
//     _initialBuyPrice = double.tryParse(widget.initialPurchasePrice) ?? 0.0;
//     _stepSize = widget.stepSize;
//     _minimumPrice = widget.minimumPriceForUpdateLadder;
//     _targetPrice = widget.initialyProvidedTargetPrice;
//     _noOfStepsAboveInitialPurchasePrice = widget.numberOfStepsAbove;
//     _noOfStepsBelowPurchasePrice = widget.numberOfStepsBelow;
//     _initialBuyQty = widget.initialBuyQty;
//     _defaultBuySellQty = widget.setDefaultBuySellQty;

//     // targetPriceEditingController.text =
//     //     widget.initialyProvidedTargetPrice.toString();

//     // initialPurchasePriceController.text =
//     //     widget.initialPurchasePrice ?? widget.currentStockPrice;

//     // marketOrder = widget.isMarketOrder ?? true;

//     // double iPP = double.tryParse(widget.initialPurchasePrice ?? "0.0") ?? 0.0;

//     // final cP = double.tryParse(widget.currentStockPrice) ?? 0.0;

//     // minimumPrice = widget.minimumPriceForUpdateLadder;
//     // minimumPriceEditingContoller.text = minimumPrice.toStringAsFixed(0);

//     // _initialBuyPrice = widget.initialPurchasePrice != null ? iPP : cP;
//     // final targetPrice = widget.initialyProvidedTargetPrice ?? 0.0;
//     // k = targetPrice / _initialBuyPrice;
//     // _initialBuyQty = ((widget.allocatedCash / _initialBuyPrice) *
//     //         ((2 * k - 2) / (2 * k - 1)))
//     //     .floor();
//     // defaultBuySellQty =
//     //     widget.setDefaultBuySellQty ?? (_initialBuyQty / 40).floor();
//     // defaultBuySellQtyController.text = defaultBuySellQty.toString();
//     _updateLadder(useDefaultBuySellQty: false);
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     _buySellProvider!.clearHistoricalData();
//     _buySellProvider!.resetAllVariable();
//   }

//   // int floorCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //     {required int numOfStepsAbove,
//   //     required int buySellQty,
//   //     required double avgPurchasePrice}) {
//   //   int tempInitialBuyQty = numOfStepsAbove * buySellQty;
//   //   double tempStepSize =
//   //       ((double.tryParse(targetPriceEditingController.text) ??
//   //                   2 * _initialBuyPrice) -
//   //               _initialBuyPrice) /
//   //           numOfStepsAbove;
//   //   double tempInitialPurchaseCashGain =
//   //       tempInitialBuyQty * _initialBuyPrice;
//   //   double tempCashLeft = widget.allocatedCash - tempInitialPurchaseCashGain;
//   //   double tempStocksToBeBoughtInFuture =
//   //       (_initialBuyPrice / tempStepSize) * buySellQty;
//   //   double tempCashNeeded = tempStocksToBeBoughtInFuture * avgPurchasePrice;

//   //   if (tempCashNeeded > tempCashLeft) {
//   //     return numOfStepsAbove - 1;
//   //   } else {
//   //     return floorCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //         avgPurchasePrice: avgPurchasePrice,
//   //         buySellQty: buySellQty,
//   //         numOfStepsAbove: numOfStepsAbove + 1);
//   //   }
//   // }

//   // void calculateAllocatedCashByFlooringBuySellQty(
//   //     {bool updateOriginalValues = false, bool useDefaultBuySellQty = true}) {
//   //   double k = (double.tryParse(targetPriceEditingController.text) ??
//   //           (2 * _initialBuyPrice)) /
//   //       _initialBuyPrice;

//   //   int tempInitialBuyQty = ((widget.allocatedCash / _initialBuyPrice) *
//   //           (((2 * k) - 2) / ((2 * k) - 1)))
//   //       .round();

//   //   int buySellQty = (tempInitialBuyQty / 40).floor();
//   //   if (useDefaultBuySellQty) {
//   //     buySellQty = defaultBuySellQty;
//   //   }

//   //   double averagePurchasePrice = _initialBuyPrice / 2;

//   //   int numberOfStepsAboveInitialBuyPrice =
//   //       floorCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //           avgPurchasePrice: averagePurchasePrice,
//   //           buySellQty: buySellQty,
//   //           numOfStepsAbove: 40);
//   //   int initialBuyQty = numberOfStepsAboveInitialBuyPrice * buySellQty;
//   //   double stepSize = ((double.tryParse(targetPriceEditingController.text) ??
//   //               (2 * _initialBuyPrice)) -
//   //           _initialBuyPrice) /
//   //       numberOfStepsAboveInitialBuyPrice;

//   //   double numberOfStepsBelowInitialBuyPrice = _initialBuyPrice / stepSize;
//   //   double stocksToBePurchasedInFuture =
//   //       numberOfStepsBelowInitialBuyPrice * buySellQty;
//   //   double cashNeeded = stocksToBePurchasedInFuture * averagePurchasePrice;
//   //   double adjustedCashAllocated =
//   //       cashNeeded + (_initialBuyPrice * initialBuyQty);
//   //   allocatedCashByDecreasingBuySellQty = adjustedCashAllocated;

//   //   if (updateOriginalValues) {
//   //     targetPriceEditingController.text =
//   //         (stepSize * numberOfStepsAboveInitialBuyPrice + _initialBuyPrice)
//   //             .toStringAsFixed(2);
//   //     _noOfStepsAboveInitialPurchasePrice = numberOfStepsAboveInitialBuyPrice;
//   //     _noOfStepsBelowPurchasePrice = numberOfStepsBelowInitialBuyPrice.floor();
//   //     _cashGainAfterInitialPurchase = cashNeeded;
//   //     _initialPurchaseCashGain = _initialBuyPrice * initialBuyQty;
//   //     _maxPurchaseCashGain =
//   //         _initialPurchaseCashGain + _cashGainAfterInitialPurchase;
//   //     maxPurchaseCashGainEditingContoller.text =
//   //         _maxPurchaseCashGain.toStringAsFixed(2);

//   //     defaultBuySellQty = buySellQty;
//   //     defaultBuySellQtyController.text = buySellQty.toString();
//   //     _stepSize = stepSize;
//   //     _initialBuyQty = initialBuyQty;
//   //   }
//   // }

//   // int ceilCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //     {required int tempNumOfStepsAbove,
//   //     required int buySellQty,
//   //     required double avgPurchasePrice}) {
//   //   int tempInitialBuyQty = tempNumOfStepsAbove * buySellQty;
//   //   double tempInitialPurchaseCashGain =
//   //       tempInitialBuyQty * _initialBuyPrice;
//   //   double cashLeft = widget.allocatedCash - tempInitialPurchaseCashGain;
//   //   double tempStepSize =
//   //       ((double.tryParse(targetPriceEditingController.text) ??
//   //                   2 * _initialBuyPrice) -
//   //               _initialBuyPrice) /
//   //           tempNumOfStepsAbove;

//   //   double stocksToBeBoughtInFuture =
//   //       (_initialBuyPrice / tempStepSize) * buySellQty;
//   //   double cashNeeded = avgPurchasePrice * stocksToBeBoughtInFuture;
//   //   if (cashNeeded < cashLeft) {
//   //     return tempNumOfStepsAbove;
//   //   } else {
//   //     return ceilCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //         tempNumOfStepsAbove: tempNumOfStepsAbove - 1,
//   //         buySellQty: buySellQty,
//   //         avgPurchasePrice: avgPurchasePrice);
//   //   }
//   // }

//   void getHistoricalData() async {
//     try {
//       await _buySellProvider!.getHistoricalDataOfStock(widget.stockName!);
//       _loadingHistoricalData = false;
//       _updateState();
//     } on HttpApiException catch (err) {
//       if (err.errorCode == 404 &&
//           err.errorTitle == "The symbol name is not found.") {
//         _loadingHistoricalData = false;
//         _symbolDataAvailable = false;
//         _updateState();
//       } else {
//         print(err);
//       }
//     }
//   }

//   // void calculateAllocatedCashByCeilingBuySellQty(
//   //     {bool updateOriginalValues = false, bool useDefaultBuySellQty = true}) {
//   //   int tempNumberOfStepsAbove = 40;
//   //   double k = (double.tryParse(targetPriceEditingController.text) ??
//   //           (2 * _initialBuyPrice)) /
//   //       _initialBuyPrice;

//   //   int tempInitialBuyQty = ((widget.allocatedCash / _initialBuyPrice) *
//   //           (((2 * k) - 2) / ((2 * k) - 1)))
//   //       .round();

//   //   int buySellQty = (tempInitialBuyQty / 40).ceil();
//   //   if (useDefaultBuySellQty) {
//   //     buySellQty = defaultBuySellQty;
//   //   }

//   //   double averagePurchasePrice = _initialBuyPrice / 2;

//   //   tempNumberOfStepsAbove = ceilCheckNumberOfStepsRequireToUtilizeMaxCashLeft(
//   //       tempNumOfStepsAbove: tempNumberOfStepsAbove,
//   //       buySellQty: buySellQty,
//   //       avgPurchasePrice: averagePurchasePrice);

//   //   int initialBuyQty = tempNumberOfStepsAbove * buySellQty;
//   //   double stepSize = ((double.tryParse(targetPriceEditingController.text) ??
//   //               (2 * _initialBuyPrice)) -
//   //           _initialBuyPrice) /
//   //       tempNumberOfStepsAbove;

//   //   double numberOfStepsBelowInitialBuyPrice = (_initialBuyPrice / stepSize);
//   //   double stocksToBePurchasedInFuture =
//   //       numberOfStepsBelowInitialBuyPrice * buySellQty;
//   //   double cashNeeded = stocksToBePurchasedInFuture * averagePurchasePrice;
//   //   double adjustedCashAllocated =
//   //       cashNeeded + (_initialBuyPrice * initialBuyQty);
//   //   allocatedCashByIncreasingBuySellQty = adjustedCashAllocated;

//   //   if (updateOriginalValues) {
//   //     targetPriceEditingController.text =
//   //         (stepSize * tempNumberOfStepsAbove + _initialBuyPrice)
//   //             .toStringAsFixed(2);
//   //     _noOfStepsAboveInitialPurchasePrice = tempNumberOfStepsAbove;
//   //     _noOfStepsBelowPurchasePrice = numberOfStepsBelowInitialBuyPrice.floor();
//   //     _cashGainAfterInitialPurchase = cashNeeded;
//   //     _initialPurchaseCashGain = _initialBuyPrice * initialBuyQty;
//   //     _maxPurchaseCashGain =
//   //         _initialPurchaseCashGain + _cashGainAfterInitialPurchase;
//   //     maxPurchaseCashGainEditingContoller.text =
//   //         _maxPurchaseCashGain.toStringAsFixed(2);

//   //     defaultBuySellQty = buySellQty;
//   //     defaultBuySellQtyController.text = buySellQty.toString();
//   //     _stepSize = stepSize;
//   //     _initialBuyQty = initialBuyQty;
//   //   }
//   // }

//   // void compareBothIncreaseDecreaseBuySellQtyStrategy(
//   //     {bool useDefaultBuySellQty = false}) {
//   //   calculateAllocatedCashByFlooringBuySellQty(
//   //       useDefaultBuySellQty: useDefaultBuySellQty);
//   //   calculateAllocatedCashByCeilingBuySellQty(
//   //       useDefaultBuySellQty: useDefaultBuySellQty);
//   //   if (allocatedCashByDecreasingBuySellQty >
//   //       allocatedCashByIncreasingBuySellQty) {
//   //     calculateAllocatedCashByFlooringBuySellQty(
//   //         updateOriginalValues: true,
//   //         useDefaultBuySellQty: useDefaultBuySellQty);
//   //   } else {
//   //     calculateAllocatedCashByCeilingBuySellQty(
//   //         updateOriginalValues: true,
//   //         useDefaultBuySellQty: useDefaultBuySellQty);
//   //   }
//   // }

//   void updateCpCellSrollFunction(VoidCallback fun) {
//     _updateSrollToCpCellFunction = fun;
//   }

//   void _updateState() {
//     if (mounted) {
//       setState(() {});
//     }
//   }

//   void ladderLinesValue() {
//     _ladderLinesValueAboveCP.add(_initialBuyPrice.toDouble());
//     var tempSum = _initialBuyPrice + _stepSize;
//     _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
//     for (var i = 1; i < _noOfStepsAboveInitialPurchasePrice; i++) {
//       print(1);
//       tempSum += _stepSize;
//       _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
//     }
//     // if (tempSum1 > 0) {
//     //     if (tempSum1 >= minimumPrice) {
//     //       _ladderLinesValueBelowCP.add(tempSum1.toDouble());
//     //     }
//     //   }
//     var tempSum1 = _initialBuyPrice - _stepSize;
//     _ladderLinesValueBelowCP.add(tempSum1.toDouble());
//     for (var i = 1; i < _noOfStepsBelowPurchasePrice; i++) {
//       tempSum1 -= _stepSize;
//       if (tempSum1 > 0) {
//         if (tempSum1 >= _minimumPrice) {
//           _ladderLinesValueBelowCP.add(tempSum1.toDouble());
//         }
//       }
//     }
//     _stocksHeldAboveCP.add(_initialBuyQty.toInt());
//     var tempSum2 = _initialBuyQty.toInt() - _defaultBuySellQty;

//     _stocksHeldAboveCP.insert(0, tempSum2);
//     for (var i = 1; i < _noOfStepsAboveInitialPurchasePrice; i++) {
//       tempSum2 -= _defaultBuySellQty;
//       _stocksHeldAboveCP.insert(0, tempSum2);
//     }
//     var tempSum3 = _initialBuyQty.toInt() + _defaultBuySellQty;
//     _stocksHeldBelowCP.add(tempSum3);
//     for (var i = 1; i < _noOfStepsBelowPurchasePrice; i++) {
//       tempSum3 += _defaultBuySellQty;
//       _stocksHeldBelowCP.add(tempSum3);
//     }

//     for (var i = 0; i < _ladderLinesValueAboveCP.length; i++) {
//       _stoocksBoughtSoldQtyAboveCp.add(_defaultBuySellQty.toString());
//     }
//     for (var i = 0; i < _ladderLinesValueBelowCP.length; i++) {
//       _stoocksBoughtSoldQtyBelowCp.add(_defaultBuySellQty.toString());
//     }
//     if (_stocksHeldAboveCP.first < 0) {
//       final tempSb = _stocksHeldAboveCP[1].toString();
//       _stocksHeldAboveCP.replaceRange(0, 1, [0]);
//       _stoocksBoughtSoldQtyAboveCp.replaceRange(0, 1, [tempSb]);
//     } else if ((_stocksHeldAboveCP.first != 0 &&
//         _stocksHeldAboveCP.first <
//             double.parse(_stoocksBoughtSoldQtyAboveCp.first))) {
//       _stocksHeldAboveCP.first = 0;
//       _stoocksBoughtSoldQtyAboveCp.first = _stocksHeldAboveCP[1].toString();
//     }
//     final lastLLV = _ladderLinesValueBelowCP.last;
//     final result = lastLLV - _minimumPrice;
//     final halfStepSize = _stepSize / 2;
//     if (result >= halfStepSize) {
//       final tempLastShbcp = _stocksHeldBelowCP.last;
//       _stocksHeldBelowCP.add(tempLastShbcp + _defaultBuySellQty);
//       _stoocksBoughtSoldQtyBelowCp.add(_defaultBuySellQty.toString());
//       _ladderLinesValueBelowCP.add(_minimumPrice);
//     }
//   }

//   // void calculate([bool updateLadder = false]) {
//   //   final targetPrice =
//   //       double.tryParse(targetPriceEditingController.text) ?? 0.0;
//   //   k = targetPrice / _initialBuyPrice;
//   //   _initialBuyQty = ((widget.allocatedCash / _initialBuyPrice) *
//   //           ((2 * k - 2) / (2 * k - 1)))
//   //       .floor();
//   //   if (!updateLadder) {
//   //     defaultBuySellQty = (_initialBuyQty / 40).floor();
//   //   }

//   //   _noOfStepsAboveInitialPurchasePrice =
//   //       (_initialBuyQty / defaultBuySellQty).floor();
//   //   defaultBuySellQty =
//   //       (_initialBuyQty / _noOfStepsAboveInitialPurchasePrice).floor();
//   //   _stepSize = (targetPrice - _initialBuyPrice) /
//   //       _noOfStepsAboveInitialPurchasePrice;
//   //   _noOfStepsBelowPurchasePrice =
//   //       ((_initialBuyPrice - minimumPrice) / _stepSize).floor();
//   //   _avgPrice = (_initialBuyPrice + minimumPrice) / 2;
//   //   _noOfStocksBoughtAfterFirstPurchase =
//   //       _noOfStepsBelowPurchasePrice * defaultBuySellQty;
//   //   _cashGainAfterInitialPurchase =
//   //       _noOfStocksBoughtAfterFirstPurchase * _avgPrice;
//   //   _initialPurchaseCashGain = _initialBuyPrice * _initialBuyQty;
//   //   _maxPurchaseCashGain =
//   //       _initialPurchaseCashGain + _cashGainAfterInitialPurchase;
//   //   maxPurchaseCashGainEditingContoller.text =
//   //       _maxPurchaseCashGain.toStringAsFixed(2);
//   // }

//   // void adjustQuantity() {
//   //   final adjustInitialBuyQuantity =
//   //       _initialBuyQty * widget.allocatedCash / _maxPurchaseCashGain;
//   //   final adjustBuySellQuantity =
//   //       defaultBuySellQty * widget.allocatedCash / _maxPurchaseCashGain;
//   //   iBQTEditingContoller.text = adjustInitialBuyQuantity.floor().toString();
//   //   _initialBuyQty = adjustInitialBuyQuantity.floor();
//   //   defaultBuySellQty = adjustBuySellQuantity.floor();
//   //   if (defaultBuySellQty < 5) {
//   //     defaultBuySellQty = 5;
//   //   }
//   //   calculate();
//   // }

//   void _updateLadder({bool useDefaultBuySellQty = true}) {
//     _ladderLinesValueAboveCP.clear();
//     _ladderLinesValueBelowCP.clear();
//     _stoocksBoughtSoldQtyAboveCp.clear();
//     _stoocksBoughtSoldQtyBelowCp.clear();
//     _stocksHeldAboveCP.clear();
//     _stocksHeldBelowCP.clear();
//     // compareBothIncreaseDecreaseBuySellQtyStrategy(
//     //     useDefaultBuySellQty: useDefaultBuySellQty);
//     // if (optimizeSTM) {
//     //   optimizeSTM = false;
//     // } else {
//     //   calculate(updateLadder);
//     // }
//     ladderLinesValue();
//     graphicalModeEnable = false;
//     if (_updateSrollToCpCellFunction != null) {
//       _updateSrollToCpCellFunction!();
//       Future.delayed(const Duration(milliseconds: 100))
//           .then((value) => setState(_updateSrollToCpCellFunction!));
//     }
//   }

//   List<LadderListModel> ladderList = [];

//   void deleteLadder() async {
//     try {
//       if (widget.ladStatus == "ACTIVE") {
//         await LadderRestApiService().toggleLadderActivationStatus(
//           ToggleLadderActivationStatusRequest(
//               ladId: widget.ladderId,
//               ladStatus: "INACTIVE",
//               ladReinvestExtraCash: false),
//         );
//       }
//       String? res =
//           await LadderRestApiService().deleteLadder(DeleteLadderRequest(
//         ladId: widget.ladderId,
//       ));
//       Fluttertoast.showToast(msg: res);
//       Navigator.pop(context);
//       widget.updateLadderList!();
//     } on HttpApiException catch (err) {
//       print(err);
//     }
//   }

//   // Future<void> updateLadderRequest() async {
//   //   tradeMainProvider = Provider.of<TradeMainProvider>(context, listen: true);
//   //   try {
//   //     UpdateLadderResponse? res = await LadderRestApiService().updateLadder(
//   //       UpdateLadderRequest(
//   //         ladDefaultBuySellQuantity: defaultBuySellQty,
//   //         ladInitialBuyQuantity: _initialBuyQty,
//   //         initialPurchasePrice: _initialBuyPrice.toStringAsFixed(2),
//   //         ladMinimumPrice: minimumPrice.toStringAsFixed(2),
//   //         ladTargetPrice: targetPriceEditingController.text,
//   //         ladStockName: widget.stockName,
//   //         ladAvailableCash: widget.allocatedCash.toStringAsFixed(2),
//   //         ladMaxPurchaseCashGain: _maxPurchaseCashGain.toStringAsFixed(2),
//   //         ladStocksBoughtAfterInitalPurchase: defaultBuySellQty,
//   //         ladCashNeeded: _cashGainAfterInitialPurchase.toStringAsFixed(2),
//   //         ladCashGainForNewStock:
//   //             _cashGainAfterInitialPurchase.toStringAsFixed(2),
//   //         ladCashGainForAllStock: _maxPurchaseCashGain.toStringAsFixed(2),
//   //         ladStepSize: _stepSize.toStringAsFixed(2),
//   //         ladId: widget.ladderId,
//   //         ladLadderName: widget.ladderName,
//   //         ladStatus: "",
//   //         ladMarketOrder: marketOrder,
//   //       ),
//   //     );

//   //     Navigator.of(context).pop();
//   //     Fluttertoast.showToast(msg: res!.msg!);
//   //     widget.updateLadderList!();
//   //   } on HttpApiException catch (err) {
//   //     print("error in the updateLadder $err");
//   //   }
//   // }

//   Future<void> createLadderRequest() async {
//     try {
//       CreateLadderResponse? res = await LadderRestApiService().createLadder(
//         CreateLadderRequest(
//           ladTickerId: widget.tickerId,
//           ladDefaultBuySellQuantity: widget.setDefaultBuySellQty,
//           ladInitialBuyQuantity: widget.initialBuyQty,
//           ladInitialBuyPrice:
//               double.tryParse(widget.initialPurchasePrice ?? "0.0"),
//           ladMinimumPrice: 0,
//           ladTargetPrice: _targetPrice,
//           ladCashAllocated: (widget.allocatedCash),
//           ladCashNeeded: (widget.cashNeeded ?? 0.0),
//           ladNumOfStepsAbove: widget.numberOfStepsAbove,
//           ladNumOfStepsBelow: widget.numberOfStepsBelow,
//           ladStepSize: widget.stepSize,
//         ),
//       );
//       Navigator.of(context).pop("ladderCreated");

//       Fluttertoast.showToast(msg: res!.message!);
//     } on HttpApiException catch (err) {
//       print("error in the createLadder function $err");
//     }
//   }

//   Widget saveLadderAlertDialog(String msg) {
//     return AlertDialog(
//       backgroundColor: Colors.transparent,
//       content: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.only(
//               top: 20,
//               bottom: 10,
//               left: 20,
//               right: 20,
//             ),
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: Colors.black,
//               borderRadius: BorderRadius.circular(
//                 20,
//               ),
//               border: Border.all(
//                 color: Colors.white,
//               ),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   msg,
//                   style: const TextStyle(
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     TextButton(
//                       onPressed: () async {
//                         Navigator.of(context).pop();
//                         if (!widget.newLadder!) {
//                           // updateLadderRequest();
//                         } else {
//                           createLadderRequest();
//                         }
//                       },
//                       child: const Text(
//                         "Save",
//                         style: TextStyle(
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: const Text(
//                         "Cancel",
//                         style: TextStyle(
//                           color: Colors.red,
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget generatedRowWithTextFeild({
//     required String title,
//     String? hint,
//     double? minVal,
//     double? maxVal,
//     TextEditingController? tEC,
//     void Function(String)? onSubmit,
//     void Function(String)? onChange,
//     bool? readOnly,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 16,
//           ),
//         ),
//         SizedBox(
//           height: 30,
//           width: 80,
//           child: TextFormField(
//             onChanged: onChange,
//             controller: tEC,
//             onFieldSubmitted: onSubmit,
//             style: const TextStyle(
//               color: Colors.white,
//             ),
//             keyboardType: TextInputType.datetime,
//             readOnly: readOnly ?? false,
//             inputFormatters: [
//               FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
//               // NumericalRangeFormatter(max: maxVal, min: minVal),
//             ],
//             decoration: InputDecoration(
//               hintText: hint,
//               errorStyle: const TextStyle(
//                 color: Colors.white,
//               ),
//               enabledBorder: const OutlineInputBorder(
//                 borderSide: BorderSide(
//                   width: 0.7,
//                   color: Colors.white,
//                 ),
//               ),
//               focusedBorder: const OutlineInputBorder(
//                 borderSide: BorderSide(
//                   width: 1,
//                   color: Colors.white,
//                 ),
//               ),
//               hintStyle: const TextStyle(color: Colors.white),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 10,
//                 vertical: 0,
//               ),
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget generatedRowWithTextFeildaAndButton(String title,
//       [String? hint, String? initialValue]) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           title,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 16,
//           ),
//         ),
//         Row(
//           children: [
//             SizedBox(
//               height: 30,
//               width: 80,
//               child: TextFormField(
//                 // onFieldSubmitted: (value) {
//                 //   setState(() {
//                 //     _currentStepSize.currentStepSize = double.parse(value);
//                 //     _isVisible = false;
//                 //   });
//                 //   Future.delayed(const Duration(milliseconds: 300)).then((_) {
//                 //     setState(() {
//                 //       _isVisible = true;
//                 //     });
//                 //   });
//                 // },
//                 style: const TextStyle(
//                   color: Colors.white,
//                 ),
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   hintText: hint,
//                   errorStyle: const TextStyle(
//                     color: Colors.white,
//                   ),
//                   enabledBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       width: 0.7,
//                       color: Colors.white,
//                     ),
//                   ),
//                   focusedBorder: const OutlineInputBorder(
//                     borderSide: BorderSide(
//                       width: 1,
//                       color: Colors.white,
//                     ),
//                   ),
//                   hintStyle: const TextStyle(color: Colors.white),
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 0,
//                   ),
//                   border: InputBorder.none,
//                 ),
//               ),
//             ),
//           ],
//         )
//       ],
//     );
//   }

//   Widget generatedRowWithPlusMinusContainer(String title,
//       [String? hint, String? initialValue]) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Text(
//             title,
//             // textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(3),
//             border: Border.all(color: Colors.white),
//           ),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Container(
//                 constraints: BoxConstraints(maxWidth: 100),
//                 child: TextFormField(
//                   // controller: defaultBuySellQtyController,
//                   keyboardType: TextInputType.number,
//                   textAlign: TextAlign.center,
//                   inputFormatters: [
//                     FilteringTextInputFormatter.digitsOnly,
//                   ],
//                   // onFieldSubmitted: (value) {
//                   //   if (value.isEmpty) {
//                   //     defaultBuySellQty = 1;
//                   //     defaultBuySellQtyController.text = "1";
//                   //   } else if (int.tryParse(value)! > _initialBuyQty) {
//                   //     defaultBuySellQty = _initialBuyQty;
//                   //     defaultBuySellQtyController.text =
//                   //         _initialBuyQty.toString();
//                   //   } else if (int.tryParse(value)! < 1) {
//                   //     defaultBuySellQty = 1;
//                   //     defaultBuySellQtyController.text = "1";
//                   //   } else {
//                   //     defaultBuySellQty = int.parse(value);
//                   //   }
//                   //   defaultBuySellQtyErrorText = null;
//                   //   _updateState();
//                   // },
//                   // onChanged: (value) {
//                   //   if (value.isEmpty) {
//                   //     defaultBuySellQtyErrorText =
//                   //         "* Default Buy/Sell quantity should greater than or equal to 1";
//                   //   } else if (int.tryParse(value)! > _initialBuyQty) {
//                   //     defaultBuySellQtyErrorText =
//                   //         "* Default Buy/Sell quantity can't be greater than Initial buy quantity";
//                   //   } else if (int.tryParse(value)! < 1) {
//                   //     defaultBuySellQtyErrorText =
//                   //         "* Default Buy/Sell quantity should greater than or equal to 1";
//                   //   } else {
//                   //     defaultBuySellQtyErrorText = null;
//                   //     defaultBuySellQty = int.parse(value);
//                   //   }
//                   //   _updateState();
//                   // },
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     fontSize: 16,
//                   ),
//                   decoration: InputDecoration(
//                       contentPadding:
//                           EdgeInsets.symmetric(horizontal: 5, vertical: 5),
//                       focusedBorder: InputBorder.none,
//                       isDense: true),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget noOfTradesProfit(String title, String val) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           title,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 18,
//           ),
//         ),
//         const SizedBox(
//           width: 5,
//         ),
//         Text(
//           val,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Color(0xFF0099CC),
//             fontSize: 18,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget generateRowWithText(
//       [String? title1, String? title2, String? val1, String? val2]) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           flex: 2,
//           child: Text(
//             "$title1/$title2",
//           ),
//         ),
//         Flexible(
//           flex: 1,
//           child: Text(
//             "${amountToInrFormat(context, double.tryParse(val1 ?? "0.0"))}/${amountToInrFormat(context, double.tryParse(val2 ?? "0.0"))}",
//           ),
//         ),
//       ],
//     );
//   }

//   Widget checkBox(bool values, void Function(bool?)? onChanges) {
//     return Align(
//       // alignment: Alignment.topCenter,
//       child: SizedBox(
//         width: 20,
//         height: 20,
//         child: Theme(
//           data: ThemeData(unselectedWidgetColor: Colors.white),
//           child: Checkbox(
//             value: values,
//             onChanged: onChanges,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget updateLadderBtn() {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.all(5),
//         child: OutlinedButton(
//           style: OutlinedButton.styleFrom(
//             padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(5),
//             ),
//             side: const BorderSide(
//               color: Color(0xFF0099CC),
//             ),
//           ),
//           onPressed: () {
//             setState(
//               () {
//                 _updateLadder(useDefaultBuySellQty: true);
//               },
//             );
//           },
//           child: const Text(
//             'Update Ladder',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Color(0xFF0099CC)),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget requestReviewBtn() {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.all(5),
//         child: OutlinedButton(
//           style: OutlinedButton.styleFrom(
//             padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(5),
//             ),
//             side: const BorderSide(
//               color: Color(0xFF0099CC),
//             ),
//           ),
//           onPressed: () {
//             Fluttertoast.showToast(msg: "This feature will unlock soon!");
//           },
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Expanded(
//                 child: const Text(
//                   'Req Review',
//                   style: TextStyle(color: Color(0xFF0099CC)),
//                 ),
//               ),
//               Icon(Icons.lock, color: Color(0xFF0099CC), size: 15),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget saveLadderBtn() {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.all(5),
//         child: ElevatedButton(
//           style: OutlinedButton.styleFrom(
//             padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(5),
//             ),
//             side: const BorderSide(
//               color: Color(0xFF0099CC),
//             ),
//           ),
//           onPressed: () {
//             showDialog(
//               context: context,
//               builder: (context) {
//                 return saveLadderAlertDialog("Save the ladder?");
//               },
//             );
//           },
//           child: const Text(
//             'Save Ladder',
//             textAlign: TextAlign.center,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget deleteLadderBtn() {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 5),
//       child: Row(
//         children: [
//           Expanded(
//             child: ElevatedButton.icon(
//                 onPressed: () {
//                   showDialog(
//                       context: context,
//                       builder: (context) {
//                         return AlertDialog(
//                           backgroundColor: Colors.transparent,
//                           content: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.only(
//                                   top: 20,
//                                   bottom: 10,
//                                   left: 20,
//                                   right: 20,
//                                 ),
//                                 width: double.infinity,
//                                 decoration: BoxDecoration(
//                                   color: Colors.black,
//                                   borderRadius: BorderRadius.circular(
//                                     20,
//                                   ),
//                                   border: Border.all(
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                                 child: Column(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Text(
//                                       "Are you sure you want to delete ladder?",
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       height: 10,
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         TextButton(
//                                           onPressed: () async {
//                                             Navigator.pop(context);
//                                             deleteLadder();
//                                           },
//                                           child: const Text(
//                                             "Delete ladder",
//                                             style: TextStyle(
//                                               color: Colors.red,
//                                             ),
//                                           ),
//                                         ),
//                                         TextButton(
//                                           onPressed: () {
//                                             Navigator.of(context).pop();
//                                           },
//                                           child: const Text(
//                                             "Cancel",
//                                             style: TextStyle(
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       });
//                 },
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                 icon: Icon(Icons.delete),
//                 label: Text("Delete ladder")),
//           )
//         ],
//       ),
//     );
//   }

//   Widget ladderTitleWidget() {
//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: Icon(
//                   Icons.arrow_back,
//                   color: Colors.white,
//                 )),
//             Text(
//               "Simulation / Review Ladder",
//               style: TextStyle(
//                 color: Colors.white,
//               ),
//             ),
//           ],
//         ),
//         stockNameTitle(),
//         stockPriceGraphicalViewToggleBtn(),
//         historicalDataAvailabilityWarning(),
//         SizedBox(height: 10),
//         if (!graphicalModeEnable)
//           rowElements("Stocks\nHeld", "Stocks\nBought/Sold", "Stock\nPrice"),
//       ],
//     );
//   }

//   Widget stockNameTitle() {
//     return Row(
//       children: [
//         SizedBox(width: 20),
//         Text(
//           widget.stockName,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 18,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget stockPriceGraphicalViewToggleBtn() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Flexible(
//           child: Container(
//             alignment: Alignment.centerLeft,
//             margin: EdgeInsets.only(left: 22),
//             height: 40,
//             child: Text(
//               "Price: ${numToComma(double.tryParse(widget.currentStockPrice))}",
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 15,
//               ),
//             ),
//           ),
//         ),
//         _loadingHistoricalData
//             ? SizedBox(
//                 child: CircularProgressIndicator(),
//                 height: 15,
//                 width: 15,
//               )
//             : !_symbolDataAvailable
//                 ? SizedBox(
//                     height: 40,
//                   )
//                 : Container(
//                     margin: EdgeInsets.only(right: 20),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Text(
//                           graphicalModeEnable
//                               ? "Tabular View"
//                               : "Graphical View",
//                           textAlign: TextAlign.end,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w400,
//                             fontSize: 14,
//                           ),
//                         ),
//                         Switch(
//                           inactiveTrackColor: Colors.grey,
//                           inactiveThumbColor: Colors.white,
//                           activeColor: const Color(0xFF0099CC),
//                           materialTapTargetSize:
//                               MaterialTapTargetSize.shrinkWrap,
//                           value: graphicalModeEnable,
//                           onChanged: (value) {
//                             if (_ladderLinesValueAboveCP.isNotEmpty ||
//                                 _ladderLinesValueBelowCP.isNotEmpty) {
//                               setState(() {
//                                 graphicalModeEnable = value;
//                                 Future.delayed(
//                                         const Duration(milliseconds: 100))
//                                     .then((value) => setState(() {}));
//                               });
//                             } else {
//                               Fluttertoast.showToast(
//                                   msg: "Please update ladder!");
//                             }
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//       ],
//     );
//   }

//   Widget graphicalModeBuySellChart() {
//     return Visibility(
//       visible: _isVisible,
//       child: Container(
//         margin: const EdgeInsets.only(right: 13),
//         height: MediaQuery.of(context).size.height * 0.35,
//         child: Theme(
//           data: ThemeData.dark(),
//           child: LineChartSample4(
//             ladderLineValuesAboveCp: _ladderLinesValueAboveCP,
//             ladderLineValuesBelowCp: _ladderLinesValueBelowCP,
//             stockName: widget.stockName,
//             firstPurchasePrice: _initialBuyPrice,
//             currentStockPrice: double.tryParse(widget.currentStockPrice) ?? 0.0,
//             stepSize: _stepSize,
//             defaultBuySellQty: _defaultBuySellQty,
//             initialBuyQty: _initialBuyQty,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget tabularModeLadderChart() {
//     return Visibility(
//       visible: _isVisible,
//       child: StockLadder1(
//         updateScrollToCpCellFunction: updateCpCellSrollFunction,
//         stepSize: _stepSize,
//         currentStockPrice: _initialBuyPrice,
//         targetPrice: _targetPrice,
//         initialBuyQty: _initialBuyQty,
//         firstPurchasePrice: _initialBuyPrice,
//         ladderLinesValueAboveCP: _ladderLinesValueAboveCP,
//         ladderLinesValueBelowCP: _ladderLinesValueBelowCP,
//         noOfStepsAbovePurchasePrice: _noOfStepsAboveInitialPurchasePrice,
//         noOfStepsBelowPurchasePrice: _noOfStepsBelowPurchasePrice,
//         stocksHeldAboveCP: _stocksHeldAboveCP,
//         stocksHeldBelowCP: _stocksHeldBelowCP,
//         stoocksBoughtSoldQtyBelowCp: _stoocksBoughtSoldQtyBelowCp,
//         stoocksBoughtSoldQtyAboveCp: _stoocksBoughtSoldQtyAboveCp,
//         defaultBuySellQty: _defaultBuySellQty,
//       ),
//     );
//   }

//   Widget targetPriceWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text("Target Price"),
//         Text("${amountToInrFormat(context, _targetPrice)}"),
//       ],
//     );
//   }

//   Widget initialPurchasePriceWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "Initial purchase price",
//           textAlign: TextAlign.center,
//         ),
//         Text(
//           "${amountToInrFormat(context, _initialBuyPrice)}",
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//     // return [

//     //   generatedRowWithTextFeild(
//     //       title: "Initial purchase price",
//     //       hint: "0",
//     //       onSubmit: (p0) {
//     //         if (double.parse(p0) > double.parse(widget.currentStockPrice)) {
//     //           initialPurchasePriceController.text = widget.currentStockPrice;
//     //           initPurchPriceErrorText = null;
//     //           _initialBuyPrice = double.tryParse(widget.currentStockPrice)!;
//     //           calculate(true);
//     //         }
//     //         setState(() {});
//     //       },
//     //       tEC: initialPurchasePriceController,
//     //       onChange: (p0) {
//     //         if (p0.isEmpty) {
//     //           initPurchPriceErrorText = "Please enter valid value";
//     //         } else if (double.parse(p0) >
//     //             double.parse(widget.currentStockPrice)) {
//     //           initPurchPriceErrorText =
//     //               "* Initial purchase price should be less than current price.";
//     //         } else {
//     //           initPurchPriceErrorText = null;
//     //           _initialBuyPrice = double.tryParse(p0) ?? _initialBuyPrice;
//     //           calculate(true);
//     //         }
//     //         _updateState();
//     //       },
//     //       maxVal: double.parse(widget.currentStockPrice),
//     //       readOnly: marketOrder),
//     //   if (initPurchPriceErrorText != null)
//     //     Container(
//     //       margin: EdgeInsets.symmetric(horizontal: 10),
//     //       child: Text(
//     //         initPurchPriceErrorText!,
//     //         style: TextStyle(color: Colors.yellow),
//     //       ),
//     //     )
//     // ];
//   }

//   Widget rowElements(String text1, String text2, String text3,
//       {bool currentPriceCell = false, Key? key, bool formatToComma = false}) {
//     return IntrinsicHeight(
//       key: key,
//       child: Row(children: [
//         SizedBox(
//           width: 23,
//         ),
//         Flexible(
//           child: Container(
//             height: double.infinity,
//             width: double.infinity,
//             padding: const EdgeInsets.all(5),
//             decoration: BoxDecoration(
//               color: Colors.transparent,
//               border: Border.all(color: Colors.white, width: 0.5),
//             ),
//             child: Text(
//               text1,
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.greenAccent, fontSize: 15),
//             ),
//           ),
//         ),
//         Flexible(
//           child: Container(
//             height: double.infinity,
//             width: double.infinity,
//             padding: const EdgeInsets.all(5),
//             decoration: BoxDecoration(
//               color: Colors.transparent,
//               border: Border.all(color: Colors.white, width: 0.5),
//             ),
//             child: Text(
//               text2,
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.greenAccent, fontSize: 15),
//             ),
//           ),
//         ),
//         Flexible(
//           child: Container(
//             height: double.infinity,
//             width: double.infinity,
//             padding: const EdgeInsets.all(5),
//             decoration: BoxDecoration(
//               color: Colors.transparent,
//               border: Border.all(color: Colors.white, width: 0.5),
//             ),
//             child: Text(
//               text3,
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.greenAccent, fontSize: 15),
//             ),
//           ),
//         ),
//         SizedBox(
//           width: 33,
//         ),
//       ]),
//     );
//   }

//   Widget marketOrderCheckBox() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           "Market order",
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 16,
//           ),
//         ),
//         // SizedBox(
//         //     height: 30,
//         //     width: 80,
//         //     child: checkBox(marketOrder!, (p0) {
//         //       marketOrder = !marketOrder!;
//         //       _initialBuyPrice =
//         //           double.tryParse(widget.currentStockPrice) ?? 0.0;
//         //       initialPurchasePriceController.text = _initialBuyPrice.toString();
//         //       initPurchPriceErrorText = null;
//         //       _updateState();
//         //     })),
//       ],
//     );
//   }

//   Widget initialBuyQtyWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "Initial Buy Qty",
//           textAlign: TextAlign.center,
//         ),
//         Text(
//           "${intToUnits(_initialBuyQty)}",
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget defaultBuySellQtyWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text("Order Size"),
//         Text(intToUnits(_defaultBuySellQty)),
//       ],
//     );
//     // return [
//     //   Row(
//     //     children: [
//     //       Expanded(
//     //         child: generatedRowWithPlusMinusContainer("Default Buy/Sell Qty"),
//     //       ),
//     //     ],
//     //   ),
//     //   const SizedBox(
//     //     height: 5,
//     //   ),
//     //   if (defaultBuySellQtyErrorText != null)
//     //     Container(
//     //       margin: EdgeInsets.symmetric(horizontal: 10),
//     //       child: Text(
//     //         defaultBuySellQtyErrorText!,
//     //         style: TextStyle(color: Colors.yellow),
//     //       ),
//     //     )
//     // ];
//   }

//   Widget minimumPriceWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text("Minimum Price"),
//         Text(amountToInrFormat(context, _minimumPrice) ?? "0")
//       ],
//     );
//     // return generatedRowWithTextFeild(
//     //     title: "Minimum Price",
//     //     hint: "0",
//     //     onSubmit: (p0) {
//     //       final minPrice =
//     //           double.tryParse(minimumPriceEditingContoller.text) ?? 0.0;
//     //       minimumPrice = minPrice;
//     //       _updateState();
//     //     },
//     //     tEC: minimumPriceEditingContoller,
//     //     onChange: (p0) {
//     //       if (p0.isEmpty) {
//     //         minimumPriceEditingContoller.text = "0";
//     //       } else if (double.tryParse(p0)! > _initialBuyPrice) {
//     //         minimumPriceErrorText =
//     //             "* Minimum price should be less than Initial purchase price";
//     //       } else {
//     //         minimumPriceErrorText = null;
//     //         minimumPrice = double.tryParse(p0) ?? 0.0;
//     //       }
//     //       _updateState();
//     //     },
//     //     maxVal: double.parse(widget.initialPurchasePrice!));
//   }

//   Widget stepSizeWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "Step size",
//           textAlign: TextAlign.center,
//         ),
//         Text(
//           "${amountToInrFormat(context, _stepSize)}",
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget simulationDurationWidget(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Text(
//             "Simulation duration",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "${stateProvider.simulationDuration}",
//               style: const TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget sharesBoughtSoldPerTradeWidget(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Text(
//             "Shares bought/sold per trade",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "${stateProvider.sharesBoughtSoldPerTrade}",
//               style: const TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget tradesBuySellWidget(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Text(
//             "Trades(Buys/Sells)",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "${stateProvider.buyInSimulation} / ${stateProvider.sellInSimulation}",
//               style: const TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget stocksBoughtOrSoldAfterInitialPurchase(BuySellProvider stateProvider) {
//     bool numberOfBuyTradesHigherThanSell =
//         stateProvider.buyInSimulation > stateProvider.sellInSimulation;
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Text(
//             numberOfBuyTradesHigherThanSell ? "Stocks bought" : "Stocks sold",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "${intToUnits(stateProvider.netShareQty)}",
//               style: const TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget tradesCashGainWidget(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Text(
//             "Trades cash gain",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               amountToInrFormat(
//                       context, stateProvider.simulationTradesCashGain) ??
//                   "N/A",
//               style: TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget averagePurchasePriceWidget(BuySellProvider stateProvider) {
//     bool numberOfBuyTradesHigherThanSell =
//         stateProvider.buyInSimulation > stateProvider.sellInSimulation;
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             numberOfBuyTradesHigherThanSell
//                 ? "Average buy price"
//                 : "Average sell price",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               stateProvider.netShareQty != 0
//                   ? amountToInrFormat(
//                           context,
//                           -stateProvider.simulationTradesCashGain /
//                               stateProvider.netShareQty) ??
//                       "N/A"
//                   : "0",
//               style: TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget extraCashWidget(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             "Ext. cash (per tr.)",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             alignment: Alignment.centerRight,
//             child: Text(
//               "${amountToInrFormat(context, stateProvider.extraCashInSimulation)} (${amountToInrFormat(context, ((stateProvider.extraCashInSimulation) / (stateProvider.buyInSimulation + stateProvider.sellInSimulation)))})",
//               style: TextStyle(
//                 color: Color(0xFF0099CC),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget costPerAllStocks(BuySellProvider stateProvider) {
//     return Row(
//       children: [
//         const Expanded(
//           child: Text(
//             "Cost/Stock for all stock",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               fontSize: 16,
//             ),
//           ),
//         ),
//         Text(
//           amountToInrFormat(
//                   context,
//                   ((_initialBuyQty * stateProvider.firstBuyingTrade) +
//                           stateProvider.simulationTradesCashGain) /
//                       (_initialBuyQty + _defaultBuySellQty)) ??
//               "N/A",
//           style: TextStyle(
//             color: (((_initialBuyQty * stateProvider.firstBuyingTrade) +
//                                 stateProvider.simulationTradesCashGain) /
//                             _initialBuyQty +
//                         _defaultBuySellQty) <
//                     0
//                 ? Colors.redAccent
//                 : Color(0xFF0099CC),
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget initPurrCostCashForLadder() {
//     return generateRowWithText("Init. Purr. Cash Gain", "Cash For Ladder",
//         widget.actualInitialBuyCash.toString(), widget.cashNeeded.toString());
//   }

//   Widget allocatedCashWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "Alloc. Cash",
//           textAlign: TextAlign.center,
//         ),
//         Text(
//           "${amountToInrFormat(context, widget.allocatedCash)}",
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget maxPurchaseCost() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "Alloc. Cash",
//           textAlign: TextAlign.center,
//         ),
//         Text(
//           "${amountToInrFormat(context, widget.actualCashAllocated)}",
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   List<Widget> ladderTabularView() {
//     return [
//       targetPriceWidget(),
//       const SizedBox(
//         height: 5,
//       ),
//       initialPurchasePriceWidget(),
//       // ...initialPurchasePriceWidget(),
//       // marketOrderCheckBox(),
//       const SizedBox(
//         height: 10,
//       ),
//       initialBuyQtyWidget(),
//       const SizedBox(
//         height: 10,
//       ),
//       defaultBuySellQtyWidget(),
//       const SizedBox(
//         height: 5,
//       ),
//       minimumPriceWidget(),
//       const SizedBox(
//         height: 10,
//       ),
//       stepSizeWidget(),
//       const SizedBox(
//         height: 15,
//       ),
//       initPurrCostCashForLadder(),
//       const SizedBox(
//         height: 15,
//       ),
//       maxPurchaseCost(),
//       const SizedBox(
//         height: 10,
//       ),
//       // allocatedCashWidget(),
//       // const SizedBox(
//       //   height: 10,
//       // ),
//     ];
//   }

//   List<Widget> ladderBackTestTabularView(BuySellProvider stateProvider) {
//     return [
//       simulationDurationWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       sharesBoughtSoldPerTradeWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       tradesBuySellWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       stocksBoughtOrSoldAfterInitialPurchase(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       tradesCashGainWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       averagePurchasePriceWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//       extraCashWidget(stateProvider),
//       const SizedBox(
//         height: 10,
//       ),
//     ];
//   }

//   Widget historicalDataAvailabilityWarning() {
//     return _loadingHistoricalData
//         ? SizedBox()
//         : !_symbolDataAvailable
//             ? Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 15),
//                 child: Text(
//                   "Historical data not available for simulation",
//                   style: TextStyle(color: Colors.yellow, fontSize: 12),
//                   textAlign: TextAlign.center,
//                 ),
//               )
//             : SizedBox();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async => false,
//       child: AlertDialog(
//         titlePadding: EdgeInsets.only(top: 7, left: 7, right: 7),
//         contentPadding: EdgeInsets.symmetric(
//           horizontal: 20,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(7),
//           side: const BorderSide(
//             color: Colors.white,
//             width: 1,
//           ),
//         ),
//         actionsAlignment: MainAxisAlignment.center,
//         backgroundColor: const Color(0xFF15181F),
//         title: ladderTitleWidget(),
//         content: StatefulBuilder(
//           builder: (BuildContext context,
//               void Function(void Function()) localsetState) {
//             return Scrollbar(
//               controller: _dialogBoxScrollController,
//               child: SingleChildScrollView(
//                 controller: _dialogBoxScrollController,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       if (graphicalModeEnable) const SizedBox(height: 20),
//                       if (graphicalModeEnable)
//                         graphicalModeBuySellChart()
//                       else
//                         tabularModeLadderChart(),
//                       if (!graphicalModeEnable)
//                         const SizedBox(
//                           height: 18,
//                         ),
//                       Consumer<BuySellProvider>(
//                         builder: (_, stateProvider, __) {
//                           return SizedBox(
//                             width: double.infinity,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const SizedBox(
//                                   height: 10,
//                                 ),
//                                 if (!graphicalModeEnable)
//                                   ...ladderTabularView(),
//                                 if (graphicalModeEnable)
//                                   ...ladderBackTestTabularView(stateProvider),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//         actions: [
//           Column(
//             children: [
//               Row(
//                 children: [
//                   updateLadderBtn(),
//                   requestReviewBtn(),
//                   saveLadderBtn(),
//                 ],
//               ),
//               if (!widget.newLadder!) deleteLadderBtn()
//             ],
//           )
//         ],
//       ),
//     );
//   }
// }

// class NumericalRangeFormatter extends TextInputFormatter {
//   final double? min;
//   final double? max;

//   NumericalRangeFormatter({required this.min, required this.max});

//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     if (newValue.text == '') {
//       if (min != null) {
//         return TextEditingValue().copyWith(
//           text: min!.toStringAsFixed(2),
//           selection:
//               TextSelection.collapsed(offset: min!.toStringAsFixed(0).length),
//         );
//       } else {
//         return TextEditingValue().copyWith(
//             text: "0.00", selection: TextSelection.collapsed(offset: 0));
//       }
//     }
//     if (min != null && double.parse(newValue.text) < min!) {
//       return TextEditingValue().copyWith(
//         text: min!.toStringAsFixed(2),
//         selection:
//             TextSelection.collapsed(offset: min!.toStringAsFixed(0).length),
//       );
//     } else if (max != null && double.parse(newValue.text) > max!) {
//       return TextEditingValue().copyWith(
//         text: max!.toStringAsFixed(2),
//         selection:
//             TextSelection.collapsed(offset: max!.toStringAsFixed(0).length),
//       );
//     } else {
//       return newValue;
//     }
//   }
// }
