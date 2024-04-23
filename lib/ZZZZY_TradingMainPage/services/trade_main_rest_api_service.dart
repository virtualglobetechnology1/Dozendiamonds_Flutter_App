import 'dart:convert';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/inactive_all_ladder_response.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/models/is_any_ladder_active_response.dart';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';

import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/activate_all_ladder_response.dart';
import '../models/active_ladder_list_response.dart';
import '../models/activity_csv_response.dart';
import '../models/get_start_trading_response.dart';
import '../models/start_trading_request.dart';
import '../models/start_trading_response.dart';

class TradeMainRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<ActiveLadderListResponse?> activeLadderList() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return ActiveLadderListResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder/active-list");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return ActiveLadderListResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ActiveLadderListResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<GetStartTradingResponse?> getTradingStatus() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/activity/status");
        // var response = await http.get(url, headers: {
        //   "Content-Type": "application/json",
        //   ApiConstant.authorizationHeaderKeyName: accessToken,
        // });
        http.Response response = http.Response('', 408);
        if (httpStatusChecker(response)) {
          return GetStartTradingResponse().fromJson(json.decode(response.body));
        } else {
          throw HttpApiException(errorCode: 404);
        }
      }
    } catch (e) {
      throw e;
    }
  }

  Future<ActivateAllLadderResponse?> activateAllLadder() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladders/activate-all");

        var response = await http.put(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return ActivateAllLadderResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          return ActivateAllLadderResponse(
              msg: "Something went wrong", status: false);
        }
      }
    } catch (e) {
      return ActivateAllLadderResponse(
          msg: "Something went wrong", status: false);
    }
  }

  Future<ActivityCsvResponse?> activityDownloadCsv() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/activity/csv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return ActivityCsvResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<StartTradingResponse?> startTrading(
      StartTradingRequest startTradingRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(startTradingRequest.toJson());
        var url = Uri.parse("$baseUrl$userId/activity/trading");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return StartTradingResponse().fromJson(jsonDecode(response.body));
        } else {
          throw HttpApiException(errorCode: 404);
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<IsAnyLadderActiveResponse?> isAnyLadderActive() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var userId = await _getUserID;
        var url = Uri.parse('$baseUrl2$userId/ladders/is-any-ladder-active');
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("isAnyLadderActive response: ${response.body}");
        if (response.statusCode == 200) {
          return IsAnyLadderActiveResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw "isAnyLadderActive status code is wrong ${response.statusCode}";
        }
      }
    } catch (e) {
      throw "isAnyLadderActive $e";
    }
  }

  Future<InActiveAllLadderResponse> deactiveAllLadder() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var userId = await _getUserID;
        var url = Uri.parse('$baseUrl2$userId/ladders/inactive-all');
        var response = await http.put(url, headers: {
          "content-type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken
        });
        print("deActiveAllLadder response is ${response.body}");
        if (response.statusCode == 200) {
          return InActiveAllLadderResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw "deActiveAllLadders error is status Code ${response.statusCode}";
        }
      }
    } catch (e) {
      throw ("deactiveAllLadder error in catch block $e");
    }
  }
}
