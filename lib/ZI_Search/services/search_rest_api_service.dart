import 'dart:convert';
import 'package:dozen_diamond/ZI_Search/models/get_bse_stock_name_by_sector_request.dart';
import 'package:dozen_diamond/createLadder/models/reset_creation_stock_list.dart';
import 'package:dozen_diamond/global/functions/http_api_helpers.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';

import '../../global/constants/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/add_stocks_to_selected_stock_list_response.dart';
import '../models/add_stocks_to_selected_stock_list_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_searching_stocks_by_name_response.dart';
import '../models/get_sector_wise_stock_list_response.dart';
import '../models/get_stock_name_list_request.dart';
import '../models/get_stock_name_list_response.dart';
import '../models/selected_stock_list_request.dart';
import '../models/selected_stock_list_respone.dart';

class SearchRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl1_v2 = ApiConstant.baseUrl1_v2;
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AddStocksToSelectedStockListResponse?> addStockToSelectedStockList(
      AddStocksToSelectedStockListRequest
          addStocksToSelectedStockListRequest) async {
    try {
      var accessToken = await _generateToken;

      var userId = await _getUserID;
      var url = Uri.parse("$baseUrl1_v2$userId/selected-stock/add");
      var payload = json.encode({
        "reg_id": addStocksToSelectedStockListRequest.regId,
        "stockList": addStocksToSelectedStockListRequest.stockList,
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
        return AddStocksToSelectedStockListResponse().fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<SelectedStockListResponse?> getSelectedStockList(
      SelectedStockListRequest selectedStockListRequest) async {
    try {
      var accessToken = await _generateToken;

      final userId = await _getUserID;
      var url = Uri.parse("$baseUrl1_v2$userId/selected-stock/fetch/");
      var payload = json.encode({"reg_id": selectedStockListRequest.regId});
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        },
      );
      if (httpStatusChecker(response)) {
        dynamic apiResponse = json.decode(response.body);

        return SelectedStockListResponse.fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<DeleteUserStocksDraftResponse?> deleteUserStocksDraftList(
      DeleteUserStocksDraftRequest deleteUserStocksDraftRequest) async {
    try {
      var accessToken = await _generateToken;

      var userId = await _getUserID;
      var url = Uri.parse("$baseUrl1_v2$userId/selected-stock/remove");
      var payload = json.encode({
        "reg_id": deleteUserStocksDraftRequest.regId,
        "stockList": deleteUserStocksDraftRequest.stockList,
        "forceDelete": deleteUserStocksDraftRequest.forceDelete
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
        return DeleteUserStocksDraftResponse().fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<GetSearchingStocksByNameResponse?> getSearchingStocksByName(
      GetSearchingStocksByNameRequest getSearchingStocksByNameRequest) async {
    try {
      var accessToken = await _generateToken;

      final String urlString =
          "${baseUrl1}name?stockName=${Uri.encodeQueryComponent(getSearchingStocksByNameRequest.stockName)}&pageNumber=${getSearchingStocksByNameRequest.pageNumber}";
      var url = Uri.parse(urlString);

      var response = await http.get(url, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      if (httpStatusChecker(response)) {
        return GetSearchingStocksByNameResponse()
            .fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<List<GetStockNameListResponse>?> getStockNameList(
      GetStockNameListRequest getStockNameListRequest) async {
    try {
      var accessToken = await _generateToken;

      var url = Uri.parse("${baseUrl1}getbsestocksnamebysector/");
      var payload = json.encode({
        "sector": getStockNameListRequest.sector,
        "page_number": getStockNameListRequest.pageNumber,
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
        final List<GetStockNameListResponse> sectorList = [];
        List apiResponse = json.decode(response.body);
        for (var i = 0; i < apiResponse.length; i++) {
          sectorList.add(GetStockNameListResponse(
            symExchange: apiResponse[i]["sym_exchange"],
            symGroup: apiResponse[i]["sym_group"],
            symId: apiResponse[i]["sym_id"],
            symIssuerName: apiResponse[i]["sym_issuer_name"],
            symSectorName: apiResponse[i]["sym_sector_name"],
            symSecurityId: apiResponse[i]["sym_security_id"],
            symSecurityName: apiResponse[i]["sym_security_name"],
            symSymbol: apiResponse[i]["sym_symbol"],
          ));
        }
        return sectorList;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<List<GetSectorWiseStockListResponse>?> getSectorWiseStockList() async {
    try {
      var accessToken = await _generateToken;

      var url = Uri.parse("${baseUrl1}getbsesectorlist/");
      var response = await http.get(
        url,
        headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        },
      );
      if (httpStatusChecker(response)) {
        final List<GetSectorWiseStockListResponse> sectorList = [];
        List apiResponse = json.decode(response.body);
        for (var i = 0; i < apiResponse.length; i++) {
          sectorList
              .add(GetSectorWiseStockListResponse().fromJson(apiResponse[i]));
        }
        return sectorList;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<ResetCreationStockList> resetCreationStockList() async {
    try {
      var accessToken = await _generateToken;

      final userId = await _getUserID;
      var url = Uri.parse("$baseUrl$userId/ladder-creation-all-stock/reset");
      var response = await http.put(url, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      if (httpStatusChecker(response)) {
        return ResetCreationStockList().fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<GetSearchingStocksByNameResponse?> getBseStockNameBySector(
      GetBseStockNameBySectorRequest getBseStockNameBySectorRequest) async {
    try {
      var accessToken = await _generateToken;

      var url = Uri.parse('$baseUrl1/getbsestocksnamebysector');
      var payload = json.encode(getBseStockNameBySectorRequest);
      var response = await http.post(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      if (httpStatusChecker(response)) {
        return GetSearchingStocksByNameResponse()
            .fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
