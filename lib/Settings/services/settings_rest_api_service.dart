import 'dart:convert';
import 'package:dozen_diamond/Settings/models/get_trading_mode_status_response.dart';
import 'package:dozen_diamond/Settings/models/switching_trading_mode_request.dart';
import 'package:dozen_diamond/Settings/models/switching_trading_mode_response.dart';

import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/get_multiple_ladder_support_response.dart';
import '../models/multiple_ladder_support_request.dart';
import '../models/multiple_ladder_support_response.dart';

class SettingRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<MultipleLadderSupportResponse?> multipleLadderSupport(
      MultipleLadderSupportRequest multipleLadderSupportRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/setting");
        var payload = json.encode(multipleLadderSupportRequest.toJson());
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return MultipleLadderSupportResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetMultipleLadderSupportResponse?> getMultipleLadderSupport() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/setting");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return GetMultipleLadderSupportResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetTradingModeStatusResponse> getTradingModeStatus() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url =
            Uri.parse("$baseUrl/$userId/settings/get-trading-mode-status");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("GetTradingModeStatus response is: ${response.body}");
        if (response.statusCode == 200) {
          return GetTradingModeStatusResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw "GetTradingModeStatus status code error: ${response.statusCode}";
        }
      }
    } catch (e) {
      throw "GetTradingStatusMode: Error in the catch block: $e";
    }
  }

  Future<SwitchingTradingModeResponse> switchingTradeMode(
      SwitchingTradingModeRequest switchingTradingModeRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var userId = await _getUserID;
        var url = Uri.parse("$baseUrl/$userId/settings/switch-trading-mode");
        var payload = json.encode(switchingTradingModeRequest.toJson());
        var response = await http.put(body: payload, url, headers: {
          'Content-Type': 'application/json',
          ApiConstant.authorizationHeaderKeyName: accessToken
        });
        if (response.statusCode == 200) {
          return (SwitchingTradingModeResponse()
              .fromJson(jsonDecode(response.body)));
        } else {
          throw "switchingTradingMode error in status code: ${response.statusCode}";
        }
      }
    } catch (e) {
      throw "switchinTradeMode error: $e";
    }
  }
}
