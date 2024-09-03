import 'dart:convert';
import 'package:dozen_diamond/authentication/services/authentication_rest_api_service.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';
import 'package:dozen_diamond/global/constants/app_modules.dart';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:http/http.dart' as http;

import '../models/add_rebalance_stock_request.dart';
import '../models/add_rebalance_stock_response.dart';
import '../models/get_rebalance_stock_draft.dart';
import '../models/get_rebalance_stock_draft_request.dart';

class RebalanceRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();

  Future<GetRebalanceStockDraftResponse?> getRebalanceStocksDraftList(
      GetRebalanceStockDraftRequest getRebalanceStockDraftRequest) async {
    try {
      var accessToken = await _generateToken;

      var url = Uri.parse("${baseUrl}getRebalanceStockDraft/");
      var payload =
          json.encode({"reg_id": getRebalanceStockDraftRequest.regId});
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        },
      );
      if (httpStatusChecker(response)) {
        final apiResponse = json.decode(response.body);
        return GetRebalanceStockDraftResponse().fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<AddRebalanceStockResponse?> addRebalanceStockList(
      AddRebalanceStockRequest addRebalanceStockRequest) async {
    try {
      var accessToken = await _generateToken;

      var url = Uri.parse("${baseUrl}addRebalanceStockDraft/");
      var payload = json.encode({
        "reg_id": addRebalanceStockRequest.regId,
        "rebalanceFrequency": addRebalanceStockRequest.rebalanceFrequency,
      });
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        },
      );
      if (httpStatusChecker(response)) {
        final apiResponse = json.decode(response.body);
        return AddRebalanceStockResponse().fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw HttpApiException(errorCode: 404);
    }
  }
}
