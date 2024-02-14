import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/analytics_profit_vs_price_graph_request.dart';
import '../models/analytics_profit_vs_price_graph_response.dart';
import '../models/profit_vs_price_analytics_csv_request.dart';
import '../models/profit_vs_price_analytics_csv_response.dart';

class AnalysisProfitVsPriceRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AnalyticsProfitVsPriceGraphResponse?> analyticsProfitVsPriceGraph(
      AnalyticsProfitVsPriceGraphRequest stockData) async {
    try {
      var _accessToken = await _generateToken;
      if (_accessToken.isNotEmpty) {
        var userId = await _getUserID;
        var payload = json.encode(stockData.toJson());
        Uri url = Uri.parse("$baseUrl$userId/stock/analytics/profit-vs-price");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: _accessToken
        });
        print("Analytics price vs stock value graph: ${response.body}");
        if (response.statusCode == 200) {
          var apiResponse = json.decode(response.body);
          if (apiResponse['status']) {
            return AnalyticsProfitVsPriceGraphResponse().fromJson(apiResponse);
          } else {
            return AnalyticsProfitVsPriceGraphResponse(
                data: [],
                msg: apiResponse['msg'],
                status: apiResponse['status']);
          }
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<ProfitVsPriceAnalyticsCsvResponse?> profitVsPriceAnalyticsCsv(
      ProfitVsPriceAnalyticsCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return ProfitVsPriceAnalyticsCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/stock/analytics/downloadCsv");

        var payload = jsonEncode(stockData.toJson());
        print("Profit vs price csv body: $payload");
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
          print("Profit vs price csv response: $apiResponse");
          return ProfitVsPriceAnalyticsCsvResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ProfitVsPriceAnalyticsCsvResponse(
          msg: e.toString(), status: false);
    }
    return null;
  }
}
