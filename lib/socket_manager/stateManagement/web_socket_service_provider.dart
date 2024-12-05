import 'dart:convert';
import 'package:dozen_diamond/socket_manager/model/selected_stock_web_socket_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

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

  void connect(String url) {
    print("inside connect socket");

    url = "ws://pxkjng5f-3000.inc1.devtunnels.ms/selected-stocks?userId=717";

    _channel = WebSocketChannel.connect(Uri.parse(url));
    _status = "Connected";
    notifyListeners();


    _channel!.stream.listen((event) {

      print("on listen socket");
      print(event.toString());
      // _messages.add(event);

      try {
        final decodedJson = jsonDecode(event) as Map<String, dynamic>;
        selectedStockWebSocketData = SelectedStockWebSocketResponse.fromJson(decodedJson);
        notifyListeners();
      } catch (e) {
        debugPrint("Error parsing WebSocket data: $e");
      }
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
