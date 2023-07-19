import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainPageModels {
  final String title;
  final String value1;
  final String value2;
  final String subtitle;
  final String description1;
  final String description2;
  final String description3;
  final Color trailingcolor;
  final Widget routes;
  final String type;
  // final String symSecuiritySymbol;
  int units;
  bool isVisible;
  String tradeModes;

  MainPageModels({
    required this.title,
    required this.units,
    // required this.symSecuiritySymbol,
    this.tradeModes = "both",
    this.value1 = "",
    this.type = "",
    this.value2 = "",
    this.subtitle = "",
    this.description1 = "",
    this.description2 = "",
    this.description3 = "",
    this.routes = const Text(""),
    required this.trailingcolor,
    this.isVisible = false,
  });
}
