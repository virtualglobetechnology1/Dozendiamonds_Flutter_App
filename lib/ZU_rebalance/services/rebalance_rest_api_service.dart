import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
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
      if (accessToken.isEmpty) {
        return null;
      } else {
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
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return GetRebalanceStockDraftResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<AddRebalanceStockResponse?> addRebalanceStockList(
      AddRebalanceStockRequest addRebalanceStockRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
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
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return AddRebalanceStockResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }
}
