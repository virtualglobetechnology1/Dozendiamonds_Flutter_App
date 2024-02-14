import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/analytics_unsettled_closest_buy_table_request.dart';
import '../models/analytics_unsettled_closest_buy_table_response.dart';
import '../models/unsettled_closest_buy_csv_request.dart';
import '../models/unsettled_closest_buy_csv_response.dart';

class AnalysisUnsettledClosestBuyRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AnalyticsUnsettledClosestBuyTableResponse?>
      analyticsUnsettledClosestBuyTable(
          AnalyticsUnsettledClosestBuyTableRequest stockData,
          bool recentSorting) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return AnalyticsUnsettledClosestBuyTableResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;

        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic/unsettled-buy?sort=closest");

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
          print("jajajajjaja");
          dynamic apiResponse = jsonDecode(response.body);
          return AnalyticsUnsettledClosestBuyTableResponse()
              .fromJson(apiResponse);
        } else {
          return AnalyticsUnsettledClosestBuyTableResponse(
              data: [], msg: "No data found", status: false);
        }
      }
    } catch (e) {
      return AnalyticsUnsettledClosestBuyTableResponse(
          msg: e.toString(), status: false);
    }
  }

  Future<UnsettledClosestBuyCsvResponse> unsettledClosestBuysCsvRequest(
      UnsettledClosestBuyCsvRequest stockName) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(stockName.toJson());
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic/unsettled-buy/downloadCSV?sort=closest");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        if (response.statusCode == 200) {
          return UnsettledClosestBuyCsvResponse()
              .fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return UnsettledClosestBuyCsvResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
