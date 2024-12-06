import 'dart:convert';
import 'package:dozen_diamond/socket_manager/model/selected_stock_web_socket_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../model/test_socket_response.dart';

class WebSocketServiceProvider with ChangeNotifier {
  WebSocketServiceProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  WebSocketChannel? _channel;
  String _status = "Disconnected";
  // final List<String> _messages = [];

  String get status => _status;
  // List<String> get messages => List.unmodifiable(_messages);

  SelectedStockWebSocketResponse _selectedStockWebSocketData = SelectedStockWebSocketResponse();

  SelectedStockWebSocketResponse get selectedStockWebSocketData =>
      _selectedStockWebSocketData;

  set selectedStockWebSocketData(SelectedStockWebSocketResponse value) {
    _selectedStockWebSocketData = value;
    notifyListeners();
  }

  List<TestWebSocketData> _testWebSocketData = [];

  List<TestWebSocketData> get testWebSocketData => _testWebSocketData;

  set testWebSocketData(List<TestWebSocketData> value) {
    _testWebSocketData = value;
    notifyListeners();
  }

  void connect() {
    print("inside connect socket");

    // url = "ws://pxkjng5f-3000.inc1.devtunnels.ms/selected-stocks?userId=717";
    // url = "wss://ws.finnhub.io/stock/market-status?exchange=US&token='ct996a9r01qt3llhmkk0ct996a9r01qt3llhmkkg'";
    String url = "wss://ws.finnhub.io?token=ct996a9r01qt3llhmkk0ct996a9r01qt3llhmkkg";

    _channel = WebSocketChannel.connect(Uri.parse(url));
    _status = "Connected";

    // Connection opened -> Subscribe
    _channel!.sink.add(jsonEncode({'type': 'subscribe', 'symbol': 'AAPL'}));
    _channel!.sink.add(jsonEncode({'type': 'subscribe', 'symbol': 'BINANCE:BTCUSDT'}));
    _channel!.sink.add(jsonEncode({'type': 'subscribe', 'symbol': 'IC MARKETS:1'}));


    _channel!.stream.listen((event) {

      print("on listen socket");
      print(event.toString());

      // _channel.send(JSON.stringify({'type':'subscribe', 'symbol': 'AAPL'}))
      // _messages.add(event);

      try {
        final decodedJson = jsonDecode(event) as Map<String, dynamic>;
        TestSocketResponse value = TestSocketResponse.fromJson(decodedJson);

        testWebSocketData.clear();
        if(value.data != null) {
          for(int i=0; i<value.data!.length; i++){
            testWebSocketData.add(value.data![i]);
          }
        }


        notifyListeners();
      } catch (e) {
        debugPrint("Error parsing WebSocket data: $e");
      }

      // try {
      //   final decodedJson = jsonDecode(event) as Map<String, dynamic>;
      //   selectedStockWebSocketData = SelectedStockWebSocketResponse.fromJson(decodedJson);
      //   notifyListeners();
      // } catch (e) {
      //   debugPrint("Error parsing WebSocket data: $e");
      // }
      notifyListeners();
    }, onDone: () {
      print("on done call socket");
      _status = "Disconnected";
      notifyListeners();
    }, onError: (error) {
      print("on error socket");
      print(error.toString());
      _status = "Error: $error";
      notifyListeners();
    });
  }

  void sendMessage(String message) {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode({'message': message}));
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _status = "Disconnected";
    notifyListeners();
  }
}
