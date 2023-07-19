import 'package:flutter/material.dart';

import '../components/helper.dart';
import '../models/api_models/simulate_stock_request.dart';
import 'api_data_provider.dart';

class SimulationProvider with ChangeNotifier {
  void simulation(bool increment, String stockId, BuildContext context) {
    try {
      ApiDataProvider().simulateStock(SimulateStockRequest(
        increment: increment,
        stockId: stockId,
      ));
    } catch (e) {
      showCustomAlertDialogFromHelper(context, e.toString());
    }
  }
}
