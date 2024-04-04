import 'dart:convert';
import 'package:dozen_diamond/ZI_Search/models/get_bse_stock_name_by_sector_request.dart';
import 'package:dozen_diamond/createLadder/models/reset_creation_stock_list.dart';

import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/add_user_stocks_draft_Response.dart';
import '../models/add_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_searching_stocks_by_name_response.dart';
import '../models/get_sector_wise_stock_list_response.dart';
import '../models/get_stock_name_list_request.dart';
import '../models/get_stock_name_list_response.dart';
import '../models/get_user_stock_draft_request.dart';
import '../models/get_user_stock_draft_response.dart';

class SearchRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<AddUserStocksDraftResponse?> addUserStocksDraftList(
      AddUserStocksDraftRequest addUserStocksDraftRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl}addUserStocksDraft/");
        var payload = json.encode({
          "reg_id": addUserStocksDraftRequest.regId,
          "stockList": addUserStocksDraftRequest.stockList,
        });
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        final apiResponse = json.decode(response.body);
        return AddUserStocksDraftResponse().fromJson(apiResponse);
      }
    } catch (e) {
      return null;
    }
  }

  Future<List<GetUserStockDraftResponse>?> getUserStocksDraftList(
      GetUserStockDraftRequest getUserStockDraftRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return [];
      } else {
        var url = Uri.parse("${baseUrl}getUserStocksDraft/");
        var payload = json.encode({"reg_id": getUserStockDraftRequest.regId});
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        if (response.statusCode == 200) {
          final List<GetUserStockDraftResponse> userStocksDraftList = [];
          List apiResponse = json.decode(response.body);
          for (var i = 0; i < apiResponse.length; i++) {
            userStocksDraftList
                .add(GetUserStockDraftResponse().fromJson(apiResponse[i]));
          }
          return userStocksDraftList;
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<DeleteUserStocksDraftResponse?> deleteUserStocksDraftList(
      DeleteUserStocksDraftRequest deleteUserStocksDraftRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl}deleteUserStocksDraft/");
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
        print("deleteUserStockDraftList response ${response.body}");
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return DeleteUserStocksDraftResponse().fromJson(apiResponse);
        } else if (response.statusCode == 400) {
          final apiResponse = json.decode(response.body);
          return DeleteUserStocksDraftResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<GetSearchingStocksByNameResponse?> getSearchingStocksByName(
      GetSearchingStocksByNameRequest getSearchingStocksByNameRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final String test =
            "${baseUrl1}name?stockName=${Uri.encodeQueryComponent(getSearchingStocksByNameRequest.stockName)}&pageNumber=${getSearchingStocksByNameRequest.pageNumber}";
        var url = Uri.parse(test);
        print('paneer: $url');

        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        return GetSearchingStocksByNameResponse()
            .fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<GetStockNameListResponse>?> getStockNameList(
      GetStockNameListRequest getStockNameListRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return [];
      } else {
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
        if (response.statusCode == 200) {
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
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<List<GetSectorWiseStockListResponse>?> getSectorWiseStockList() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return [];
      } else {
        var url = Uri.parse("${baseUrl1}getbsesectorlist/");
        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        if (response.statusCode == 200) {
          final List<GetSectorWiseStockListResponse> sectorList = [];
          List apiResponse = json.decode(response.body);
          for (var i = 0; i < apiResponse.length; i++) {
            sectorList
                .add(GetSectorWiseStockListResponse().fromJson(apiResponse[i]));
          }
          return sectorList;
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<ResetCreationStockList> resetCreationStockList() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return ResetCreationStockList();
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/ladder-creation-all-stock/reset");
        var response = await http.put(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return ResetCreationStockList.fromJson(jsonDecode(response.body));
        }
        return ResetCreationStockList();
      }
    } catch (e) {
      rethrow;
    }
  }

  //searching stocks in a sector page
  Future<GetSearchingStocksByNameResponse?> getBseStockNameBySector(
      GetBseStockNameBySectorRequest getBseStockNameBySectorRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw "Empty Token";
      } else {
        var url = Uri.parse('$baseUrl1/getbsestocksnamebysector');
        var payload = json.encode(getBseStockNameBySectorRequest);
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("Response of the getBseStockNameBySector : ${response.body}");
        return GetSearchingStocksByNameResponse()
            .fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      throw "Error in getBseStockNameBySector $e";
    }
  }
}
