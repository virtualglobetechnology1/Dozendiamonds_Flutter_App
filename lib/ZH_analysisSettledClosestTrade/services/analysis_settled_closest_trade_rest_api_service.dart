import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../global/constants/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/functions/http_api_helpers.dart';
import '../../global/models/http_api_exception.dart';
import '../constants/dummy_analysis_settled_closest_trade_data.dart';
import '../models/settled_closest_trade_csv_request.dart';
import '../models/settled_closest_trade_csv_response.dart';
import '../models/settled_closest_trade_table_request.dart';
import '../models/settled_closest_trade_table_response.dart';

class AnalysisSettledClosestTradeRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<SettledClosestTradeTableResponse?> settledClosestTradeTable(
      SettledClosestTradeTableRequest stockData, bool recentSorting) async {
    try {
      var accessToken = await _generateToken;

      final userId = await _getUserID;

      var url = Uri.parse(
          "$baseUrl$userId/stock/analytic-table/settled-trade?sort=closest");

      var payload = jsonEncode(stockData.toJson());
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        },
      );

      if (httpStatusChecker(response)) {
        dynamic apiResponse = jsonDecode(response.body);
        return SettledClosestTradeTableResponse().fromJson(apiResponse);
      } else {
        if (kDebugMode || kIsWeb) {
          return DummyAnalysisSettledClosestTradeData()
              .settledClosestTradeTableDummy();
        } else {
          throw HttpApiException(errorCode: 404);
        }
      }
    } catch (e) {
      if (kDebugMode || kIsWeb) {
        return DummyAnalysisSettledClosestTradeData()
            .settledClosestTradeTableDummy();
      } else {
        throw e;
      }
    }
  }

  Future<SettledClosestTradeCsvResponse> settledClosestTradeCsvRequest(
      SettledClosestTradeCsvRequest stockName) async {
    try {
      var accessToken = await _generateToken;

      final userId = await _getUserID;
      var payload = json.encode(stockName.toJson());
      var url = Uri.parse(
          "$baseUrl$userId/stock/analytic-table/settled-trade/downloadCSV?sort=closest");
      var response = await http.post(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });

      if (httpStatusChecker(response)) {
        return SettledClosestTradeCsvResponse()
            .fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
