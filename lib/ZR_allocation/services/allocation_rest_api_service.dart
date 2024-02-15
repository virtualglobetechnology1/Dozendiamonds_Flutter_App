import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/get_stocks_allocated_amount_request.dart';
import '../models/get_stocks_allocated_amount_response.dart';
import '../models/get_user_remaining_amount_request.dart';
import '../models/get_user_remaining_amount_response.dart';
import '../models/update_stock_allocated_amount_request.dart';
import '../models/update_stock_allocated_amount_response.dart';

class AllocationRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<GetUserRemainingAmountResponse?> getUserRemainingAmount(
      GetUserRemainingAmountRequest getUserRemainingAmountRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl1}getUserRemainingAmount/");
        var payload =
            json.encode({"reg_id": getUserRemainingAmountRequest.regId});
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
          return GetUserRemainingAmountResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<GetStocksAllocatedAmountResponse?> getStocksAllocatedAmountList(
      GetStocksAllocatedAmountRequest getStocksAllocatedAmountRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl}getAmountAllocationStock/");
        var payload =
            json.encode({"reg_id": getStocksAllocatedAmountRequest.regId});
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
          return GetStocksAllocatedAmountResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<UpdateStockAllocatedAmountResponse> updateStockAllocatedAmount(
      UpdateStockAllocatedAmountRequest stockData) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(stockData.toJson());
        var url = Uri.parse("$baseUrl$userId/updateStockAllowcatedAmount");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Update stock allocated amount : $payload \n body: ${response.body}");
        if (response.statusCode == 200) {
          return UpdateStockAllocatedAmountResponse()
              .fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return UpdateStockAllocatedAmountResponse(
              message: "Something went wrong", status: false);
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
