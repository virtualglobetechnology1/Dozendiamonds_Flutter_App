import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/trade_analytics_stocks_response.dart';

class AnalyticsRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<TradeAnalyticsStocksResponse?> tradeAnalyticStockList() async {
    try {
      var _accessToken = await _generateToken;
      if (_accessToken.isEmpty) {
        return null;
      } else {
        var userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/analytics");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: _accessToken
        });
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return TradeAnalyticsStocksResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
