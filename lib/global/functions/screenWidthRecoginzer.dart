import 'package:flutter/material.dart';

double screenWidthRecognizer(BuildContext context) {
  double screenWidth = 0;
  if (MediaQuery.of(context).size.width >= 1366) {
    return MediaQuery.of(context).size.width * 0.28;
  } else if (MediaQuery.of(context).size.width < 1366 &&
      MediaQuery.of(context).size.width >= 821) { //768) {
    return MediaQuery.of(context).size.width * 0.28;
  } else if (MediaQuery.of(context).size.width < 821) { //768) {
    return MediaQuery.of(context).size.width;
  }
  return screenWidth;
}
