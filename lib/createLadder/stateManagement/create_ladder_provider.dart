import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../global/services/socket_manager.dart';
import '../models/provider_models/stock_ladder_name_model.dart';
import 'package:flutter/material.dart';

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
      double.tryParse(currentStockParameters.clpTargetPrice ?? "0.0") ?? 0.0;

  double get initialBuyPrice =>
      double.tryParse(
          currentStockParameters.clpInitialPurchasePrice ?? "0.0") ??
      0.0;

  double get minimumPrice =>
      double.tryParse(currentStockParameters.clpMinimumPrice ?? "0.0") ?? 0.0;

  double get cashAllocated =>
      double.tryParse(currentStockParameters.clpCashAllocated ?? "0.0") ?? 0.0;

  int get initialBuyQty => currentStockParameters.clpInitialBuyQuantity ?? 0;

  set updateTargetPrice(String stringTargetPrice) {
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
      currentStockParameters.clpTargetPrice = stringTargetPrice;
    }
    notifyListeners();
  }

  set updateMinimumPrice(String stringMinimumPrice) {
    double? parsedMinimumPrice = double.tryParse(stringMinimumPrice);

    if (parsedMinimumPrice != null && parsedMinimumPrice > initialBuyPrice) {
      updateMinimumPriceWarning =
          "*Minimum price can't be greater than initial buy price";
    } else if (parsedMinimumPrice != null && parsedMinimumPrice < 0) {
      updateMinimumPriceWarning = "*Minimum price can't be less than zero";
    } else {
      updateMinimumPriceWarning = "";
      currentStockParameters.clpMinimumPrice = stringMinimumPrice;
    }
    notifyListeners();
  }

  double get k {
    if (_index >= 0 && _stockAndLadderList.isNotEmpty) {
      String targetPriceString =
          _stockAndLadderList[_index].clpTargetPrice ?? "0";
      String initialPurchasePriceString =
          _stockAndLadderList[_index].clpInitialPurchasePrice ?? "0";

      double targetPrice = double.tryParse(targetPriceString) ?? 0;
      double initialPurchasePrice =
          double.tryParse(initialPurchasePriceString) ?? 0;

      if (initialPurchasePrice != 0) {
        return targetPrice / initialPurchasePrice;
      }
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

  int get clpInitialBuyQuantity {
    if (_index >= 0 && _stockAndLadderList.isNotEmpty) {
      String cashAllocatedString =
          _stockAndLadderList[_index].clpCashAllocated ?? "0";
      String initialPurchasePriceString =
          _stockAndLadderList[_index].clpInitialPurchasePrice ?? "0";

      double cashAllocated = double.tryParse(cashAllocatedString) ?? 0;
      double initialPurchasePrice =
          double.tryParse(initialPurchasePriceString) ?? 0;

      if (initialPurchasePrice != 0) {
        double formulaResult =
            (cashAllocated / initialPurchasePrice) * (k1 / k2);
        return formulaResult.floor();
      }
    }
    return 0;
  }

  // ... (rest of the code remains unchanged)

  // int initialBuyQuantity = (_stockAndLadderList[_index].clpCashAllocated/_stockAndLadderList[_index].clpInitialPurchasePrice) *
  String _warningMessage = "";

  String get warningMessage => _warningMessage;
  String _targetPriceWarning = "";
  String _minimumPriceWarning = "";

  String get targetPriceWarning => _targetPriceWarning;
  String get minimumPriceWarning => _minimumPriceWarning;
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
    print('puncytre: ');
    final IO.Socket socket = SocketManager().socket;
    socket.emit(
      "tick",
    );
    socket.on('tick', (socketData) {
      int parsedId = int.parse(jsonDecode(socketData['sym_security_code']));
      for (int i = 0; i < _stockAndLadderList.length; i++) {
        if (_stockAndLadderList[i].symSecurityCode == parsedId) {
          _stockAndLadderList[i].clpInitialPurchasePrice =
              (int.parse(socketData['stock_current_price']) / 100).toString();
          break;
        }
        print('jamun $i   ${_stockAndLadderList[i].symSecurityCode}');
      }
      notifyListeners();
    });
  }
}
