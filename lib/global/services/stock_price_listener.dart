import 'dart:convert';

import 'package:dozen_diamond/global/services/socket_manager.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter/material.dart';

import '../functions/num_formatting.dart';

class StockPriceListener extends ChangeNotifier {
  int? _stockSubscribedId;
  String? _subscribedStockPrice;
  int? get stockSubscribedId => _stockSubscribedId;
  String? get subscribedStockPrice => _subscribedStockPrice;

  set updateStockSubscribedId(int? stockId) {
    _stockSubscribedId = stockId;
  }

  void listenLtpOfStock() {
    print('pucnnn stockId $stockSubscribedId');
    final IO.Socket socket = SocketManager().socket;
    socket.emit(
      "tick",
    );
    socket.on('tick', (socketData) {
      print('pucnnn $socketData');
      int parsedId = int.parse(jsonDecode(socketData['sym_security_code']));
      print('pucnnn $parsedId');

      if (_stockSubscribedId == parsedId) {
        _subscribedStockPrice = amountToInrFormat(
            int.parse(socketData['stock_current_price']) / 100,
            decimalDigit: 2);
      }
      notifyListeners();
    });
  }
}
