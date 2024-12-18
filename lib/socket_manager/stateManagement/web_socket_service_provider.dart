import 'dart:convert';
import 'package:dozen_diamond/socket_manager/model/selected_stock_web_socket_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../global/models/http_api_exception.dart';
import '../model/latest_price_response.dart';
import '../model/test_socket_response.dart';
import '../services/socket_manager_rest_api_service.dart';
import 'dart:async';
import 'package:flutter/foundation.dart';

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

  List<LatestPriceData> _latestPriceData = [];

  List<LatestPriceData> get latestPriceData => _latestPriceData;

  set latestPriceData(List<LatestPriceData> value) {
    _latestPriceData = value;
    notifyListeners();
  }

  Map<String, dynamic> _latestPriceMap = {};

  Map<String, dynamic> get latestPriceMap => _latestPriceMap;

  set latestPriceMap(Map<String, dynamic> value) {
    _latestPriceMap = value;
    notifyListeners();
  }

  Timer? _timer;
  bool _isActive = false;

  bool get isActive => _isActive;

  set isActive(bool value) {
    _isActive = value;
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

  // Start the timer
  void startFetching() {
    if (_isActive) return;
    _isActive = true;

    getLatestPrice();
    _timer = Timer.periodic(Duration(seconds: 15), (_) {
      getLatestPrice();
    });

    notifyListeners();
  }

  // Stop the timer
  void stopFetching() {
    _isActive = false;
    _timer?.cancel();
    notifyListeners();
  }

  Future<bool> getLatestPrice() async {
    print("inside getLatestPrice");
    try {

      LatestPriceResponse? res =
      await SocketManagerRestApiService().getLatestPrice();

      // if(res.message!.toLowerCase() == "SocketManagerRestApiService") {
      if(res.status!) {
        latestPriceData = res.data ?? [];

        for(int i=0; i<latestPriceData.length; i++) {

          latestPriceMap[latestPriceData[i].tickerName ?? "temp"] = double.parse((latestPriceData[i].tickerPrice ?? 0.0).toString());
        }
        // Fluttertoast.showToast(msg: res.message ?? "");
        return true;
      } else {
        return false;
      }

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      // Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }
}
