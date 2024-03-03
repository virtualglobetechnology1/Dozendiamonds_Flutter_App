import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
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
      if (accessToken.isEmpty) {
        return SettledClosestTradeTableResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;

        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic-table/settled/trade?sort=closest");

        var payload = jsonEncode(stockData.toJson());
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return SettledClosestTradeTableResponse().fromJson(apiResponse);
        } else {
          return SettledClosestTradeTableResponse(
              msg: "Something went wrong", status: false, data: []);
        }
      }
    } catch (e) {
      return SettledClosestTradeTableResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<SettledClosestTradeCsvResponse> settledClosestTradeCsvRequest(
      SettledClosestTradeCsvRequest stockName) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(stockName.toJson());
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic-table/settled-trade/downloadCSV?sort=closest");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Closest settled trade : ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return SettledClosestTradeCsvResponse()
              .fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return SettledClosestTradeCsvResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
