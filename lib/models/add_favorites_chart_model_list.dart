import 'package:flutter/material.dart';

class AddFavoritesModelList {
  final String stockName;
  final double percentVal;
  final ExpVal1 expval1;
  final Widget icon;
  final double val;
  final ExpVal2 expval2;

  AddFavoritesModelList({
    required this.stockName,
    required this.percentVal,
    this.icon = const Text(""),
    required this.expval1,
    required this.expval2,
    required this.val,
  });
}

class ExpVal1 {
  final String title;
  final String value;
  final bool backgrounded;

  ExpVal1({
    required this.title,
    required this.value,
    required this.backgrounded,
  });
}

class ExpVal2 {
  final String title;
  final String value;
  final bool backgrounded;

  ExpVal2({
    required this.title,
    required this.value,
    required this.backgrounded,
  });
}
