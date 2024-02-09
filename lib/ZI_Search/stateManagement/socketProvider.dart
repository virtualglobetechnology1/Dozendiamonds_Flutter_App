import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../ZI_search/models/sector_stock_selected_model.dart';

class SocketProvider extends ChangeNotifier {
  List<SectorStockSelectedModel> bankingSectorStockSelectedList = [];
  IO.Socket socket =
      IO.io('https://dduat.virtualglobetechnology.com', <String, dynamic>{
    'transports': ['websocket'],
    'autoConnect': true
  });

  void updateSectorList(List<SectorStockSelectedModel> tempList) {
    bankingSectorStockSelectedList = tempList;
    notifyListeners();
  }

  void updateSelectedStock(int index, bool isStockSelected) {
    bankingSectorStockSelectedList[index].isSelected = isStockSelected;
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
      socket.onConnect((data) {});
      for (var i = 0; i < bankingSectorStockSelectedList.length; i++) {
        socket.on(bankingSectorStockSelectedList[i].symSymbol, (stockData3) {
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
