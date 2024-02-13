import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../ZI_search/models/sector_stock_selected_model.dart';

class SelectedStockSocketProvider extends ChangeNotifier {
  List<SectorStockSelectedModel> bankingSectorStockSelectedList = [];
  // 10.0.2.2
  IO.Socket socket =
      // https://dduat.virtualglobetechnology.com
      // http://192.168.1.43:3000
      IO.io('https://dduat.virtualglobetechnology.com', <String, dynamic>{
    'transports': ['websocket'],
    'autoConnect': true
  });

  void updateSectorList(List<SectorStockSelectedModel> tempList) {
    bankingSectorStockSelectedList = tempList;
    notifyListeners();
  }

  void removeFromList(int index) {
    bankingSectorStockSelectedList.removeAt(index);
    notifyListeners();
  }

  void clearList() {
    bankingSectorStockSelectedList.clear();
    notifyListeners();
  }

  Future<void> initSocket() async {
    try {
      socket.connect();
      socket.onConnect((data) {
        print('Connect: ${socket.id}');
      });
      for (var i = 0; i < bankingSectorStockSelectedList.length; i++) {
        socket.on(bankingSectorStockSelectedList[i].symSymbol, (stockData3) {
          print(("hitman$stockData3").toString());
          try {
            bankingSectorStockSelectedList[i].percentVariation =
                "${stockData3["v"]["chp"]}";
            bankingSectorStockSelectedList[i].currentValue =
                "${stockData3["v"]["lp"]}";
            bankingSectorStockSelectedList[i].changeInValue =
                "${stockData3["v"]["ch"]}";
            notifyListeners();
          } catch (e) {
            print(e.toString());
          }
        });
      }
    } catch (e) {
      print("don3${e.toString()}");
    }
  }

  Future<void> emitStock() async {
    try {
      List<String> symbolArrayList = [];
      for (var i = 0; i < bankingSectorStockSelectedList.length; i++) {
        symbolArrayList.add(
          bankingSectorStockSelectedList[i].symSymbol,
        );
      }
      socket.emit("subscribeStocks", json.encode(symbolArrayList));
    } catch (e) {
      print("don1${e.toString()}");
    }
  }

  Future<void> unsubscribeStock() async {
    try {
      for (var i = 0; i < bankingSectorStockSelectedList.length; i++) {
        socket.emit("unsubscribeStocks",
            "${bankingSectorStockSelectedList[i].symExchange}:${bankingSectorStockSelectedList[i].symSecurityId}-${bankingSectorStockSelectedList[i].symGroup}");
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
