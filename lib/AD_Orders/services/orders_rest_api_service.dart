import 'dart:convert';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/close_order_request.dart';
import '../models/close_order_response.dart';
import '../models/get_all_stock_order_list_reponse.dart';
import '../models/user_order_download_csv_response.dart';

class OrdersRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<GetAllStockOrderListResponse?> getAllStockOrderList() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/ladder/openorder");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        if (httpStatusChecker(response)) {
          return GetAllStockOrderListResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw Exception(appModule.dataStrings.genericError);
        }
      }
    } catch (e) {
      throw e;
    }
  }

  Future<CloseOrderResponse> closeOrder(CloseOrderRequest closeOrder) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var payload = json.encode(closeOrder.toJson());
        var url = Uri.parse("$baseUrl$userId/ladder/openorder/close");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return CloseOrderResponse().fromJson(jsonDecode(response.body));
        } else {
          throw Exception(appModule.dataStrings.genericError);
        }
      }
    } catch (e) {
      throw e;
    }
  }

  Future<UserOrderDownloadCsvResponse?> userOrderDownloadCsv() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/ladder/openorder/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        if (httpStatusChecker(response)) {
          return UserOrderDownloadCsvResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw HttpApiException(errorCode: 404);
        }
      }
    } catch (e) {
      throw e;
    }
  }
}
