import 'dart:math';

import 'package:flutter/material.dart';

class LadderAddOrWithdrawCashProvider extends ChangeNotifier {
  LadderAddOrWithdrawCashProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  double availableCashInAccount = 1000000;
  double target = 0.0; //8630.30;
  double cashAlreadyAllocated = 0.0; //975223.90;
  double stepSize = 0.0; //113.56;
  int orderSize = 0; //4;
  double currentPrice = 0; //4437.44;
  int currentStockOwn = 0; //156;
  double cashNeeded = 0.0; //319321.10;
  double extraCashGenerated = 0.0;

  String _selectedDuration = "5 mins";

  String get selectedDuration => _selectedDuration;

  set selectedDuration(String duration) {
    _selectedDuration = duration;
    notifyListeners();
  }

  TextEditingController addOrWithdrawCashTextController =
      TextEditingController(text: "");

  bool _isWithdraw = false;

  bool get isWithdraw => _isWithdraw;

  set isWithdraw(bool value) {
    _isWithdraw = value;
    notifyListeners();
  }

  String _adderAddOrWithdrawCashError = "";

  String get adderAddOrWithdrawCashError => _adderAddOrWithdrawCashError;

  set adderAddOrWithdrawCashError(String value) {
    _adderAddOrWithdrawCashError = value;
    notifyListeners();
  }

  bool _updateCheckbox = false;

  bool get updateCheckbox => _updateCheckbox;

  set updateCheckbox(bool value) {
    _updateCheckbox = value;
    notifyListeners();
  }

  double _newStockToBuy = 0.0;

  double get newStockToBuy => _newStockToBuy;

  set newStockToBuy(double value) {
    _newStockToBuy = value;
    notifyListeners();
  }

  double _newCashNeeded = 0.0;

  double get newCashNeeded => _newCashNeeded;

  set newCashNeeded(double value) {
    _newCashNeeded = value;
    notifyListeners();
  }

  double _newExtraCashGeneratedPerTrade = 0.0;

  double get newExtraCashGeneratedPerTrade => _newExtraCashGeneratedPerTrade;

  set newExtraCashGeneratedPerTrade(double value) {
    _newExtraCashGeneratedPerTrade = value;
    notifyListeners();
  }

  int _newOrderSize = 0;

  int get newOrderSize => _newOrderSize;

  set newOrderSize(int value) {
    _newOrderSize = value;
    notifyListeners();
  }

  double _newStepSize = 0.0;

  double get newStepSize => _newStepSize;

  set newStepSize(double value) {
    _newStepSize = value;
    notifyListeners();
  }

  void resetValues(BuildContext context) {
    availableCashInAccount = 1000000;
    target = 0.0; //8630.30;
    cashAlreadyAllocated = 0.0; //975223.90;
    stepSize = 0.0; //113.56;
    orderSize = 0; //4;
    currentPrice = 0; //4437.44;
    currentStockOwn = 0; //156;
    cashNeeded = 0.0; //319321.10;
    extraCashGenerated = 0.0;

    isWithdraw = false;
    adderAddOrWithdrawCashError = "";
    updateCheckbox = false;
    newStockToBuy = 0.0;
    newCashNeeded = 0.0;
    newExtraCashGeneratedPerTrade = 0.0;
    newOrderSize = 0;
    newStepSize = 0.0;
  }

  Future<void> addAndWithdrawLadderCash(BuildContext context) async {
    if (addOrWithdrawCashTextController.text != "") {
      int Ca;

      if (isWithdraw) {
        Ca = -int.parse(addOrWithdrawCashTextController.text);
      } else {
        Ca = int.parse(addOrWithdrawCashTextController.text);
      }

      double T = target;
      int quantities_hold = currentStockOwn;
      double old_step_size = stepSize;
      double current_price = currentPrice;

      print("T: $T");
      print("quantities_hold: ${quantities_hold}");
      print("old_step_size: ${old_step_size}");
      print("current_price: ${current_price}");

      double old_number_of_steps = (T - current_price) / old_step_size;

      print("old_number_of_steps: ${old_number_of_steps}");

      double old_cash_needed = cashNeeded;

      print("old_cash_needed: ${old_cash_needed}");

      Map<String, dynamic> values = await calculateNewValues(Ca, T,
          quantities_hold, old_number_of_steps, old_cash_needed, current_price);

      print(values);

      newStockToBuy = values['final_stocks_to_be_bought'];
      newCashNeeded = values['new_cash_needed'];
      newExtraCashGeneratedPerTrade = values['extra_cash_generated_per_trade'];
      newOrderSize = values['order_size'];
      newStepSize = values['new_step_size'];
    }
  }

  Map<String, dynamic> calculateNewValues(Ca, T, quantities_hold,
      old_number_of_steps, old_cash_needed, current_price) {
    var newValue = [];

    // Step 2: Calculate X using the formula

    double X = (Ca / current_price) *
        (2 * T - 2 * current_price) /
        (2 * T - current_price);

    // Step 3: Iterate over steps

    double new_number_of_steps = old_number_of_steps;

    // for (int i = 1; i <= 5; i++) {
    //   int k = 0;
    //   if (i == 1) {
    //     k = 3;
    //   } else {
    //     k = 2;
    //   }
    //   for (int j = 0; j < k; j++) {
    //     if (j == 0) {
    //       if (old_number_of_steps == 1) {
    //         new_number_of_steps = old_number_of_steps;
    //       } else {
    //         new_number_of_steps = old_number_of_steps - i;
    //       }
    //     } else {
    //       new_number_of_steps = old_number_of_steps + i;
    //     }

    //     // Calculate new order size (D)

    int D = ((X + quantities_hold) / new_number_of_steps).floor();
    double new_X = D * new_number_of_steps;
    double difference_of_x = (X + quantities_hold) - new_X;

    // Store the values in newValue

    newValue.add({
      'D': D,
      'new_number_of_steps': new_number_of_steps,
      'difference_of_x': difference_of_x
    });
    //   }

    //   // Compare and remove based on difference of x
    //   if (newValue[0]['difference_of_x'] > newValue[1]['difference_of_x']) {
    //     newValue.removeAt(0);
    //   } else {
    //     newValue.removeAt(1);
    //   }
    // }

    // Now newValue list has only one object

    Map<String, dynamic> final_object = newValue[0];

    // Step 5: Calculate final stocks to be bought
    double final_stocks_to_be_bought =
        (final_object['D'] * final_object['new_number_of_steps']).floor() -
            quantities_hold;
    print(
        "final Stocks to be bought is ${final_object} and quantities hold ${final_stocks_to_be_bought}");
    // Step 6: Calculate new r
    double r =
        (final_stocks_to_be_bought + quantities_hold) / (T - current_price);

    // Step 7: Calculate new cash needed
    double new_cash_needed = (current_price * current_price * r) / 2;

    // Step 8: Calculate cash to be returned
    double A = new_cash_needed - old_cash_needed;

    double B = current_price * final_stocks_to_be_bought;

    double cash_to_be_returned = Ca - (A + B);

    //Step 9: Calculate step size
    double step_size =
        (T - current_price) / final_object['new_number_of_steps'];

    // Step 10: Calculate extra cash generated per trade
    double extra_cash_generated_per_trade =
        (final_stocks_to_be_bought + quantities_hold) * step_size / 2;

    return {
      'number_of_steps_above': final_object['new_number_of_steps'],
      'order_size': final_object['D'],
      'final_stocks_to_be_bought': final_stocks_to_be_bought,
      'cash_to_be_returned': cash_to_be_returned,
      'extra_cash_generated_per_trade': extra_cash_generated_per_trade,
      'new_cash_needed': new_cash_needed,
      'new_step_size': step_size,
    };
  }

  void validateAddCashToLadderPrice(BuildContext context) {
    if (addOrWithdrawCashTextController.text != "") {
      if (double.parse(addOrWithdrawCashTextController.text) >
          availableCashInAccount) {
        adderAddOrWithdrawCashError = "Your Account Cash is not Enough";
      } else if (availableCashInAccount < minimumCashUserCanAdd(context)) {
        adderAddOrWithdrawCashError = "Not enough cash in account";
      } else if (double.parse(addOrWithdrawCashTextController.text) <
          minimumCashUserCanAdd(context)) {
        adderAddOrWithdrawCashError =
            "Your you can't add cash less then ${minimumCashUserCanAdd(context).toStringAsFixed(2)}";
      } else {
        adderAddOrWithdrawCashError = "";
      }
    } else {
      adderAddOrWithdrawCashError = "";
    }
  }

  double minimumCashUserCanAdd(BuildContext context) {
    double p = currentPrice;
    double t = target;
    double step_size = stepSize;

    int na; // number of steps above
    int nb; // number of steps below

    na = ((t - p) / step_size).floor();

    print("number of steps above");
    // print(p);
    // print(t);
    // print(step_size);
    print(na);

    nb = (p / step_size).floor();

    print("number of steps below");
    print(nb);

    double minmum_cash_user_can_add = (na * p) + ((nb * p) / 2);

    print("minmum_cash_user_can_add");
    print(minmum_cash_user_can_add);

    return minmum_cash_user_can_add;
  }

  void validateWithdrawCashToLadderPrice(BuildContext context) {
    if (addOrWithdrawCashTextController.text != "") {
      double p = currentPrice;
      // double r = old Rate of sell
      int Q = currentStockOwn; //quantities hold before selling
      double T = target; //target price
      double S = stepSize;

      print("p: ${p}");
      print("Q: ${Q}");
      print("T: ${T}");
      print("S: ${S}");

      print("r = Q / (T - p)");

      double r = Q / (T - p);

      print("r: ${r}");

      //   a ->Current account value = ((p2 r)/2 + Qp)

      double a = (((p * p) * r) / 2 + Q * p);

      print("a = (((p * p) * r) / 2 + Q * p)");

      print("a: ${a}");

      // b -> Cash Needed to buy least number of shares for selling  = (T2)/2S

      double b = (T * 2) / 2 * S;

      print("b = (T * 2) / 2 * S");

      print("b: ${b}");
      // 1 unit at every step till target price
      //
      //
      // Maximum cash user can withdraw = a - b

      double maximumCashUserCanWithdraw = a - b;

      print("maximumCashUserCanWithdraw = a - b");

      print("maximumCashUserCanWithdraw: ${maximumCashUserCanWithdraw}");

      print(a);
      print(b);
      print(maximumCashUserCanWithdraw);

      if (double.parse(addOrWithdrawCashTextController.text) >
          maximumCashUserCanWithdraw.abs()) {
        adderAddOrWithdrawCashError =
            "Please add value less then ${maximumCashUserCanWithdraw.toStringAsFixed(2)}";
      } else {
        adderAddOrWithdrawCashError = "";
      }
    }
  }
}
