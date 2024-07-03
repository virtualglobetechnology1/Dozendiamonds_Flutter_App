import 'dart:convert';

import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../global/services/num_formatting.dart';
import '../models/ladder_model.dart';
import '../models/stock_ladder_name_model.dart';

import '../models/ladder_creation_stock_list_with_parameters.dart';

enum StockValueType {
  targetPrice,
  minimumPrice,
  initialBuyQty,
  cashAllocatedToStock,
  stepSize,
  buySellQty,
  targetPriceMultiplier
}

class CreateLadderProvider extends ChangeNotifier {
  int? _stockSubscribedId;
  String? _subscribedStockPrice;
  List<StockLadderNameModel> _stockAndLadderList = [];
  dynamic Function(dynamic)? tickListener;
  int _index = 0;
  double allocatedCashByIncreasingBuySellQty = 0.0;
  double allocatedCashByDecreasingBuySellQty = 0.0;
  late IO.Socket socket;
  int _finalDefaultBuySellQty = 0;
  double _finalStepSize = 0.0;
  double _finalCashAllocated = 0.0;
  // IO.Socket socketNullSafety = IO.Socket(, , );

  List<StockLadderNameModel> get stockAndLadderList => _stockAndLadderList;

  int? get stockSubscribedId => _stockSubscribedId;
  String? get subscribedStockPrice => _subscribedStockPrice;

  // Setting the index
  int get index => _index;
  // Parameters to be passed while creating ladder
  double get finalStepSize => _finalStepSize;
  double get finalAllocatedCash => _finalCashAllocated;
  int get finalDefaultBuySellQty => _finalDefaultBuySellQty;

  set updateStockSubscribedId(int? stockId) {
    _stockSubscribedId = stockId;
  }

  set updateSubscribedStockPrice(String? newStockPrice) {
    _subscribedStockPrice = newStockPrice;
  }

  set index(int indexBunch) {
    _index = indexBunch;
  }

  StockLadderNameModel get currentStockParameters => _stockAndLadderList[index];

  double get targetPrice =>
      double.tryParse(
          currentStockParameters.clpTargetPrice!.text.replaceAll(',', '')) ??
      0.0;

  double get initialBuyPrice =>
      double.tryParse(currentStockParameters.clpInitialPurchasePrice!.text
          .replaceAll(',', '')) ??
      0.0;

  double get minimumPrice =>
      double.tryParse(
          currentStockParameters.clpMinimumPrice!.text.replaceAll(',', '')) ??
      0.0;
  double get stepSize =>
      double.tryParse(
          currentStockParameters.clpStepSize!.text.replaceAll(',', '')) ??
      0.0;

  String get stockSymSecurityId => currentStockParameters.clpStockName ?? "N/A";

  double get cashAllocated =>
      double.tryParse(
          currentStockParameters.clpCashAllocated!.text.replaceAll(',', '')) ??
      0.0;

  int get initialBuyQty =>
      int.tryParse(currentStockParameters.clpInitialBuyQuantity!.text
          .replaceAll(',', '')) ??
      0;
  int get buySellQty =>
      int.tryParse(currentStockParameters.clpDefaultBuySellQuantity!.text
          .replaceAll(',', '')) ??
      0;
  double get targetPriceMultiplier =>
      double.tryParse(currentStockParameters.targetPriceMultiplier!.text) ??
      0.0;

  TextEditingController get initialBuyPriceController =>
      currentStockParameters.clpInitialPurchasePrice!;

  TextEditingController get targetPriceMultiplierController =>
      currentStockParameters.targetPriceMultiplier!;

  TextEditingController get minimumPriceController =>
      currentStockParameters.clpMinimumPrice!;

  TextEditingController get targetPriceController =>
      currentStockParameters.clpTargetPrice!;

  TextEditingController get stepSizeController =>
      currentStockParameters.clpStepSize!;

  TextEditingController get initialBuyQtyController =>
      currentStockParameters.clpInitialBuyQuantity!;

  TextEditingController get buySellQtyController =>
      currentStockParameters.clpDefaultBuySellQuantity!;

  TextEditingController get cashAllocatedController =>
      currentStockParameters.clpCashAllocated!;

  void calculateAllocatedCashByDecreasingBuySellQty(
      {bool updateOriginalValues = false}) {
    int initialBuyQty = ((cashAllocated * (2 / 3)) / initialBuyPrice).floor();
    int buySellQty = (initialBuyQty / 40).floor();
    double stepSize = (targetPrice - initialBuyPrice) / 40;
    int numberOfStepsAboveInitialBuyPrice = initialBuyQty ~/ 40;
    double averagePurchasePrice = (initialBuyPrice + minimumPrice) / 2;
    int numberOfStepsBelowInitialBuyPrice = initialBuyPrice ~/ stepSize;
    int stocksToBePurchasedInFuture =
        numberOfStepsBelowInitialBuyPrice * buySellQty;
    double cashNeeded = stocksToBePurchasedInFuture * averagePurchasePrice;
    double adjustedCashAllocated =
        cashNeeded + (initialBuyPrice * initialBuyQty);
    print(
        "Cash allocated By Decreasing Buy Sell Qty: $adjustedCashAllocated, $numberOfStepsAboveInitialBuyPrice");
    allocatedCashByDecreasingBuySellQty = adjustedCashAllocated;
    if (updateOriginalValues) {
      // print(
      //     "Cash allocated By Decreasing Buy Sell Qty: $adjustedCashAllocated, $initialBuyQty, $buySellQty, $stepSize, $cashNeeded");
      _stockAndLadderList[index].clpCashAllocated!.text =
          adjustedCashAllocated.toString();
      _stockAndLadderList[index].clpInitialBuyQuantity!.text =
          initialBuyQty.toString();
      _stockAndLadderList[index].clpDefaultBuySellQuantity!.text =
          buySellQty.toString();
      _stockAndLadderList[index].clpStepSize!.text = stepSize.toString();
    }
  }

  void calculateAllocatedCashByIncreasingBuySellQty(
      {bool updateOriginalValues = false}) {
    int tempInitialBuyQty =
        ((cashAllocated * (2 / 3)) / initialBuyPrice).floor();
    int buySellQty = (tempInitialBuyQty / 40).ceil();
    int tempNumberOfStepsAboveInitialBuyPrice =
        (tempInitialBuyQty / buySellQty).floor();

    int initialBuyQty = tempNumberOfStepsAboveInitialBuyPrice * buySellQty;
    // print(
    //     "Cash allocated By Increasing Buy Sell Qty: $tempInitialBuyQty $initialBuyQty");
    double stepSize = ((targetPrice - initialBuyPrice) / 40);
    double averagePurchasePrice = initialBuyPrice / 2;
    int numberOfStepsBelowInitialBuyPrice =
        (initialBuyPrice / stepSize).floor();
    int stocksToBePurchasedInFuture =
        numberOfStepsBelowInitialBuyPrice * buySellQty;
    double cashNeeded = stocksToBePurchasedInFuture * averagePurchasePrice;
    double adjustedCashAllocated =
        cashNeeded + (initialBuyPrice * initialBuyQty);
    print(
        "Cash allocated By Increasing Buy Sell Qty: $adjustedCashAllocated, $tempNumberOfStepsAboveInitialBuyPrice, $stepSize");
    allocatedCashByIncreasingBuySellQty = adjustedCashAllocated;
    if (updateOriginalValues) {
      // print(
      //     "Cash allocated By Increasing Buy Sell Qty: $adjustedCashAllocated, $initialBuyQty, $buySellQty, $stepSize, $cashNeeded");
      _finalCashAllocated = adjustedCashAllocated;
      _finalDefaultBuySellQty = buySellQty;
      _finalStepSize = stepSize;
    }
  }

  void compareBothIncreaseDecreaseBuySellQtyStrategy() {
    calculateAllocatedCashByDecreasingBuySellQty();
    calculateAllocatedCashByIncreasingBuySellQty();
    if (allocatedCashByDecreasingBuySellQty >
        allocatedCashByIncreasingBuySellQty) {
      calculateAllocatedCashByDecreasingBuySellQty(updateOriginalValues: true);
    } else {
      calculateAllocatedCashByIncreasingBuySellQty(updateOriginalValues: true);
    }
  }

  void updateTargetPrice(
      String stringTargetPrice, String stringAfterDecimal, int cursorOffset) {
    double? parsedTargetPrice = double.tryParse(stringTargetPrice);
    if (parsedTargetPrice != null &&
        parsedTargetPrice < initialBuyPrice * 1.2) {
      updateTargetPriceWarning =
          "*Target price can't be smaller than 1.2 times initial buy Price";
    } else if (parsedTargetPrice != null &&
        parsedTargetPrice > initialBuyPrice * 50) {
      updateTargetPriceWarning =
          "*Target price can't be greater than 50 times the initial buy price";
    } else {
      updateTargetPriceWarning = "";
    }
    updateCurrentStockValues(
      valueType: StockValueType.targetPrice,
      value: stringTargetPrice,
      valueAfterDecimal: stringAfterDecimal,
      cursorOffset: cursorOffset,
    );
    _calculateTargetPriceMultiplier();
    _calculateInitialBuyQty();
    _calculateBuySellQty(defaultValCalculations: true);
    _calculateStepSize();
    notifyListeners();
  }

  void updateMinimumPrice(
      String stringMinimumPrice, String stringAfterDecimal, int cursorOffset) {
    double? parsedMinimumPrice = double.tryParse(stringMinimumPrice);

    if (parsedMinimumPrice != null && parsedMinimumPrice > initialBuyPrice) {
      updateMinimumPriceWarning =
          "*Minimum price can't be greater than initial buy price";
    } else if (parsedMinimumPrice != null && parsedMinimumPrice < 0) {
      updateMinimumPriceWarning = "*Minimum price can't be less than zero";
    } else {
      updateMinimumPriceWarning = "";
    }
    updateCurrentStockValues(
        valueType: StockValueType.minimumPrice,
        valueAfterDecimal: stringAfterDecimal,
        value: stringMinimumPrice,
        cursorOffset: cursorOffset);

    notifyListeners();
  }

  void reorderStocksInList(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      --newIndex;
    }
    StockLadderNameModel item = _stockAndLadderList.removeAt(oldIndex);
    _stockAndLadderList.insert(newIndex, item);
    notifyListeners();
  }

  void updateInitialBuyQuantity(String? stringInitialBuyQty, int cursorOffset) {
    String? processedInitialBuyQty = stringInitialBuyQty;
    int parsedInitialBuyQty = int.tryParse(stringInitialBuyQty ?? "0") ?? 0;

    if (parsedInitialBuyQty <= 0) {
      processedInitialBuyQty = "1";
    } else {}
    updateCurrentStockValues(
      valueType: StockValueType.initialBuyQty,
      value: processedInitialBuyQty,
      cursorOffset: cursorOffset,
    );
    _calculateCashAllocated();
    _calculateBuySellQty(defaultValCalculations: true);
    _calculateStepSize();
    notifyListeners();
  }

  void updateTargetPriceMultiplier(
      String? stringTargetPriceMultiplier, int cursorOffset) {
    String? processedTargetPriceMultiplier = stringTargetPriceMultiplier;
    double parsedTargetPriceMultiplier =
        double.tryParse(stringTargetPriceMultiplier ?? "0") ?? 0;
    if (parsedTargetPriceMultiplier <= 1.1) {
    } else {}
    updateCurrentStockValues(
      valueType: StockValueType.targetPriceMultiplier,
      value: processedTargetPriceMultiplier,
      cursorOffset: cursorOffset,
    );
    _calculateTargetPrice();
    notifyListeners();
  }

  void updateCashAllocated(String? stringCashAllocated,
      String? stringAfterDecimal, int cursorOffset) {
    double parsedCashAllocated =
        double.tryParse(stringCashAllocated ?? "0.0") ?? 0.0;
    if (parsedCashAllocated != 0.0) {
      updateCurrentStockValues(
        valueType: StockValueType.cashAllocatedToStock,
        value: stringCashAllocated!,
        valueAfterDecimal: stringAfterDecimal!,
        cursorOffset: cursorOffset,
      );
      _calculateInitialBuyQty();
      _calculateBuySellQty(defaultValCalculations: true);
      _calculateStepSize();
      if (cashAllocated >= initialBuyPrice && initialBuyQty >= 1) {
        updateCashAllocatedWarning = "";
      } else {
        updateCashAllocatedWarning =
            "Please enter valid cash amount for ladder creation";
      }
    } else {
      updateCashAllocatedWarning =
          "Please enter valid cash amount for ladder creation";
    }

    notifyListeners();
  }

  void updateStepSize(
      String? stringStepsize, String stringAfterDecimal, int cursorOffset) {
    double parsedStepSize = double.tryParse(stringStepsize ?? "0.0") ?? 0.0;
    if (parsedStepSize != 0.0) {
      updateCurrentStockValues(
          valueType: StockValueType.stepSize,
          value: stringStepsize!,
          valueAfterDecimal: stringAfterDecimal,
          cursorOffset: cursorOffset);
      _calculateBuySellQty();
      if (buySellQty > initialBuyQty) {
        updateBuySellQtyWarning =
            "Buy/Sell quantity exceeding Initial buy quantity";
      } else {
        updateBuySellQtyWarning = "";
      }
      if ((targetPrice - initialBuyPrice) < stepSize) {
        updateStepsizeWarning =
            "Step size is exceeding difference between target price and intial buy price";
      } else {
        updateStepsizeWarning = "";
      }
    } else {
      updateStepsizeWarning = "Please enter valid step size";
    }
    notifyListeners();
  }

  void updateBuySellQty(String? stringBuySellQty, int cursorOffset) {
    int parsedBuySellQty = int.tryParse(stringBuySellQty ?? "0") ?? 0;
    String? processedBuySellQty = stringBuySellQty;
    if (parsedBuySellQty > initialBuyQty) {
      updateBuySellQtyWarning =
          "Buy/Sell quantity exceeding Initial buy quantity";
    } else {
      updateBuySellQtyWarning = "";
    }
    if (parsedBuySellQty <= 0) {
      processedBuySellQty = "1";
    }
    updateCurrentStockValues(
      valueType: StockValueType.buySellQty,
      value: processedBuySellQty!,
      cursorOffset: cursorOffset,
    );
    _calculateStepSize();
    if ((targetPrice - initialBuyPrice) < stepSize) {
      updateStepsizeWarning =
          "Step size is exceeding difference between target price and intial buy price";
    } else {
      updateStepsizeWarning = "";
    }
    notifyListeners();
  }

  void _calculateInitialBuyQty() {
    if (targetPrice > 0 && targetPrice > initialBuyPrice) {
      updateCurrentStockValues(
        valueType: StockValueType.initialBuyQty,
        value:
            ((cashAllocated / initialBuyPrice) * (k1 / k2)).floor().toString(),
      );
    } else {}
  }

  void _calculateTargetPrice() {
    if (targetPriceMultiplier < 1.2) {
      updateTargetPriceWarning =
          "*Target price can't be smaller than 1.2 times initial buy Price";
    } else if (targetPriceMultiplier > 50) {
      updateTargetPriceWarning =
          "*Target price can't be greater than 50 times the initial buy price";
    } else {
      updateTargetPriceWarning = "";
    }
    updateCurrentStockValues(
      valueType: StockValueType.targetPrice,
      value: (targetPriceMultiplier * initialBuyPrice).toString(),
      decimalDigits: 2,
    );
  }

  void _calculateTargetPriceMultiplier() {
    updateCurrentStockValues(
      valueType: StockValueType.targetPriceMultiplier,
      value: (targetPrice / initialBuyPrice).toStringAsFixed(2),
    );
  }

  void _calculateBuySellQty({bool defaultValCalculations = false}) {
    int _calculatedBuySellQty = defaultValCalculations
        ? (initialBuyQty / 40).floor()
        : ((stepSize * initialBuyQty) / (targetPrice - initialBuyPrice))
            .floor();
    if (_calculatedBuySellQty <= 0) {
      _calculatedBuySellQty = 1;
    }
    updateCurrentStockValues(
        valueType: StockValueType.buySellQty,
        value: _calculatedBuySellQty.toString());
  }

  void _calculateCashAllocated() {
    updateCurrentStockValues(
        valueType: StockValueType.cashAllocatedToStock,
        value: ((initialBuyQty * initialBuyPrice * k2) / k1).toString(),
        decimalDigits: 2);
  }

  void _calculateStepSize() {
    updateCurrentStockValues(
        valueType: StockValueType.stepSize,
        value: ((targetPrice - initialBuyPrice) /
                (initialBuyQty / buySellQty).floor())
            .toString(),
        decimalDigits: 2);
  }

  void updateCurrentStockValues(
      {required StockValueType valueType,
      required String? value,
      String valueAfterDecimal = "",
      int cursorOffset = 1,
      int decimalDigits = 0}) {
    switch (valueType) {
      case StockValueType.initialBuyQty:
        String unitsFormattedInitialBuyQty =
            intToUnits(int.tryParse(value ?? "0") ?? 0);
        _stockAndLadderList[index].clpInitialBuyQuantity!.value =
            TextEditingValue(
          text: unitsFormattedInitialBuyQty,
          selection: TextSelection.fromPosition(
            TextPosition(
                offset: cursorOffset -
                    (_stockAndLadderList[_index]
                            .clpInitialBuyQuantity!
                            .text
                            .length -
                        unitsFormattedInitialBuyQty.length)),
          ),
        );
        break;
      case StockValueType.cashAllocatedToStock:
        String inrFormattedCashAllocated = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].clpCashAllocated!.value = TextEditingValue(
          text: inrFormattedCashAllocated,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedCashAllocated.length),
          ),
        );
        break;
      case StockValueType.minimumPrice:
        String inrFormattedMinimumPrice = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].clpMinimumPrice!.value = TextEditingValue(
          text: inrFormattedMinimumPrice,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedMinimumPrice.length),
          ),
        );
        break;
      case StockValueType.targetPrice:
        String inrFormattedTargetPrice = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].clpTargetPrice!.value = TextEditingValue(
          text: inrFormattedTargetPrice,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedTargetPrice.length),
          ),
        );
        break;
      case StockValueType.stepSize:
        String inrFormattedStepSize = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].clpStepSize!.value = TextEditingValue(
          text: inrFormattedStepSize,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedStepSize.length),
          ),
        );
        break;
      case StockValueType.buySellQty:
        String unitsFormattedBuySellQty =
            intToUnits(int.tryParse(value ?? "1") ?? 1);
        _stockAndLadderList[index].clpDefaultBuySellQuantity!.value =
            TextEditingValue(
          text: unitsFormattedBuySellQty,
          selection: TextSelection.fromPosition(
            TextPosition(
                offset: cursorOffset -
                    (_stockAndLadderList[_index]
                            .clpDefaultBuySellQuantity!
                            .text
                            .length -
                        unitsFormattedBuySellQty.length)),
          ),
        );
        break;
      case StockValueType.targetPriceMultiplier:
        _stockAndLadderList[index].targetPriceMultiplier!.value =
            TextEditingValue(
          text: value ?? "1.1",
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
    }
  }

  double get k {
    if (_index >= 0 &&
        _stockAndLadderList.isNotEmpty &&
        targetPrice > 0 &&
        initialBuyPrice > 0) {
      return targetPrice / initialBuyPrice;
    }
    return 0;
  }

  double get k1 {
    if (k > 0 && _stockAndLadderList.isNotEmpty) {
      return (2 * k - 2);
    }
    return 0;
  }

  double get k2 {
    if (k > 0 && _stockAndLadderList.isNotEmpty) {
      return (2 * k - 1);
    }
    return 0;
  }

  String _targetPriceWarning = "";
  String _minimumPriceWarning = "";
  String _stepSizeWarning = "";
  String _cashAllocatedWarning = "";
  String _initialBuyQtyWarning = "";
  String _buySellQtyWarning = "";

  String get targetPriceWarning => _targetPriceWarning;
  String get minimumPriceWarning => _minimumPriceWarning;
  String get stepSizeWarning => _stepSizeWarning;
  String get cashAllocatedWarning => _cashAllocatedWarning;
  String get initialBuyQtyWarning => _initialBuyQtyWarning;
  String get buySellQtyWarning => _buySellQtyWarning;

  set updateTargetPriceWarning(String warningMessage) {
    _targetPriceWarning = warningMessage;
    notifyListeners();
  }

  set updateStepsizeWarning(String warningMessage) {
    _stepSizeWarning = warningMessage;
    notifyListeners();
  }

  set updateCashAllocatedWarning(String warningMessage) {
    _cashAllocatedWarning = warningMessage;
    notifyListeners();
  }

  set updateInitialBuyQtyWarning(String warningMessage) {
    _initialBuyQtyWarning = warningMessage;
    notifyListeners();
  }

  set updateBuySellQtyWarning(String warningMessage) {
    _buySellQtyWarning = warningMessage;
    notifyListeners();
  }

  set updateMinimumPriceWarning(String warningMessage) {
    _minimumPriceWarning = warningMessage;
    notifyListeners();
  }

  void addListOfStocksAndLadders(
      List<StockLadderNameModel> stockAndLaddersBunch) {
    _stockAndLadderList = stockAndLaddersBunch;
    notifyListeners();
  }

  void removeSingleStockAndLadders(int index) {
    if (_index >= 0) {
      _index = -1;
    }
    _stockAndLadderList.removeAt(index);
    notifyListeners();
  }

  void clearAllStockAndLadders() {
    _stockAndLadderList.clear();
    notifyListeners();
  }

  void listenLtpOfStock(BuildContext context) {
    socket = Provider.of<StockPriceListener>(context, listen: false).socket!;
    tickListener = (socketData) {
      int parsedId = int.parse(jsonDecode(socketData['sym_security_code']));
      if (parsedId == stockSubscribedId) {
        updateSubscribedStockPrice = amountToInrFormatCLP(
            int.parse(socketData['stock_current_price']) / 100,
            decimalDigit: 2);
      }
      for (int i = 0; i < _stockAndLadderList.length; i++) {
        if (_stockAndLadderList[i].symSecurityCode == parsedId) {
          _stockAndLadderList[i].clpInitialPurchasePrice!.text =
              amountToInrFormatCLP(
                  int.parse(socketData['stock_current_price']) / 100,
                  decimalDigit: 2);
          break;
        }
      }
      notifyListeners();
    };

    socket.on('tick', tickListener!);
  }

  void stopListenLtpOfStocks() {
    socket.off('tick', tickListener!);
  }

  Future<bool> getUserStockAndLadder() async {
    try {
      List<Data>? stockNameAndLadder;
      LadderCreationStockListWithParameters? value =
          await RestApiService().getUserStockAndLadderWithParameters();

      stockNameAndLadder = value!.data;
      List<StockLadderNameModel> stocksLaddersList = [];
      if (value.data != null && value.data!.isNotEmpty) {
        stocksLaddersList = value.data!.map((stockAndLadderData) {
          List<LadderModel> ladders = [];
          if (stockAndLadderData.ladderName != null &&
              stockAndLadderData.ladderName!.isNotEmpty) {
            ladders = stockAndLadderData.ladderName!.map((ladderData) {
              return LadderModel(
                  ladId: ladderData.ladId,
                  ladderName: ladderData.ladLadderName,
                  ladderStatus: ladderData.ladStatus);
            }).toList();
          }

          return StockLadderNameModel(
              clpStockName: stockAndLadderData.clpStockName,
              stockLadders: ladders,
              ladId: stockAndLadderData.ladId,
              clpId: stockAndLadderData.clpId,
              clpStockId: stockAndLadderData.clpStockId,
              isLadderCreated: stockAndLadderData.isLadderCreated,
              clpTargetPrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpTargetPrice)),
              clpMinimumPrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpMinimumPrice)),
              clpInitialPurchasePrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpInitialPurchasePrice)),
              clpDefaultBuySellQuantity: TextEditingController(
                  text: intToUnits(
                      stockAndLadderData.clpDefaultBuySellQuantity!)),
              clpInitialBuyQuantity: TextEditingController(
                  text: intToUnits(
                      stockAndLadderData.clpInitialBuyQuantity ?? 0)),
              clpCashAllocated: TextEditingController(
                text: amountStringSplittedFormatted(
                    stockAndLadderData.clpCashAllocated),
              ),
              clpStepSize: TextEditingController(
                text: amountStringSplittedFormatted(
                    stockAndLadderData.clpStepSize),
              ),
              targetPriceMultiplier: TextEditingController(
                text: "2.00",
              ),
              symSecurityCode: stockAndLadderData.symSecurityCode);
        }).toList();
        addListOfStocksAndLadders(stocksLaddersList);
        // stateProvider!.listenLtpOfStock(context);
        return false;
      } else {
        return true;
      }
    } catch (e) {
      throw e;
    }
  }
}
