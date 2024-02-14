import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/account_detail_response.dart';
import '../models/add_funds_to_user_account_request.dart';
import '../models/add_funds_to_user_account_response.dart';
import '../models/total_cash_available_response.dart';

class FundsRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<TotalCashAvailableResponse> totalCashAvailable() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/useraccounttcavalue");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Total cash available: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return TotalCashAvailableResponse()
              .fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          dynamic apiResponse = jsonDecode(response.body);
          return TotalCashAvailableResponse(
            data: null,
            status: apiResponse['status'],
          );
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<AddFundsToUserAccountResponse?> addFundsToUserPaperAccount(
      AddFundsToUserAccountRequest requestBody) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/addfund/");
        var payload = json.encode(requestBody);
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        print("Add paper funds ${response.body}");

        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return AddFundsToUserAccountResponse().fromJson(apiResponse);
        } else if (response.statusCode == 400) {
          final apiResponse = json.decode(response.body);
          return AddFundsToUserAccountResponse(
              status: false, msg: apiResponse["msg"]);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<AccountDetailResponse?> accountDetails() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return AccountDetailResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/total-cash-active-ladders");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Account details: $apiResponse");
          return AccountDetailResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return AccountDetailResponse(msg: e.toString(), status: false);
    }
    return null;
  }
}
