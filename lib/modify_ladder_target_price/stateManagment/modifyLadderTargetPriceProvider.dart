import 'package:flutter/material.dart';

class ModifyLadderTargetPriceProvider extends ChangeNotifier {
  double _modifiedTargetPrice = 0.0;
  double get modifiedTargetPrice => _modifiedTargetPrice;
  set modifiedTargetPrice(double modifiedTargetPriceBunch) {
    _modifiedTargetPrice = modifiedTargetPriceBunch;
    notifyListeners();
  }

  int _quantitiesOwned = 0;
  int get quantitiesOwned => _quantitiesOwned;
  set quantitiesOwned(int quantitiesOwnedBunch) {
    _quantitiesOwned = quantitiesOwnedBunch;
    notifyListeners();
  }

  double _targetPrice = 0.0;
  double get targetPrice => _targetPrice;
  set targetPrice(double targetPriceBunch) {
    _targetPrice = targetPriceBunch;
    notifyListeners();
  }

  double _currentPrice = 0.0;
  double get currentPrice => _currentPrice;
  set currentPrice(double currentPriceBunch) {
    _currentPrice = currentPriceBunch;
    notifyListeners();
  }
}
