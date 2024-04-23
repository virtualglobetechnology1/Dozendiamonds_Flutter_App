import 'dart:convert';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/close_trade_request.dart';
import '../models/close_trade_response.dart';
import '../models/get_all_executed_trade_list_response.dart';
import '../models/reduce_trade_request.dart';
import '../models/reduce_trade_response.dart';
import '../models/replicate_trade_request.dart';
import '../models/replicate_trade_response.dart';
import '../models/total_position_trade_action_request.dart';
import '../models/total_position_trade_action_response.dart';
import '../models/user_trade_download_csv_response.dart';

class TradesRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<GetAllExecutedTradeListResponse?> getAllExecutedTradeList() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/activity/trading");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetAllExecutedTradeListResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<TotalPositionTradeActionResponse> totalPositionTradeAction(
      TotalPositionTradeActionRequest totalPositionTradeAction) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(totalPositionTradeAction.toJson());
        var url = Uri.parse("$baseUrl$userId/trade/totalunit");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Total position after trade action: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return TotalPositionTradeActionResponse()
              .fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          dynamic apiResponse = jsonDecode(response.body);
          return TotalPositionTradeActionResponse(
            data: null,
            msg: apiResponse['msg'],
            status: apiResponse['status'],
          );
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CloseTradeResponse?> closeTradeById(
      CloseTradeRequest requestBody) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/trade/close-trade");
        var payload = json.encode(requestBody);
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return CloseTradeResponse().fromJson(apiResponse);
        } else if (response.statusCode == 400) {
          final apiResponse = json.decode(response.body);
          return CloseTradeResponse(status: false, msg: apiResponse["msg"]);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<ReduceTradeResponse> reduceTrade(
      ReduceTradeRequest reduceTradeRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(reduceTradeRequest.toJson());
        var url = Uri.parse("$baseUrl$userId/trade/reduce");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return ReduceTradeResponse().fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return ReduceTradeResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ReplicateTradeResponse> replicateTrade(
      ReplicateTradeRequest replicateTradeRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(replicateTradeRequest.toJson());
        var url = Uri.parse("$baseUrl$userId/trade/replicate");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return ReplicateTradeResponse().fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return ReplicateTradeResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserTradeDownloadCsvResponse?> userTradeDownloadCsv() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/activity/trading/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return UserTradeDownloadCsvResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      throw e;
    }
  }
}
