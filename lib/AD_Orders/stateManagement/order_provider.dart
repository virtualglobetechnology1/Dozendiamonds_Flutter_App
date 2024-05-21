import 'package:dozen_diamond/AD_Orders/models/get_all_stock_order_list_reponse.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';

import '../services/orders_rest_api_service.dart';

class OrderProvider extends ChangeNotifier {
  GetAllStockOrderListResponse? _orders;
  bool _isLoading = true;
  List<bool> _orderActionVisible = [];

  bool get isLoading => _isLoading;

  GetAllStockOrderListResponse? get orders => _orders;

  List<bool> get orderActionVisible => _orderActionVisible;

  Future<bool> fetchOrders() async {
    try {
      GetAllStockOrderListResponse? res =
          await OrdersRestApiService().getAllStockOrderList();
      ApiStateProvider().resetApiRetry();
      if (res?.status == true && res?.data != null) {
        _isLoading = false;
        _orders = res;
        defaultVisibilitySOfOrderBtns = res!.data!.length;
        notifyListeners();
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  set toggleOrderActionBtnVisibilityAtIndex(int i) {
    orderActionVisible[i] = !orderActionVisible[i];
    for (int j = 0; j < orderActionVisible.length; j++) {
      if (i != j) {
        orderActionVisible[j] = false;
      }
    }
    notifyListeners();
  }

  set defaultVisibilitySOfOrderBtns(int i) {
    _orderActionVisible.clear();
    for (int j = 0; j < i; j++) {
      _orderActionVisible.add(false);
    }
  }
}
