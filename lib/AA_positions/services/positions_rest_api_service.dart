import 'dart:convert';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/close_position_request.dart';
import '../models/close_position_response.dart';
import '../models/get_all_position_response.dart';
import '../models/user_position_download_csv_response.dart';

class PositionRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<GetAllPositionResponse?> getAllPosition() async {
    try {
      var accessToken = await authentication.generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await authentication.getUserID();
        Uri url = Uri.parse("$baseUrl$userId/position");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        }).timeout(
          ApiConstant.timeoutDuration,
          onTimeout: () {
            throw HttpApiException(
              errorCode: 408,
            );
          },
        );
        // http.Response response = http.Response('', 502);
        if (httpStatusChecker(response)) {
          return GetAllPositionResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<ClosePositionResponse> closePosition(
      ClosePositionRequest closePositon) async {
    try {
      var accessToken = await authentication.generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await authentication.getUserID();
        var payload = json.encode(closePositon.toJson());
        var url = Uri.parse("$baseUrl$userId/position/close");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        }).timeout(
          ApiConstant.timeoutDuration,
          onTimeout: () {
            throw HttpApiException(
              errorCode: 408,
            );
          },
        );
        ;
        if (httpStatusChecker(response)) {
          return ClosePositionResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<UserPositionDownloadCsvResponse?> userPositonDownloadCsv() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/position/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        }).timeout(
          ApiConstant.timeoutDuration,
          onTimeout: () {
            throw HttpApiException(
              errorCode: 408,
            );
          },
        );
        ;
        if (httpStatusChecker(response)) {
          return UserPositionDownloadCsvResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      throw e;
    }
  }
}
