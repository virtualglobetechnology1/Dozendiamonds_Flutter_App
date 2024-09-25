

import 'package:flutter/material.dart';

class LadderAddOrWithdrawCashProvider extends ChangeNotifier {
  LadderAddOrWithdrawCashProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  double target = 4500;

  double cashAlreadyAllocated = 420000;

  double stepSize = 450;

  int orderSize = 5;

  double currentPrice = 4272.40;

  int currentStockOwn = 98;

  double cashNeeded = 121000;

  TextEditingController addOrWithdrawCashTextController = TextEditingController(text: "");

  String adderAddOrWithdrawCashError = "";


}