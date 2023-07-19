import 'package:flutter/material.dart';

class GLobalStateProvider with ChangeNotifier {
  bool simulationVisibility = false;
  bool startTradingVisibility = false;
  bool? tradingStatus;

  void updateSimulationVisibility(bool visibility) {
    simulationVisibility = visibility;
    notifyListeners();
  }

  void updateStartTradingVisibility(bool visibility) {
    simulationVisibility = visibility;
    notifyListeners();
  }

  void updateTradingStatus(bool? status) {
    tradingStatus = status;
    notifyListeners();
  }
}
