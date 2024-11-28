import 'package:flutter/foundation.dart';

class MoveToLadderProvider extends ChangeNotifier {
  int _quantitiesLadder1 = 0;
  int get quantitiesLadder1 => _quantitiesLadder1;
  set quantitiesLadder1(int quantitiesLadderBunch) {
    _quantitiesLadder1 = quantitiesLadderBunch;
    notifyListeners();
  }

  int _quantitiesLadder2 = 0;
  int get quantitiesLadder2 => _quantitiesLadder2;
  set quantitiesLadder2(int quantitiesLadder2Bunch) {
    _quantitiesLadder2 = quantitiesLadder2Bunch;
    notifyListeners();
  }

  double _targetPrice = 0.0;
  double get targetPrice => _targetPrice;
  set targetPrice(double targetPriceBunch) {
    _targetPrice = targetPriceBunch;
    notifyListeners();
  }

  double _cashNeededLadder1 = 0.0;
  double get cashNeededLadder1 => _cashNeededLadder1;
  set cashNeededLadder1(double cashNeededLadder1Bunch) {
    _cashNeededLadder1 = cashNeededLadder1Bunch;
    notifyListeners();
  }

  double _cashNeededLadder2 = 0.0;
  double get cashNeededLadder2 => _cashNeededLadder2;
  set cashNeededLadder2(double cashNeededLadder2Bunch) {
    _cashNeededLadder2 = cashNeededLadder2Bunch;
    notifyListeners();
  }

  double _stepSizeLadder1 = 0.0;
  double get stepSizeLadder1 => _stepSizeLadder1;
  set stepSizeLadder1(double stepSizeLadder1Bunch) {
    _stepSizeLadder1 = stepSizeLadder1Bunch;
    notifyListeners();
  }

  double _stepSizeLadder2 = 0.0;
  double get stepSizeLadder2 => _stepSizeLadder2;
  set stepSizeLadder2(double stepSizeLadder2Bunch) {
    _stepSizeLadder2 = stepSizeLadder2Bunch;
    notifyListeners();
  }

  bool _cashNeededIsGreater = false;
  bool get cashNeededIsGreater => _cashNeededIsGreater;
  set cashNeededIsGreater(bool cashNeededIsGreaterBunch) {
    _cashNeededIsGreater = cashNeededIsGreaterBunch;
    notifyListeners();
  }

  double _currentPrice = 0.0;
  double get currentPrice => _currentPrice;
  set currentPrice(double currentPriceBunch) {
    _currentPrice = currentPrice;
    notifyListeners();
  }

  int _newOrderSize = 0;
  int get newOrderSize => _newOrderSize;
  set newOrderSize(int newOrderSizeBunch) {
    _newOrderSize = newOrderSizeBunch;
    notifyListeners();
  }

  double _newStepSize = 0.0;
  double get newStepSize => _newStepSize;
  set newStepSize(double newStepSizeBunch) {
    _newStepSize = newStepSizeBunch;
    notifyListeners();
  }

  double _newNumberofStepsAbove = 0.0;
  double get newNumberofStepsAbove => _newNumberofStepsAbove;
  set newNumberofStepsAbove(double newNumberofStepsAboveBunch) {
    _newNumberofStepsAbove = newNumberofStepsAboveBunch;
    notifyListeners();
  }

  int _newNumberofStepsBelow = 0;
  int get newNumberofStepsBelow => _newNumberofStepsBelow;
  set newNumberofStepsBelow(int newNumberofStepsBelowBunch) {
    _newNumberofStepsBelow = newNumberofStepsBelowBunch;
    notifyListeners();
  }

  double _newCashNeeded = 0;
  double get newCashNeeded => _newCashNeeded;
  set newCashNeeded(double newCashNeededBunch) {
    _newCashNeeded = newCashNeededBunch;
    notifyListeners();
  }

  void moveToLadder() {
    int quantities = (quantitiesLadder1 + quantitiesLadder2);
    double cashNeededCalculated =
        quantities * currentPrice / 2 * (targetPrice - currentPrice);
    double cashNeededSum = cashNeededLadder1 + cashNeededLadder2;
    if (cashNeededCalculated > cashNeededSum) {
      cashNeededIsGreater = true;
    }
    if (!cashNeededIsGreater) {
      newOrderSize =
          (quantities / (targetPrice - currentPrice) * stepSizeLadder1).floor();
      newNumberofStepsAbove = quantities / newOrderSize;
      newStepSize = (targetPrice - currentPrice) / newNumberofStepsAbove;
      newNumberofStepsBelow = (currentPrice / newStepSize).floor();
      newCashNeeded = currentPrice / 2 * newNumberofStepsBelow * newOrderSize;
    }
    // newCashNeeded - cashNeededSum
  }
}
