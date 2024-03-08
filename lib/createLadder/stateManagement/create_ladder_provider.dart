import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../global/functions/num_formatting.dart';
import '../../global/services/socket_manager.dart';
import '../models/stock_ladder_name_model.dart';

enum StockValueType {
  targetPrice,
  minimumPrice,
  initialBuyQty,
  cashAllocatedToStock,
  stepSize,
  buySellQty
}

class CreateLadderProvider extends ChangeNotifier {
  List<StockLadderNameModel> _stockAndLadderList = [];
  List<StockLadderNameModel> get stockAndLadderList => _stockAndLadderList;

  int _index = 0;

  CreateLadderProvider(); // Constructor

  // Setting the index
  int get index => _index;

  set index(int indexBunch) {
    _index = indexBunch;
    notifyListeners();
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

  TextEditingController get initialBuyPriceController =>
      currentStockParameters.clpInitialPurchasePrice!;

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

  void updateTargetPrice(String stringTargetPrice, int cursorOffset) {
    double? parsedTargetPrice = double.tryParse(stringTargetPrice);
    if (parsedTargetPrice != null && parsedTargetPrice < initialBuyPrice) {
      updateTargetPriceWarning =
          "*Target price can't be smaller than initial buy Price";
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
      cursorOffset: cursorOffset,
    );
    _calculateInitialBuyQty();
    _calculateBuySellQty();
    _calculateStepSize();
    notifyListeners();
  }

  void updateMinimumPrice(String stringMinimumPrice, int cursorOffset) {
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
        value: stringMinimumPrice,
        cursorOffset: cursorOffset);

    notifyListeners();
  }

  void updateInitialBuyQuantity(String stringInitialBuyQty, int cursorOffset) {
    int parsedInitialBuyQty = int.tryParse(stringInitialBuyQty) ?? 0;

    if (parsedInitialBuyQty != 0) {
      updateCurrentStockValues(
        valueType: StockValueType.initialBuyQty,
        value: stringInitialBuyQty,
        cursorOffset: cursorOffset,
      );
      _calculateCashAllocated();
    } else {}
    notifyListeners();
  }

  void updateCashAllocated(String? stringCashAllocated, int cursorOffset) {
    double parsedCashAllocated =
        double.tryParse(stringCashAllocated ?? "0.0") ?? 0.0;
    if (parsedCashAllocated != 0.0) {
      updateCurrentStockValues(
        valueType: StockValueType.cashAllocatedToStock,
        value: stringCashAllocated!,
        cursorOffset: cursorOffset,
      );
      _calculateInitialBuyQty();
    } else {
      print('IBQ: test');
    }

    notifyListeners();
  }

  void updateStepSize(String? stringStepsize, int cursorOffset) {
    double parsedStepSize = double.tryParse(stringStepsize ?? "0.0") ?? 0.0;
    if (parsedStepSize != 0.0) {
      updateCurrentStockValues(
          valueType: StockValueType.stepSize,
          value: stringStepsize!,
          cursorOffset: cursorOffset);
      _calculateBuySellQty();
    } else {}
    notifyListeners();
  }

  void updateBuySellQty(String? stringBuySellQty, int cursorOffset) {
    int parsedBuySellQty = int.tryParse(stringBuySellQty ?? "0") ?? 0;
    if (parsedBuySellQty != 0) {
      updateCurrentStockValues(
        valueType: StockValueType.buySellQty,
        value: stringBuySellQty!,
        cursorOffset: cursorOffset,
      );
      _calculateStepSize();
    }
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

  void _calculateBuySellQty() {
    int _calculatedBuySellQty =
        ((stepSize * initialBuyQty) / (targetPrice - initialBuyPrice)).floor();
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
        value: ((initialBuyQty * initialBuyPrice * k2) / k1).toString());
  }

  void _calculateStepSize() {
    updateCurrentStockValues(
        valueType: StockValueType.stepSize,
        value: (((targetPrice - initialBuyPrice) * buySellQty) / initialBuyQty)
            .toString());
  }

  void updateCurrentStockValues(
      {required StockValueType valueType,
      required String value,
      int cursorOffset = 1}) {
    switch (valueType) {
      case StockValueType.initialBuyQty:
        _stockAndLadderList[index].clpInitialBuyQuantity!.value =
            TextEditingValue(
          text: intToUnits(int.parse(value)),
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
      case StockValueType.cashAllocatedToStock:
        print('IBQ: $value ${amountToInrFormat(double.parse(value))}');
        _stockAndLadderList[index].clpCashAllocated!.value = TextEditingValue(
          text: amountToInrFormat(double.parse(value)),
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
      case StockValueType.minimumPrice:
        _stockAndLadderList[index].clpMinimumPrice!.value = TextEditingValue(
          text: amountToInrFormat(double.parse(value)),
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
      case StockValueType.targetPrice:
        _stockAndLadderList[index].clpTargetPrice!.value = TextEditingValue(
          text: amountToInrFormat(double.parse(value)),
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
      case StockValueType.stepSize:
        _stockAndLadderList[index].clpStepSize!.value = TextEditingValue(
          text: amountToInrFormat(double.parse(value)),
          selection: TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          ),
        );
        break;
      case StockValueType.buySellQty:
        _stockAndLadderList[index].clpDefaultBuySellQuantity!.value =
            TextEditingValue(
          text: intToUnits(int.parse(value)),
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

  void listenLtpOfStock() {
    final IO.Socket socket = SocketManager().socket;
    socket.emit(
      "tick",
    );
    socket.on('tick', (socketData) {
      int parsedId = int.parse(jsonDecode(socketData['sym_security_code']));
      for (int i = 0; i < _stockAndLadderList.length; i++) {
        if (_stockAndLadderList[i].symSecurityCode == parsedId) {
          _stockAndLadderList[i].clpInitialPurchasePrice!.text =
              amountToInrFormat(
                  int.parse(socketData['stock_current_price']) / 100);
          break;
        }
      }
      notifyListeners();
    });
  }
}
