import 'dart:convert';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../global/constants/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/functions/http_api_helpers.dart';
import '../../global/models/http_api_exception.dart';
import '../constants/dummy_analysis_data.dart';
import '../models/trade_analytics_stocks_response.dart';

class AnalyticsRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl_v2 = ApiConstant.baseUrl_v2;
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<TradeAnalyticsStocksResponse?> tradeAnalyticStockList() async {
    try {
      var _accessToken = await _generateToken;
      if (_accessToken.isEmpty) {
        throw HttpApiException(errorCode: 404);
      } else {
        var userId = await _getUserID;
        var url =
            Uri.parse("http://localhost:3000/api/v1/user/$userId/analytics");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: _accessToken
        });
        print("response body is here ${response.body}");
        if (httpStatusChecker(response)) {
          final apiResponse = json.decode(response.body);
          return TradeAnalyticsStocksResponse().fromJson(apiResponse);
        } else {
          if (kDebugMode || kIsWeb) {
            return DummyAnalysisData().tradeAnalyticStockListDummy();
          } else {
            throw HttpApiException(errorCode: 404);
          }
        }
      }
    } catch (e) {
      if (kDebugMode || kIsWeb) {
        return DummyAnalysisData().tradeAnalyticStockListDummy();
      } else {
        throw e;
      }
    }
  }
}
