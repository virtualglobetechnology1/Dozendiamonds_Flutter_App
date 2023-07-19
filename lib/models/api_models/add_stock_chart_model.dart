import 'package:flutter/material.dart';

class AddStockModelList {
  final String stockName;
  final double percentVal;
  final String expval1;
  final Widget icon;
  final double val;
  final String expval2;

  AddStockModelList({
    required this.stockName,
    required this.percentVal,
    this.icon = const Text(""),
    required this.expval1,
    required this.expval2,
    required this.val,
  });
}
