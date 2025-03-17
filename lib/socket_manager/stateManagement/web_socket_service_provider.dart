import 'dart:convert';
import 'package:dozen_diamond/authentication/services/authentication_rest_api_service.dart';
import 'package:dozen_diamond/generic_socket/models/genericSocketModel.dart';
import 'package:dozen_diamond/generic_socket/service/genericSocketService.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';
import 'package:dozen_diamond/global/functions/timeConverter.dart';
import 'package:dozen_diamond/socket_manager/model/ddstock_socket_data_response.dart';
import 'package:dozen_diamond/socket_manager/model/last_traded_price_response.dart';
import 'package:dozen_diamond/socket_manager/model/selected_stock_web_socket_response.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/io.dart';

import '../../global/models/http_api_exception.dart';
import '../model/latest_price_response.dart';
import '../model/test_socket_response.dart';
import '../services/socket_manager_rest_api_service.dart';
import 'dart:async';
import 'package:flutter/foundation.dart';

class WebSocketServiceProvider with ChangeNotifier {
  WebSocketServiceProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  // IOWebSocketChannel? _channel;
  WebSocketChannel? _channel;
  String _status = "Disconnected";

  String get status => _status;

  SelectedStockWebSocketResponse _selectedStockWebSocketData =
      SelectedStockWebSocketResponse();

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

  LastTradedPriceResponse _lastTradedPriceResponse = LastTradedPriceResponse();

  LastTradedPriceResponse get lastTradedPriceResponse =>
      _lastTradedPriceResponse;

  set lastTradedPriceResponse(LastTradedPriceResponse value) {
    _lastTradedPriceResponse = value;
    notifyListeners();
  }

  Map<dynamic, dynamic> _lastTradedPriceResponseMap = {};

  Map<dynamic, dynamic> get lastTradedPriceResponseMap =>
      _lastTradedPriceResponseMap;

  set lastTradedPriceResponseMap(Map<dynamic, dynamic> value) {
    _lastTradedPriceResponseMap = value;
    notifyListeners();
  }

  Map<dynamic, dynamic> _upDownStockPrice = {};

  Map<dynamic, dynamic> get upDownStockPrice => _upDownStockPrice;

  set upDownStockPrice(Map<dynamic, dynamic> value) {
    _upDownStockPrice = value;
    notifyListeners();
  }

  Map<dynamic, dynamic> _upDownStockPercentage = {};

  Map<dynamic, dynamic> get upDownStockPercentage => _upDownStockPercentage;

  set upDownStockPercentage(Map<dynamic, dynamic> value) {
    _upDownStockPercentage = value;
    notifyListeners();
  }

  DdStockSocketDataResponse _ddStockSocketDataResponse =
      DdStockSocketDataResponse();

  DdStockSocketDataResponse get ddStockSocketDataResponse =>
      _ddStockSocketDataResponse;

  set ddStockSocketDataResponse(DdStockSocketDataResponse value) {
    _ddStockSocketDataResponse = value;
    notifyListeners();
  }

  List<DdStock> _ddWatchlistStockList = [];

  List<DdStock> get ddWatchlistStockList => _ddWatchlistStockList;

  set ddWatchlistStockList(List<DdStock> value) {
    _ddWatchlistStockList = value;
    notifyListeners();
  }

  Map<int, String> _updatedAtList = {};

  Map<int, String> get updatedAtList => _updatedAtList;

  set updatedAtList(Map<int, String> value) {
    _updatedAtList = value;
    notifyListeners();
  }

  Future<int> get _getUserID => AuthenticationRestApiService().getUserID();
  bool _isBlocked = false;
  bool get isBlocked => _isBlocked;
  set isBlocked(bool value) {
    _isBlocked = value;
    notifyListeners();
  }

  List<String> _blockedMessage = [];
  List<String> get blockedMessage => _blockedMessage;
  set blockedMessage(List<String> value) {
    _blockedMessage = value;
    notifyListeners();
  }

  bool _showAnotherLoginButton = true;
  bool get showAnotherLoginButton => _showAnotherLoginButton;
  set showAnotherLoginButton(bool value) {
    _showAnotherLoginButton = value;
    notifyListeners();
  }

  String _iconBase64 = "";
  String get iconBase64 => _iconBase64;
  set iconBase64(String value) {
    _iconBase64 = value;
    notifyListeners();
  }

  StreamSubscription? _subscription;

  Future<void> connect() async {
    print("inside connect socket");
    String domain = ApiConstant.wsDomain;
    final userId = await _getUserID;
    AuthenticationRestApiService authentication = AuthenticationRestApiService();
    String token = await authentication.generateToken();
    // String url = "$domain/ddStockTable?userId=$userId";
    // String url = "$domain/wl/watchlist?userId=$userId";
    String url = "$domain/wl/watchlist?userId=5595";
    // url = url +"&token=$token";

    // token = 'eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9.eyJ0aW1lIjoiTW9uIE1hciAxNyAyMDI1IDA5OjIyOjUyIEdNVCswMDAwIChDb29yZGluYXRlZCBVbml2ZXJzYWwgVGltZSkiLCJpYXQiOjE3NDIyMDMzNzIsImV4cCI6MTc0MjIwNjM3Mn0.m8Ms9ipDy_s4rxa7TnUo5HT2Anh3PYkeUVAOlSoukKs_DOpbDm9SCxdz6-jnPYThe_3mJza3sfv14ijRnDqxJw';
    print(url);
    print(token);
    print("before callingss");
    // _channel = IOWebSocketChannel.connect(
    // _channel = WebSocketChannel.connect(
    //     Uri.parse(url),
    //     // url,
    //   headers: {
    //       "Authorization": "$token"
    //   },
    // );
    if(kIsWeb) {
      _channel = WebSocketChannel.connect(
        Uri.parse(url),
      );
    } else {
      // _channel = IOWebSocketChannel.connect(
      //   Uri.parse(url),
      //   // url,
      //   headers: {
      //     "Authorization": "$token"
      //   },
      // );
      _channel = WebSocketChannel.connect(
        Uri.parse(url),
      );
    }
    print("after cllingss");
    _status = "Connected";

    print("connected to the url ${url}");
    _subscription = _channel!.stream.listen((event) {
      // print("on listen socket");

      try {
        final decodedJson = jsonDecode(event) as Map<String, dynamic>;
        DdStockSocketDataResponse value =
            DdStockSocketDataResponse().fromJson(decodedJson);

        _ddStockSocketDataResponse = value;

        ddWatchlistStockList = _ddStockSocketDataResponse.ddStock ?? [];
        for (int i = 0; i < ddStockSocketDataResponse.ddStock!.length; i++) {
          _updatedAtList[ddStockSocketDataResponse.ddStock![i].tickerId ?? 0] =
              TimeConverter().convertToISTTime(
                  _ddStockSocketDataResponse.ddStock![i].updatedAt ?? "");
          _lastTradedPriceResponseMap[ddStockSocketDataResponse.ddStock![i]
              .tickerId] = _ddStockSocketDataResponse.ddStock![i].tickerPrice;

          upDownStockPrice[ddStockSocketDataResponse.ddStock![i].tickerId] =
              _ddStockSocketDataResponse.ddStock![i].upDownPrice;

          upDownStockPercentage[
                  ddStockSocketDataResponse.ddStock![i].tickerId] =
              _ddStockSocketDataResponse.ddStock![i].upDownPercentage;
        }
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

  void sendMessage(Map<String, dynamic> data) {
    if (_channel != null) {
      print("inside sendMessagge");
      // _channel!.sink.add(jsonEncode({'message': message}));
      String jsonData = jsonEncode(data);  // Convert Map to JSON String
      _channel!.sink.add(jsonData);
      print("Sent: $jsonData");
    }
  }

  Future<void> disconnect() async {
    _channel?.sink.close();
    _status = "Disconnected";
    notifyListeners();
  }

  void accountBlockage() async {
    try {
      var userId = await _getUserID;
      String domainWs = ApiConstant.wsDomain;
      var url = Uri.parse("$domainWs/generic?userId=$userId");

        _channel = IOWebSocketChannel.connect(url);
      // _channel = WebSocketChannel.connect(url);
      _channel!.stream.listen((event) {
        final decodedJson = jsonDecode(event) as Map<String, dynamic>;
        print("here is the event $event");
        GenericSocketResponse genericSocketResponse =
            GenericSocketResponse().fromJson(decodedJson);
        isBlocked = genericSocketResponse.isBlocked ?? false;
        blockedMessage = genericSocketResponse.message ?? [];
        showAnotherLoginButton =
            genericSocketResponse.showAnotherLoginButton ?? true;
        iconBase64 = genericSocketResponse.iconBase64 ?? "";
      });
    } catch (e) {
      throw e;
    }
  }

  void startFetching() async {
    if (_isActive) return;
    _isActive = true;
    connect();
    // accountBlockage();
    notifyListeners();
  }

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

      if (res.status!) {
        latestPriceData = res.data ?? [];

        for (int i = 0; i < latestPriceData.length; i++) {
          latestPriceMap[latestPriceData[i].tickerName ?? "temp"] =
              double.parse((latestPriceData[i].tickerPrice ?? 0.0).toString());
        }

        return true;
      } else {
        return false;
      }
    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);

      return false;
    }
  }
}
