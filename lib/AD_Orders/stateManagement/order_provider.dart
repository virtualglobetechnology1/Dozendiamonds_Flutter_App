import 'package:dozen_diamond/AD_Orders/models/partial_order_generation_request.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';

import '../models/get_all_open_order_list_response.dart';
import '../services/orders_rest_api_service.dart';

class OrderProvider extends ChangeNotifier {
  GetAllOpenOrderListResponse? _orders;
  PartialOrderGenerationRequest? _partialOrderGenerationRequest;
  bool _isLoading = true;
  List<bool> _orderActionVisible = [];

  bool get isLoading => _isLoading;

  GetAllOpenOrderListResponse? get orders => _orders;

  PartialOrderGenerationRequest? get partialOrderGenerationRequest =>
      _partialOrderGenerationRequest;

  List<bool> get orderActionVisible => _orderActionVisible;

  Future<bool> fetchOrders(CurrencyConstants currencyConstantsProvider) async {
    try {
      GetAllOpenOrderListResponse? res = await OrdersRestApiService()
          .getAllStockOrderList(currencyConstantsProvider);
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

  Future<void> calculatePartialBuySell(
      String type, int i, CurrencyConstants currencyConstantsProvider, double stepSize) async {
    double currentPrice = _orders!.data?[i].currentPrice ?? 0.0;

    if (type == "Sell") {
      await _calculateSell(i, currentPrice, stepSize);
    } else {
      await _calculateBuy(i, currentPrice, stepSize);
    }

    await fetchOrders(currencyConstantsProvider);
    notifyListeners();
  }

  Future<void> _calculateSell(int i, double currentPrice, double stepSize) async {
    int sellQty = _orders!.data?[i].orderUnits ?? 0;
    double sellStepSize = stepSize; //_parseToDouble(_orders!.data?[i].opoSellStepSize);
    double sellEntryPrice = _orders!.data?[i].orderOpenPrice ?? 0.0;
    double lastTradeExecutedPrice = sellEntryPrice - sellStepSize;
    if (currentPrice > lastTradeExecutedPrice) {}
    await _calculateSplitOrder(i, sellEntryPrice, sellQty, sellStepSize,
        currentPrice, lastTradeExecutedPrice);
  }

  Future<void> _calculateBuy(int i, double currentPrice, double stepSize) async {
    int buyQty = _orders!.data?[i].orderUnits ?? 0;
    double buyStepSize = stepSize; //_parseToDouble(_orders!.data?[i].opoBuyStepSize);
    double buyEntryPrice = _orders!.data?[i].orderOpenPrice ?? 0.0;
    double lastTradeExecutedPrice = buyEntryPrice + buyStepSize;
    if (currentPrice < lastTradeExecutedPrice) {}
    await _calculateSplitOrder(i, buyEntryPrice, buyQty, buyStepSize,
        currentPrice, lastTradeExecutedPrice);
  }

  Future<void> _calculateSplitOrder(
      int i,
      double entryPrice,
      int qty,
      double stepSize,
      double currentPrice,
      double lastTradeExecutedPrice) async {
    bool forSellOrder = (currentPrice > lastTradeExecutedPrice);
    String orderType = forSellOrder ? "intervention-sell" : "intervention-buy";
    double difference = forSellOrder
        ? currentPrice - lastTradeExecutedPrice
        : lastTradeExecutedPrice - currentPrice;

    int orderId = forSellOrder
        ? (_orders!.data![i].orderId ?? 0)
        : (_orders!.data![i].orderId ?? 0);

    int splitOrderUnits1 = ((difference / stepSize) * qty).floor();
    int splitOrderUnits2 = qty - splitOrderUnits1;

    List<String> afterOrderCashGain = [
      (splitOrderUnits1 * currentPrice).toStringAsFixed(2),
      (splitOrderUnits2 * entryPrice).toStringAsFixed(2)
    ];

    List<String> orderRemainingCash = [''];

    // List<String> orderRemainingCash = forSellOrder
    //     ? [
    //         (double.tryParse(_orders!.data![i].opoSellRemainingCash ?? '0') ??
    //                 0.0 + (double.tryParse(afterOrderCashGain[0]) ?? 0.0))
    //             .toStringAsFixed(2),
    //         (double.tryParse(_orders!.data![i].opoSellRemainingCash ?? '0') ??
    //                 0.0 + (double.tryParse(afterOrderCashGain[1]) ?? 0.0))
    //             .toStringAsFixed(2),
    //       ]
    //     : [
    //         (double.tryParse(_orders!.data![i].opoBuyRemainingCash ?? '0') ??
    //                 0.0 + (double.tryParse(afterOrderCashGain[0]) ?? 0.0))
    //             .toStringAsFixed(2),
    //         (double.tryParse(_orders!.data![i].opoBuyRemainingCash ?? '0') ??
    //                 0.0 + (double.tryParse(afterOrderCashGain[1]) ?? 0.0))
    //             .toStringAsFixed(2),
    //       ];
    _partialOrderGenerationRequest = PartialOrderGenerationRequest(
        orderId: orderId,
        ladId: _orders!.data![i].orderLadderId,
        // securityCode: int.tryParse(_orders!.data![i].securityCode ?? ''),
        orderType: orderType,
        orderStockName: forSellOrder
            ? _orders!.data![i].orderStockName
            : _orders!.data![i].orderStockName,
        orderLadderName: forSellOrder
            ? _orders!.data![i].orderLadName
            : _orders!.data![i].orderLadName,
        orderDefQty: forSellOrder
            ? _orders!.data![i].orderUnits
            : _orders!.data![i].orderUnits,
        orderStepSize: forSellOrder
            ? stepSize.toString() // _orders!.data![i].opoSellStepSize
            : stepSize.toString(), // _orders!.data![i].opoBuyStepSize,
        orderUnits: [splitOrderUnits1.toString(), splitOrderUnits2.toString()],
        orderEntry: [currentPrice.toString(), entryPrice.toString()],
        orderRemainingCash: orderRemainingCash,
        afterOrderCashGain: afterOrderCashGain);
    await OrdersRestApiService()
        .partialOrderGeneration(_partialOrderGenerationRequest!);
    print(
        "here is your split order units 1 $splitOrderUnits1 and split order units 2 $splitOrderUnits2 ");
  }

  double _parseToDouble(String? value) {
    return double.tryParse(value ?? '') ?? 0.0;
  }
}
