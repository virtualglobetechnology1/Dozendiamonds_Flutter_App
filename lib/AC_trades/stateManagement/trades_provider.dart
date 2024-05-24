import 'package:dozen_diamond/AC_trades/models/get_all_executed_trade_list_response.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';

import '../services/trades_rest_api_service.dart';

class TradesProvider extends ChangeNotifier {
  GetAllExecutedTradeListResponse? _trades;
  bool _isLoading = true;
  List<bool> _tradeActionVisible = [];

  bool get isLoading => _isLoading;
  List<bool> get tradeActionVisible => _tradeActionVisible;
  GetAllExecutedTradeListResponse? get trades => _trades;

  set defaultVisibilitySOfTradesBtns(int i) {
    _tradeActionVisible.clear();
    for (int j = 0; j < i; j++) {
      _tradeActionVisible.add(false);
    }
  }

  set toggleTradeActionBtnVisibilityAtIndex(int i) {
    _tradeActionVisible[i] = !_tradeActionVisible[i];
    for (int j = 0; j < _tradeActionVisible.length; j++) {
      if (i != j) {
        _tradeActionVisible[j] = false;
      }
    }

    notifyListeners();
  }

  Future<bool> fetchTrades() async {
    try {
      GetAllExecutedTradeListResponse? res =
          await TradesRestApiService().getAllExecutedTradeList();
      ApiStateProvider().resetApiRetry();
      if (res?.status == true && res?.data != null) {
        _isLoading = false;
        _trades = res;
        defaultVisibilitySOfTradesBtns = res!.data!.length;
        notifyListeners();
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
