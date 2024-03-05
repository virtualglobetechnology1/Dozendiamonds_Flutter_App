import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/services/socket_manager.dart';

class SocketProvider extends ChangeNotifier {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  Future<int> get _getUserID => authentication.getUserID();

  List<SectorStockSelectedModel> stockList = [];

  void updateSectorList(List<SectorStockSelectedModel> tempList) {
    stockList = tempList;
    notifyListeners();
  }

  void updateSelectedStock(int index, bool isStockSelected) {
    stockList[index].isSelected = isStockSelected;
    notifyListeners();
  }

  void removeFromList(int index) {
    stockList.removeAt(index);
    notifyListeners();
  }

  void clearList() {
    stockList.clear();
    notifyListeners();
  }

  Future<void> initSocket() async {
    try {
      IO.Socket socket = SocketManager().socket;
      print("stock realtime data ");
      // if (!socket.connected) {
      //   socket.connect();
      //   socket.onConnect((data) {});
      // }
      socket.emit(
        "tick",
      );

      // for (var i = 0; i < stockList.length; i++) {
      // socket.on(stockList[i].symSymbol, (stockData3) {
      //   try {
      //     stockList[i].percentVariation = "${stockData3["v"]["chp"]}";
      //     stockList[i].currentValue = "${stockData3["v"]["lp"]}";
      //     stockList[i].changeInValue = "${stockData3["v"]["ch"]}";
      //     notifyListeners();
      //   } catch (e) {
      //     print(e.toString());
      //   }
      // });
      // }
      socket.on('reconnect', (_) {
        print("stock realtime data ");
        print('Reconnected to the server');
      });
      socket.on('tick', (stockData) {
        try {
          print("stock realtime data $stockData");
          // stockList[i].percentVariation = "${stockData3["v"]["chp"]}";
          // stockList[i].currentValue = "${stockData3["v"]["lp"]}";
          // stockList[i].changeInValue = "${stockData3["v"]["ch"]}";
          // notifyListeners();
        } catch (e) {
          print(e.toString());
        }
      });
    } catch (e) {
      print("don3${e.toString()}");
    }
  }

  Future<void> emitStock() async {
    // try {
    //   List<String> symbolArrayList = [];
    //   for (var i = 0; i < stockList.length; i++) {
    //     symbolArrayList.add(
    //       stockList[i].symSymbol,
    //     );
    //   }
    //   socket.emit("subscribeStocks", json.encode(symbolArrayList));
    // } catch (e) {
    //   print("don1${e.toString()}");
    // }
  }

  Future<void> unsubscribeStock() async {
    // try {
    //   for (var i = 0; i < stockList.length; i++) {
    //     socket.emit("unsubscribeStocks",
    //         "${stockList[i].symExchange}:${stockList[i].symSecurityId}-${stockList[i].symGroup}");
    //   }
    // } catch (e) {
    //   print(e.toString());
    // }
  }
}
