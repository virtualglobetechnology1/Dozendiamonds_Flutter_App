import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/actual_vs_computed_alpha_csv_request.dart';
import '../models/actual_vs_computed_alpha_csv_response.dart';
import '../models/actual_vs_computed_alpha_request.dart';
import '../models/actual_vs_computed_alpha_response.dart';
import '../models/alpha_gain_analysis_request.dart';
import '../models/alpha_gain_analysis_response.dart';
import '../models/alpha_gain_csv_request.dart';
import '../models/alpha_gain_csv_response.dart';

class AnalysisAlphaRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AlphaGainAnalysisResponse?> alphaGainAnalysis(
      AlphaGainAnalysisRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return AlphaGainAnalysisResponse(
            msg: appModule.dataStrings.genericError, status: false, data: []);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/stock/analytics/alpha-gain");

        var payload = jsonEncode(stockData.toJson());
        print("alpha gain body: $payload");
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
          print("alpha gain response: $apiResponse");
          return AlphaGainAnalysisResponse().fromJson(apiResponse);
        } else {
          dynamic apiResponse = jsonDecode(response.body);
          return AlphaGainAnalysisResponse(
              msg: apiResponse['msg'] ?? appModule.dataStrings.genericError,
              status: false,
              data: []);
        }
      }
    } catch (e) {
      return AlphaGainAnalysisResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<ActualVscomputedAlphaResponse?> actualVsCalculatedAlpha(
      ActualVscomputedAlphaRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return ActualVscomputedAlphaResponse(
            msg: appModule.dataStrings.genericError, status: false, data: []);
      } else {
        final userId = await _getUserID;
        var url =
            Uri.parse("$baseUrl$userId/stock/analytics/actual-vs-compute");

        var payload = jsonEncode(stockData.toJson());
        print(" body: $payload");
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
          print("Actual vs computed alpha response: $apiResponse");
          return ActualVscomputedAlphaResponse().fromJson(apiResponse);
        } else {
          dynamic apiResponse = jsonDecode(response.body);
          return ActualVscomputedAlphaResponse(
              data: [],
              status: false,
              msg: apiResponse['msg'] ?? "Something went wrong");
        }
      }
    } catch (e) {
      return ActualVscomputedAlphaResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<ActualVsComputedAlphaCsvResponse?> actualVsComputedAlphaCsv(
      ActualVsComputedAlphaCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return ActualVsComputedAlphaCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytics/actual-vs-compute/downloadcsv");

        var payload = jsonEncode(stockData.toJson());
        print("Actual vs computed csv body: $payload");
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
          return ActualVsComputedAlphaCsvResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ActualVsComputedAlphaCsvResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<AlphaGainCsvResponse?> alphaGainCsv(
      AlphaGainCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return AlphaGainCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url =
            Uri.parse("$baseUrl$userId/stock/analytics/alpha-gain/downloadcsv");

        var payload = jsonEncode(stockData.toJson());
        print("Alpha gain csv body: $payload");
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
          print("Alpha gain csv response: $apiResponse");
          return AlphaGainCsvResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return AlphaGainCsvResponse(msg: e.toString(), status: false);
    }
    return null;
  }
}
