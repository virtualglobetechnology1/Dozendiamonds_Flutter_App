import 'dart:convert';

import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../global/services/num_formatting.dart';
import '../models/ladder_model.dart';
import '../models/stock_ladder_name_model.dart';

import '../models/ladder_creation_stock_list_with_parameters.dart';

import '../models/ladder_creation_screen1.dart';
import '../models/ladder_creation_screen2.dart';
import '../models/ladder_creation_screen3.dart';

enum StockValueType {
  targetPrice,
  minimumPrice,
  initialBuyQty,
  cashAllocatedToStock,
  stepSize,
  buySellQty,
  targetPriceMultiplier,
  initialBuyCash,
  actualInitialBuyCash
}

class CreateLadderProvider extends ChangeNotifier {
  int? _stockSubscribedId;
  String? _subscribedStockPrice;
  List<StockLadderNameModel> _stockAndLadderList = [];

  List<LadderCreationScreen1> _ladderCreationScreen1 = [];
  List<LadderCreationScreen2> _ladderCreationScreen2 = [];
  List<LadderCreationScreen3> _ladderCreationScreen3 = [];

  dynamic Function(dynamic)? tickListener;
  int _index = 0;
  double allocatedCashByIncreasingBuySellQty = 0.0;
  double allocatedCashByDecreasingBuySellQty = 0.0;
  late IO.Socket socket;
  int _finalDefaultBuySellQty = 0;
  double _finalStepSize = 0.0;
  double _finalCashAllocated = 0.0;
  bool _ceilBuySellQty = true;
  bool _limitCashNeeded = false;

  List<LadderCreationScreen1> get ladderCreationScreen1 =>
      _ladderCreationScreen1;
  List<LadderCreationScreen2> get ladderCreationScreen2 =>
      _ladderCreationScreen2;
  List<LadderCreationScreen3> get ladderCreationScreen3 =>
      _ladderCreationScreen3;

  List<StockLadderNameModel> get stockAndLadderList => _stockAndLadderList;

  int? get stockSubscribedId => _stockSubscribedId;
  String? get subscribedStockPrice => _subscribedStockPrice;

  // Setting the index
  int get index => _index;
  // Parameters to be passed while creating ladder
  double get finalStepSize => _finalStepSize;
  double get finalAllocatedCash => _finalCashAllocated;
  int get finalDefaultBuySellQty => _finalDefaultBuySellQty;
  bool get ceilBuySellQty => _ceilBuySellQty;
  bool get limitCashNeeded => _limitCashNeeded;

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

  LadderCreationScreen1 get ladderCreationParametersScreen1 =>
      _ladderCreationScreen1[index];

  double get initialBuyPrice =>
      double.tryParse(ladderCreationParametersScreen1
          .clpInitialPurchasePrice!.text
          .replaceAll(',', '')) ??
      0.0;

  double get targetPrice =>
      double.tryParse(ladderCreationParametersScreen1.clpTargetPrice!.text
          .replaceAll(',', '')) ??
      0.0;

  double get minimumPrice =>
      double.tryParse(ladderCreationParametersScreen1.clpMinimumPrice!.text
          .replaceAll(',', '')) ??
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
  int get numberOfStepsAbove =>
      int.tryParse(currentStockParameters.numberOfStepsAbove!.text
          .replaceAll(',', '')) ??
      0;
  int get numberOfStepsBelow => currentStockParameters.numberOfStepsBelow ?? 0;
  double get targetPriceMultiplier =>
      double.tryParse(currentStockParameters.targetPriceMultiplier!.text) ??
      0.0;
  double get estInitialBuyCash =>
      double.tryParse(
          currentStockParameters.initialBuyCash!.text.replaceAll(',', '')) ??
      0.0;
  double get actualInitialBuyCash =>
      double.tryParse(currentStockParameters.actualInitialBuyCash!.text
          .replaceAll(',', '')) ??
      0.0;

  double get cashNeeded =>
      double.tryParse(
          currentStockParameters.cashNeeded!.text.replaceAll(',', '')) ??
      0.0;

  double get cashLeft =>
      double.tryParse(
          currentStockParameters.cashLeft!.text.replaceAll(',', '')) ??
      0.0;

  double get actualCashAllocated =>
      double.tryParse(currentStockParameters.actualCashAllocated!.text
          .replaceAll(',', '')) ??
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

  TextEditingController get numberOfStepsAboveController =>
      currentStockParameters.numberOfStepsAbove!;

  TextEditingController get initialBuyCashController =>
      currentStockParameters.initialBuyCash!;

  TextEditingController get actualInitialBuyCashController =>
      currentStockParameters.actualInitialBuyCash!;

  TextEditingController get initialBuyQtyController =>
      currentStockParameters.clpInitialBuyQuantity!;

  TextEditingController get buySellQtyController =>
      currentStockParameters.clpDefaultBuySellQuantity!;

  TextEditingController get cashAllocatedController =>
      currentStockParameters.clpCashAllocated!;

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
    _calculateEstInitialBuyCash();
    _calculateActualInitialBuyCash();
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

  set updateCeilingBuySellQtyBool(bool ceil) {
    _ceilBuySellQty = ceil;
    updateLimitCashNeeded(false);
    _calculateBuySellQty();

    _calculateCashLeft(40);

    notifyListeners();
  }

  set numberOfStepsAbove(int value) {
    _stockAndLadderList[index].numberOfStepsAbove =
        TextEditingController(text: intToUnits(value));
    notifyListeners();
  }

  void updateLimitCashNeeded(bool limitCashNeeded) {
    _limitCashNeeded = limitCashNeeded;
    int numberOfStepsAboveTemp =
        int.tryParse(_stockAndLadderList[index].numberOfStepsAbove!.text) ?? 0;
    if (limitCashNeeded) {
      if (cashLeft > cashNeeded) {
        while (true) {
          numberOfStepsAboveTemp++;

          updateNumberOfStepsAbove(numberOfStepsAboveTemp.toString(), 0);

          _calculateInitialBuyQty(forLimitCash: true);

          _calculateStepSize(byUsingNumberOfStepsAbove: true);

          _calculateNumberOfStepsBelow();

          _calculateCashLeft(numberOfStepsAboveTemp);

          _calculateCashNeeded(numberOfStepsAboveTemp);

          if (cashNeeded > cashLeft) {
            numberOfStepsAboveTemp--;

            updateNumberOfStepsAbove(numberOfStepsAboveTemp.toString(), 0);

            _calculateInitialBuyQty(forLimitCash: true);

            _calculateStepSize(byUsingNumberOfStepsAbove: true);

            _calculateNumberOfStepsBelow();

            _calculateCashLeft(numberOfStepsAboveTemp);

            _calculateCashNeeded(numberOfStepsAboveTemp);

            break;
          }
        }
      } else {
        while (true) {
          if (cashLeft >= cashNeeded) {
            _stockAndLadderList[index].numberOfStepsAbove!.text =
                intToUnits(numberOfStepsAboveTemp);
            _stockAndLadderList[index].cashLeft!.text =
                _stockAndLadderList[index].cashNeeded!.text;
            _calculateStepSize(byUsingNumberOfStepsAbove: true);
            break;
          }
          numberOfStepsAboveTemp--;
          _calculateCashLeft(numberOfStepsAboveTemp);
          _calculateCashNeeded(numberOfStepsAboveTemp);
        }
      }
    } else {
      numberOfStepsAbove = 40;
      _stockAndLadderList[index].numberOfStepsAbove!.text =
          intToUnits(numberOfStepsAbove);

      _calculateCashLeft(numberOfStepsAbove);
      _calculateCashNeeded(numberOfStepsAbove);
      _calculateStepSize(byUsingNumberOfStepsAbove: true);
    }
    _calculateActualCashAllocated();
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
    int recommendedIBQ = (estInitialBuyCash / initialBuyPrice).floor();
    if (parsedInitialBuyQty > recommendedIBQ) {
      updateInitialBuyQtyWarning =
          "Entered Initial buy qty exceeding recommended initial buy qty, Either increase cash allocation or initial buy cash";
    } else {
      updateInitialBuyQtyWarning = "";
    }
    updateCurrentStockValues(
      valueType: StockValueType.initialBuyQty,
      value: processedInitialBuyQty,
      cursorOffset: cursorOffset,
    );
    _calculateBuySellQty(defaultValCalculations: true);
    _calculateStepSize();
    _calculateActualInitialBuyCash();
    notifyListeners();
  }

  void updateNumberOfStepsAbove(
      String? stringNumberOfStepsAbove, int cursorOffset) {
    int parsedNumberOfStepsAbove =
        int.tryParse(stringNumberOfStepsAbove ?? "") ?? 0;

    _stockAndLadderList[index].numberOfStepsAbove!.text =
        intToUnits(parsedNumberOfStepsAbove);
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
    _calculateInitialBuyQty();
    _calculateEstInitialBuyCash();
    _calculateActualInitialBuyCash();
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
      _calculateEstInitialBuyCash();
      _calculateActualInitialBuyCash();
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
    // _calculateNumberOfStepsAbove();
    if ((targetPrice - initialBuyPrice) < stepSize) {
      updateStepsizeWarning =
          "Step size is exceeding difference between target price and intial buy price";
    } else {
      updateStepsizeWarning = "";
    }
    notifyListeners();
  }

  void _calculateInitialBuyQty({forLimitCash = false}) {
    if (forLimitCash) {
      _stockAndLadderList[index].clpInitialBuyQuantity!.text =
          intToUnits((buySellQty * numberOfStepsAbove).floor());
    } else {
      if (targetPrice > 0 && targetPrice > initialBuyPrice) {
        _stockAndLadderList[index].clpInitialBuyQuantity!.text =
            intToUnits(((cashAllocated / initialBuyPrice) * (k1 / k2)).floor());
      } else {}
    }
  }

  void resetIbqToEstInitialBuyCashQty() {
    if (initialBuyQtyWarning.length > 0) {
      _stockAndLadderList[index].clpInitialBuyQuantity!.text =
          intToUnits(((cashAllocated / initialBuyPrice) * (k1 / k2)).floor());
      _calculateActualInitialBuyCash();
      updateInitialBuyQtyWarning = "";
      notifyListeners();
    }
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

    _stockAndLadderList[index].clpTargetPrice!.text = amountToInrFormatCLP(
        targetPriceMultiplier * initialBuyPrice,
        decimalDigit: 2);
  }

  void _calculateTargetPriceMultiplier() {
    _stockAndLadderList[index].targetPriceMultiplier!.text =
        (targetPrice / initialBuyPrice).toStringAsFixed(2);
  }

  void _calculateBuySellQty({bool defaultValCalculations = false}) {
    double _calculatedBuySellQty = (initialBuyQty / numberOfStepsAbove);

    int finalBuySellQty = 0;
    if (ceilBuySellQty) {
      finalBuySellQty = _calculatedBuySellQty.ceil();
    } else {
      finalBuySellQty = _calculatedBuySellQty.floor();
    }
    if (finalBuySellQty <= 0) {
      finalBuySellQty = 1;
    }
    _stockAndLadderList[index].clpDefaultBuySellQuantity!.text =
        intToUnits(finalBuySellQty);
  }

  void _calculateEstInitialBuyCash() {
    double calculatedInitialBuyCash = cashAllocated * (k1 / k2);

    _stockAndLadderList[index].initialBuyCash!.text =
        amountToInrFormatCLP(calculatedInitialBuyCash, decimalDigit: 2);
  }

  void _calculateActualInitialBuyCash() {
    double calculatedActualInitialBuyCash = initialBuyQty * initialBuyPrice;
    _stockAndLadderList[index].actualInitialBuyCash!.text =
        amountToInrFormatCLP(calculatedActualInitialBuyCash, decimalDigit: 2);
  }

  void _calculateStepSize({byUsingNumberOfStepsAbove = false}) {
    if (byUsingNumberOfStepsAbove) {
      _stockAndLadderList[index].clpStepSize!.text = amountToInrFormatCLP(
          ((targetPrice - initialBuyPrice) / numberOfStepsAbove),
          decimalDigit: 2);
    } else {
      _stockAndLadderList[index].clpStepSize!.text = amountToInrFormatCLP(
          ((targetPrice - initialBuyPrice) /
              (initialBuyQty / buySellQty).floor()),
          decimalDigit: 2);
    }
    _calculateNumberOfStepsBelow();
  }

  void _calculateNumberOfStepsBelow() {
    int numberOfStepsBelowTemp = (initialBuyPrice / stepSize).floor();
    _stockAndLadderList[index].numberOfStepsBelow = numberOfStepsBelowTemp;
  }

  void _calculateCashNeeded(int numberOfStepsAboveTemp) {
    _calculateBuySellQty();
    print("your nb is ${initialBuyPrice / stepSize}");
    int nb = (initialBuyPrice / stepSize).round();
    print(
        "in the function the values are buysellqtu $buySellQty and numberOfStepsBelow $nb and $initialBuyPrice");
    _stockAndLadderList[index].cashNeeded!.text = amountStringSplittedFormatted(
        (buySellQty * nb * (initialBuyPrice / 2)).toStringAsFixed(2));
  }

  void _calculateCashLeft(int numberOfStepsAboveTemp) {
    _stockAndLadderList[index].cashLeft!.text = amountStringSplittedFormatted(
        (cashAllocated -
                ((buySellQty * numberOfStepsAboveTemp) * initialBuyPrice))
            .toStringAsFixed(2));
  }

  void _calculateNumberOfStepsAbove() {
    _stockAndLadderList[index].numberOfStepsAbove = TextEditingController(
        text: intToUnits((initialBuyQty / buySellQty).round()));
  }

  void _calculateActualCashAllocated() {
    _stockAndLadderList[index].actualCashAllocated!.text =
        ((buySellQty * numberOfStepsAbove * initialBuyPrice) + cashNeeded)
            .toString();
  }

  void updateNumberOfStepAboveToInitial() {
    _stockAndLadderList[index].numberOfStepsAbove =
        TextEditingController(text: intToUnits(40));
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
      case StockValueType.initialBuyCash:
        String inrFormattedInitialBuyCash = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].initialBuyCash!.value = TextEditingValue(
          text: inrFormattedInitialBuyCash,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedInitialBuyCash.length),
          ),
        );
        break;
      case StockValueType.actualInitialBuyCash:
        String inrFormattedActualInitialBuyCash = amountToInrFormatCLP(
                double.tryParse(value ?? "0.0") ?? 0.0,
                decimalDigit: decimalDigits) +
            valueAfterDecimal;
        _stockAndLadderList[index].actualInitialBuyCash!.value =
            TextEditingValue(
          text: inrFormattedActualInitialBuyCash,
          selection: TextSelection.fromPosition(
            TextPosition(offset: inrFormattedActualInitialBuyCash.length),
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
  String _numberOfStepsAboveWarning = "";
  String _initialBuyCashWarning = "";

  String get targetPriceWarning => _targetPriceWarning;
  String get minimumPriceWarning => _minimumPriceWarning;
  String get stepSizeWarning => _stepSizeWarning;
  String get cashAllocatedWarning => _cashAllocatedWarning;
  String get initialBuyQtyWarning => _initialBuyQtyWarning;
  String get buySellQtyWarning => _buySellQtyWarning;
  String get numberOfStepsAboveWarning => _numberOfStepsAboveWarning;
  String get initialBuyCashWarning => _initialBuyCashWarning;

  set updateTargetPriceWarning(String warningMessage) {
    _targetPriceWarning = warningMessage;
    notifyListeners();
  }

  set updateStepsizeWarning(String warningMessage) {
    _stepSizeWarning = warningMessage;
    notifyListeners();
  }

  set numberOfStepsAboveWarning(String warningMessage) {
    _numberOfStepsAboveWarning = warningMessage;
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

  void listenLtpOfStock(StockPriceListener stockPriceListener) {
    socket = stockPriceListener.socket!;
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

  Future<bool> getUserStockAndLadder(
      StockPriceListener stockPriceListener) async {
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
          int numberOfStepsAbove = 40;
          double targetPriceMultiplier = 2;
          double initialBuyPrice = double.tryParse(
                  stockAndLadderData.clpInitialPurchasePrice ?? "0.0") ??
              0.0;
          double targetPrice = (targetPriceMultiplier * (initialBuyPrice));
          double k = targetPrice / initialBuyPrice;
          double cashAllocated =
              double.tryParse(stockAndLadderData.clpCashAllocated ?? "0.0") ??
                  0.0;
          double initialBuyCash =
              (((2 * k) - 2) / ((2 * k) - 1)) * cashAllocated;
          int initialBuyQty = (initialBuyCash / initialBuyPrice).floor();
          int buySellQty = (initialBuyQty / numberOfStepsAbove).ceil();
          double actualInitialBuyCash = initialBuyQty * initialBuyPrice;
          double stepSize =
              (targetPrice - initialBuyPrice) / numberOfStepsAbove;

          int numberOfStepsBelow = (initialBuyPrice / stepSize).floor();
          print("here is the number of the steps below $numberOfStepsBelow");
          double cashNeeded = buySellQty *
              numberOfStepsAbove *
              (initialBuyPrice / targetPriceMultiplier);
          double cashLeft =
              cashAllocated - buySellQty * numberOfStepsAbove * initialBuyPrice;
          double actualCashAllocated =
              (buySellQty * numberOfStepsAbove * initialBuyPrice) + cashNeeded;
          return StockLadderNameModel(
              clpStockName: stockAndLadderData.clpStockName,
              stockLadders: ladders,
              ladId: stockAndLadderData.ladId,
              numberOfStepsAbove:
                  TextEditingController(text: intToUnits(numberOfStepsAbove)),
              clpId: stockAndLadderData.clpId,
              clpStockId: stockAndLadderData.clpStockId,
              isLadderCreated: stockAndLadderData.isLadderCreated,
              clpTargetPrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      targetPrice.toStringAsFixed(2))),
              initialBuyCash: TextEditingController(
                  text: amountStringSplittedFormatted(
                      initialBuyCash.toStringAsFixed(2))),
              actualInitialBuyCash: TextEditingController(
                  text: amountStringSplittedFormatted(
                      actualInitialBuyCash.toStringAsFixed(2))),
              clpMinimumPrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpMinimumPrice)),
              clpInitialPurchasePrice: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpInitialPurchasePrice)),
              clpDefaultBuySellQuantity:
                  TextEditingController(text: intToUnits(buySellQty)),
              clpInitialBuyQuantity:
                  TextEditingController(text: intToUnits(initialBuyQty)),
              clpCashAllocated: TextEditingController(
                text: amountStringSplittedFormatted(
                    stockAndLadderData.clpCashAllocated),
              ),
              clpStepSize: TextEditingController(
                text:
                    amountStringSplittedFormatted(stepSize.toStringAsFixed(2)),
              ),
              numberOfStepsBelow: numberOfStepsBelow,
              targetPriceMultiplier: TextEditingController(
                text: "2.00",
              ),
              symSecurityCode: stockAndLadderData.symSecurityCode,
              cashNeeded: TextEditingController(
                  text: amountStringSplittedFormatted(
                      cashNeeded.toStringAsFixed(2))),
              cashLeft:
                  TextEditingController(text: amountStringSplittedFormatted(cashLeft.toStringAsFixed(2))),
              actualCashAllocated: TextEditingController(text: amountStringSplittedFormatted(actualCashAllocated.toStringAsFixed(2))));
        }).toList();
        addListOfStocksAndLadders(stocksLaddersList);
        // listenLtpOfStock(stockPriceListener);
        return false;
      } else {
        return true;
      }
    } catch (e) {
      throw e;
    }
  }
}
