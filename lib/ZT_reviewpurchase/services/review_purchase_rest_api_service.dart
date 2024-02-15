import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/all_selected_stock_ladder_exist_response.dart';
import '../models/get_review_purchase_request.dart';
import '../models/get_review_purchase_response.dart';

class ReviewPurchaseRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AllSelectedStockLadderExistResponse?> allStockLadderExist() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return AllSelectedStockLadderExistResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder/isAllStockLadExist");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return AllSelectedStockLadderExistResponse().fromJson(apiResponse);
        } else {
          return AllSelectedStockLadderExistResponse(
              isAllSelectedStockLadExist: false,
              msg: "something went wrong",
              status: false);
        }
      }
    } catch (e) {
      return AllSelectedStockLadderExistResponse(
          msg: e.toString(), status: false);
    }
  }

  Future<GetReviewPurchaseResponse?> getReviewPurchase(
      GetReviewPurchaseRequest getReviewPurchaseRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/reviewPurchaseStock");
        var payload = json.encode(getReviewPurchaseRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        return GetReviewPurchaseResponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }
}
