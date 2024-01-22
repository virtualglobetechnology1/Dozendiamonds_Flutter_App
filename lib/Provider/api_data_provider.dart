import 'dart:convert';

import 'package:dozen_diamond/di/app_modules.dart';
import 'package:dozen_diamond/models/api_models/activate_all_ladder_response.dart';
import 'package:dozen_diamond/models/api_models/active_ladder_list_response.dart';
import 'package:dozen_diamond/models/api_models/actual_vs_computed_alpha_request.dart';
import 'package:dozen_diamond/models/api_models/add_funds_to_user_account_request.dart';
import 'package:dozen_diamond/models/api_models/add_funds_to_user_account_response.dart';
import 'package:dozen_diamond/models/api_models/all_selected_stock_ladder_exist_response.dart';
import 'package:dozen_diamond/models/api_models/all_trade_analytics_csv_response.dart';
import 'package:dozen_diamond/models/api_models/alpha_gain_analysis_response.dart';
import 'package:dozen_diamond/models/api_models/close_order_request.dart';
import 'package:dozen_diamond/models/api_models/close_order_response.dart';
import 'package:dozen_diamond/models/api_models/close_position_request.dart';
import 'package:dozen_diamond/models/api_models/close_position_response.dart';
import 'package:dozen_diamond/models/api_models/create_trades_request.dart';
import 'package:dozen_diamond/models/api_models/get_all_temp_executed_trad_response.dart';
import 'package:dozen_diamond/models/api_models/get_position_by_id_response.dart';
import 'package:dozen_diamond/models/api_models/get_stocks_allocated_amount_request.dart';
import 'package:dozen_diamond/models/api_models/get_stocks_allocated_amount_response.dart';
import 'package:dozen_diamond/models/api_models/get_user_stock_and_ladder_response.dart';
import 'package:dozen_diamond/models/api_models/login_user_request.dart';
import 'package:dozen_diamond/models/api_models/login_user_response.dart';
import 'package:dozen_diamond/models/api_models/profit_vs_price_analytics_csv_request.dart';
import 'package:dozen_diamond/models/api_models/profit_vs_price_analytics_csv_response.dart';
import 'package:dozen_diamond/models/api_models/replicate_trade_request.dart';
import 'package:dozen_diamond/models/api_models/replicate_trade_response.dart';
import 'package:dozen_diamond/models/api_models/settled_closest_trade_csv_request.dart';
import 'package:dozen_diamond/models/api_models/settled_closest_trade_csv_response.dart';
import 'package:dozen_diamond/models/api_models/settled_trade_table_request.dart';
import 'package:dozen_diamond/models/api_models/settled_trade_table_response.dart';
import 'package:dozen_diamond/models/api_models/start_trading_request.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_request.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_response.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_stocks_response.dart';
import 'package:dozen_diamond/models/api_models/unsettled_closest_buy_csv_request.dart';
import 'package:dozen_diamond/models/api_models/unsettled_closest_buy_csv_response.dart';
import 'package:dozen_diamond/models/api_models/user_trade_download_csv_response.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_constants.dart';
import '../models/api_models/account_detail_response.dart';
import '../models/api_models/activity_csv_response.dart';
import '../models/api_models/actual_vs_computed_alpha_csv_request.dart';
import '../models/api_models/actual_vs_computed_alpha_csv_response.dart';
import '../models/api_models/actual_vs_computed_alpha_response.dart';
import '../models/api_models/add_rebalance_stock_request.dart';
import '../models/api_models/add_rebalance_stock_response.dart';
import '../models/api_models/add_user_stocks_draft_Response.dart';
import '../models/api_models/add_user_stocks_draft_request.dart';
import '../models/api_models/all_trade_analytics_csv_request.dart';
import '../models/api_models/all_trade_analytics_request.dart';
import '../models/api_models/all_trade_analytics_response.dart';
import '../models/api_models/alpha_gain_analysis_request.dart';
import '../models/api_models/alpha_gain_csv_request.dart';
import '../models/api_models/alpha_gain_csv_response.dart';
import '../models/api_models/close_trade_request.dart';
import '../models/api_models/close_trade_response.dart';
import '../models/api_models/create_ladder_request.dart';
import '../models/api_models/create_ladder_response.dart';
import '../models/api_models/create_stock_ladder_list_request.dart';
import '../models/api_models/create_stock_ladder_list_response.dart';
import '../models/api_models/create_temp_executed_trad_reponse.dart';
import '../models/api_models/create_temp_executed_trad_request.dart';
import '../models/api_models/create_trades_response.dart';
import '../models/api_models/create_user_activity_request.dart';
import '../models/api_models/create_user_activity_response.dart';
import '../models/api_models/delete_ladder_request.dart';
import '../models/api_models/delete_user_stocks_draft_request.dart';
import '../models/api_models/delete_user_stocks_draft_response.dart';
import '../models/api_models/download_as_csv_response.dart';
import '../models/api_models/forgot_password_reqponse.dart';
import '../models/api_models/forgot_password_request.dart';
import '../models/api_models/get_account_details_response.dart';
import '../models/api_models/get_all_executed_trade_list_response.dart';
import '../models/api_models/get_all_position_response.dart';
import '../models/api_models/get_all_stock_order_list_reponse.dart';
import '../models/api_models/get_ladder_response.dart';
import '../models/api_models/get_mpin_request.dart';
import '../models/api_models/get_mpin_response.dart';
import '../models/api_models/get_multiple_ladder_support_response.dart';
import '../models/api_models/get_new_user_activity_response.dart';
import '../models/api_models/get_review_purchase_request.dart';
import '../models/api_models/get_review_purchase_response.dart';
import '../models/api_models/get_searching_stocks_by_name_request.dart';
import '../models/api_models/get_searching_stocks_by_name_response.dart';
import '../models/api_models/get_start_trading_response.dart';
import '../models/api_models/get_trade_reponse.dart';
import '../models/api_models/get_updated_laddder_status_request.dart';
import '../models/api_models/get_updated_ladder_status_response.dart';
import '../models/api_models/multiple_ladder_support_request.dart';
import '../models/api_models/multiple_ladder_support_response.dart';
import '../models/api_models/get_rebalance_stock_draft.dart';
import '../models/api_models/get_rebalance_stock_draft_request.dart';
import '../models/api_models/get_registered_user_response.dart';
import '../models/api_models/get_resgistered_user_request.dart';
import '../models/api_models/get_sector_wise_stock_list_response.dart';
import '../models/api_models/get_stock_name_list_request.dart';
import '../models/api_models/get_stock_name_list_response.dart';
import '../models/api_models/get_user_activity_response.dart';
import '../models/api_models/get_user_remaining_amount_request.dart';
import '../models/api_models/get_user_remaining_amount_response.dart';
import '../models/api_models/get_user_stock_draft_request.dart';
import '../models/api_models/get_user_stock_draft_response.dart';
import '../models/api_models/get_validate_mpin_request.dart';
import '../models/api_models/get_validate_mpin_response.dart';
import '../models/api_models/reduce_trade_request.dart';
import '../models/api_models/reduce_trade_response.dart';
import '../models/api_models/reset_password_link_response.dart';
import '../models/api_models/reset_password_link_request.dart';
import '../models/api_models/simulate_stock_reponse.dart';
import '../models/api_models/simulate_stock_request.dart';
import '../models/api_models/start_trading_response.dart';
import '../models/api_models/total_cash_available_response.dart';
import '../models/api_models/total_position_trade_action_request.dart';
import '../models/api_models/total_position_trade_action_response.dart';
import '../models/api_models/trade_analytics_unsettled_buy_table_request.dart';
import '../models/api_models/trade_analytics_unsettled_buy_table_response.dart';
import '../models/api_models/update_ladder_request.dart';
import '../models/api_models/update_ladder_response.dart';
import '../models/api_models/update_stock_allocated_amount_request.dart';
import '../models/api_models/update_stock_allocated_amount_response.dart';
import '../models/api_models/user_ladder_download_csv_response.dart';
import '../models/api_models/user_order_download_csv_response.dart';
import '../models/api_models/user_position_download_csv_response.dart';
import '../models/api_models/verify_email_otp_request.dart';
import '../models/api_models/verify_email_otp_response.dart';
import '../models/api_models/verify_email_request.dart';
import '../models/api_models/verify_email_response.dart';

class ApiDataProvider {
  static const baseUrl = Constants.baseUrl;
  static const baseUrl1 = Constants.baseUrl1;
  static const baseUrl2 = Constants.baseUrl2;

  AppModule get appModule => AppModule();

  Future<String> _generateToken() async {
    try {
      var accessToken = "";
      var url = Uri.parse('${baseUrl}generateToken/');
      var payload = json.encode({
        "clientID": Constants.clientID,
        "secretKey": Constants.secretKey,
      });
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
        },
      );
      print("hust${response.body}");
      if (response.statusCode == 200) {
        dynamic apiResponse = jsonDecode(response.body);
        if (apiResponse["status"] == true) {
          accessToken = apiResponse["token"];
        }
      }
      return accessToken;
    } catch (e) {
      print("access token error$e");
      return "";
    }
  }

  Future<RegisterUserResponse?> getRegisteredUser(
      RegisterUserRequest getRegisteredUserRequest) async {
    try {
      var accessToken = await _generateToken();
      print("accessToken$accessToken");
      if (accessToken.isEmpty) {
        return RegisterUserResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        var url = Uri.parse("${baseUrl}register/");
        var payload = getRegisteredUserRequest.toJson();
        var response = await http.post(
          url,
          body: json.encode(payload),
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        print("Register user request: ${json.encode(payload)}");
        print("Register user response: ${response.body}");
        dynamic apiResponse = jsonDecode(response.body);
        return RegisterUserResponse.fromJson(apiResponse);
      }
    } catch (e) {
      return RegisterUserResponse(
        message: e.toString(),
      );
    }
  }

  Future<LoginUserResponse?> getLoginUser(
      LoginUserRequest getLoginUserRequest) async {
    try {
      var accessToken = await _generateToken();
      print("accessToken$accessToken");
      if (accessToken.isEmpty) {
        return LoginUserResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        var url = Uri.parse("${baseUrl}login/");
        var payload = json.encode(
          {
            "useremail": getLoginUserRequest.useremail,
            "password": getLoginUserRequest.password,
          },
        );
        print("frmafgsg$payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("objectrestted: ${response.statusCode}");
        print("object${response.body}");
        dynamic apiResponse = jsonDecode(response.body);
        return LoginUserResponse.fromJson(apiResponse);
      }
    } catch (e) {
      print("hello world$e");
      return LoginUserResponse(
        data: [],
        message: e.toString(),
      );
    }
  }

  // Future<GetWebSocketUserLoginResponse?> getWebSocketUserLogin(
  //     GetWebSocketUserLoginRequest getWebSocketUserLoginRequest) async {
  //   try {
  //     var accessToken = await _generateToken();
  //     if (accessToken.isEmpty) {
  //       return null;
  //     } else {
  //       var url = Uri.parse("${baseUrl}getAmountAllocationStock/");
  //       var payload =
  //           json.encode({"reg_id": getWebSocketUserLoginRequest.stockId});
  //       var response = await http. (
  //         url,
  //         body: payload,
  //         headers: {
  //           "Content-Type": "application/json",
  //           Constants.authorizationHeaderKeyName: accessToken,
  //         },
  //       );
  //       print("getAmountAllocationStock123$payload");
  //       if (response.statusCode == 200) {
  //         print("objectZero123:${response.body}");
  //         final apiResponse = json.decode(response.body);
  //         return GetWebSocketUserLoginResponse.fromJson(apiResponse);
  //       }
  //     }
  //   } catch (e) {
  //     return null;
  //   }
  //   return null;
  // }

  Future<GetMpinResponse?> getMpin(GetMpinRequest getMpinRequest) async {
    try {
      print("object786");
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return GetMpinResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        print("object687");
        var url = Uri.parse("${baseUrl}generateMpin/");
        var payload = json.encode(
          {
            "userId": getMpinRequest.userId,
            "mPinNo": getMpinRequest.mPinNo,
            "confirmMpinNo": getMpinRequest.confirmMpinNo,
          },
        );
        print("payload$payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("response.body${response.body}");
        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return GetMpinResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return GetMpinResponse(
        message: e.toString(),
      );
    }
    return null;
  }

  Future<GetValidateMpinResponse?> getValidateMpin(
      GetValidateMpinRequest getValidateMpinRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return GetValidateMpinResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        var url = Uri.parse("${baseUrl}validateMpin/");
        var payload = json.encode(
          {
            "userId": getValidateMpinRequest.userId,
            "mPinNo": getValidateMpinRequest.mPinNo,
          },
        );
        print("karishma$payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return GetValidateMpinResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return GetValidateMpinResponse(
        message: e.toString(),
      );
    }
    return null;
  }

  Future<List<GetSectorWiseStockListResponse>?> getSectorWiseStockList() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return [];
      } else {
        var url = Uri.parse("${baseUrl1}getbsesectorlist/");
        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        if (response.statusCode == 200) {
          final List<GetSectorWiseStockListResponse> sectorList = [];
          List apiResponse = json.decode(response.body);
          for (var i = 0; i < apiResponse.length; i++) {
            sectorList
                .add(GetSectorWiseStockListResponse.fromJson(apiResponse[i]));
          }
          return sectorList;
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<List<GetStockNameListResponse>?> getStockNameList(
      GetStockNameListRequest getStockNameListRequest) async {
    try {
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("object786$payload");
        print("object7865${response.body}");
        if (response.statusCode == 200) {
          print("object78676");
          final List<GetStockNameListResponse> sectorList = [];
          List apiResponse = json.decode(response.body);
          print("object78hr${apiResponse.length}");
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
          print("object79hr${sectorList.length}");
          return sectorList;
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<AddUserStocksDraftResponse?> addUserStocksDraftList(
      AddUserStocksDraftRequest addUserStocksDraftRequest) async {
    try {
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("object786$payload");
        final apiResponse = json.decode(response.body);
        print("Add stock response: $apiResponse");
        return AddUserStocksDraftResponse.fromJson(apiResponse);
      }
    } catch (e) {
      return null;
    }
  }

  Future<DeleteUserStocksDraftResponse?> deleteUserStocksDraftList(
      DeleteUserStocksDraftRequest deleteUserStocksDraftRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl}deleteUserStocksDraft/");
        var payload = json.encode({
          "reg_id": deleteUserStocksDraftRequest.regId,
          "stockList": deleteUserStocksDraftRequest.stockList
        });
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return DeleteUserStocksDraftResponse.fromJson(apiResponse);
        } else if (response.statusCode == 400) {
          final apiResponse = json.decode(response.body);
          print("Delete stock draft ${apiResponse}");
          return DeleteUserStocksDraftResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<AddFundsToUserAccountResponse?> addFundsToUserPaperAccount(
      AddFundsToUserAccountRequest requestBody) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return null;
      } else {
        var userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/addfund/");
        var payload = json.encode(requestBody);
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("Add paper funds ${response.body}");

        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return AddFundsToUserAccountResponse.fromJson(apiResponse);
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

  Future<CloseTradeResponse?> closeTradeById(
      CloseTradeRequest requestBody) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return null;
      } else {
        var userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/trade/close-trade");
        var payload = json.encode(requestBody);
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("closeTradeById ${response.body}");

        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return CloseTradeResponse.fromJson(apiResponse);
        } else if (response.statusCode == 400) {
          final apiResponse = json.decode(response.body);
          return CloseTradeResponse(status: false, msg: apiResponse["msg"]);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<List<GetUserStockDraftResponse>?> getUserStocksDraftList(
      GetUserStockDraftRequest getUserStockDraftRequest) async {
    try {
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("object786$payload");
        if (response.statusCode == 200) {
          final List<GetUserStockDraftResponse> userStocksDraftList = [];
          List apiResponse = json.decode(response.body);
          for (var i = 0; i < apiResponse.length; i++) {
            userStocksDraftList
                .add(GetUserStockDraftResponse.fromJson(apiResponse[i]));
          }
          return userStocksDraftList;
        }
      }
    } catch (e) {
      return [];
    }
    return null;
  }

  Future<AddRebalanceStockResponse?> addRebalanceStockList(
      AddRebalanceStockRequest addRebalanceStockRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return null;
      } else {
        var url = Uri.parse("${baseUrl}addRebalanceStockDraft/");
        var payload = json.encode({
          "reg_id": addRebalanceStockRequest.regId,
          "rebalanceFrequency": addRebalanceStockRequest.rebalanceFrequency,
        });
        print("kasjgb;lsdf: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("object786$payload");
        print("object656${response.body}");
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return AddRebalanceStockResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<TradeAnalyticsStocksResponse?> tradeAnalyticStockList() async {
    try {
      var _accessToken = await _generateToken();
      if (_accessToken.isEmpty) {
        return null;
      } else {
        var userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/analytics");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: _accessToken
        });
        print("Analytics: ${response.body}");
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return TradeAnalyticsStocksResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<GetRebalanceStockDraftResponse?> getRebalanceStocksDraftList(
      GetRebalanceStockDraftRequest getRebalanceStockDraftRequest) async {
    try {
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("object786$payload");
        if (response.statusCode == 200) {
          final apiResponse = json.decode(response.body);
          return GetRebalanceStockDraftResponse.fromJson(apiResponse);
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
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("getAmountAllocationStock123$payload");
        if (response.statusCode == 200) {
          print("objectZero123:${response.body}");
          final apiResponse = json.decode(response.body);
          return GetStocksAllocatedAmountResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<GetUserRemainingAmountResponse?> getUserRemainingAmount(
      GetUserRemainingAmountRequest getUserRemainingAmountRequest) async {
    try {
      var accessToken = await _generateToken();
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
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("getAmountAllocationStock321$payload");
        if (response.statusCode == 200) {
          print("objectZero${response.body}");
          final apiResponse = json.decode(response.body);
          return GetUserRemainingAmountResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<CreateLadderResponse?> createLadder(
      CreateLadderRequest createLadderRequest) async {
    try {
      var accessToken = await _generateToken();
      print("accessToken$accessToken");
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        print("hello");

        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(createLadderRequest.toJson());
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );
        print("objectify${response.body}");
        print("objectify1:$userId");
        if (response.statusCode == 201) {
          // createUserActivity(CreateUserActivityRequest(
          //   actMessageTitle:
          //       "${createLadderRequest.ladStockName.toString().toUpperCase()} LADDER CREATED\nTarget Price: ${createLadderRequest.ladTargetPrice}\nInitial Purchase Price: ${createLadderRequest.ladInitialPurchasePrice}\nMinimum Price: ${createLadderRequest.ladMinimumPrice}\nStep Size: ${createLadderRequest.ladStepSize}",
          //   actMessageSubtitle: "Created at",
          // ));
          return CreateLadderResponse.fromJson(jsonDecode(response.body));
        }
        if (response.statusCode == 409) {
          return CreateLadderResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<int> getUserID() async {
    final pref = await SharedPreferences.getInstance();
    final userId = pref.getInt("reg_id") ?? 0;
    return userId;
  }

  // Future<int> otp() async {
  //   final pref = await SharedPreferences.getInstance();
  //   final otp = pref.getInt("reg_id") ?? 0;
  //   return otp;
  // }

  Future<GetLadderResponse?> getLadder() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("justice${response.body}");
        if (response.statusCode == 200) {
          return GetLadderResponse.fromJson(jsonDecode(response.body));
        }
        print(";ladsnv");
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<DownloadAsCSVResponse?> downloadAsCSV() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder/csv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("goodfame${response.body}");
        if (response.statusCode == 200) {
          return DownloadAsCSVResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UpdateLadderResponse?> updateLadder(
      UpdateLadderRequest updateLadderRequest,
      {bool activateLadder = false,
      bool deactivateLadder = false}) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(updateLadderRequest.toJson());
        print("sdgbd$payload");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("gai${response.statusCode}");
        print("gai${response.body}");
        if (response.statusCode == 200) {
          // if (activateLadder || deactivateLadder) {
          //   if (activateLadder) {
          //     createUserActivity(CreateUserActivityRequest(
          //       actMessageTitle:
          //           "${updateLadderRequest.ladStockName.toString().toUpperCase()} ${updateLadderRequest.ladLadderName.toString().toUpperCase()} Activated\nTarget Price: ${updateLadderRequest.ladTargetPrice}\nMinimum Price: ${updateLadderRequest.ladMinimumPrice}\nStep Size: ${updateLadderRequest.ladStepSize}",
          //       actMessageSubtitle: "Activated at",
          //     ));
          //   } else {
          //     createUserActivity(CreateUserActivityRequest(
          //       actMessageTitle:
          //           "${updateLadderRequest.ladStockName.toString().toUpperCase()} ${updateLadderRequest.ladLadderName.toString().toUpperCase()} Deactivated\nTarget Price: ${updateLadderRequest.ladTargetPrice}\nMinimum Price: ${updateLadderRequest.ladMinimumPrice}\nStep Size: ${updateLadderRequest.ladStepSize}",
          //       actMessageSubtitle: "Deactivated at",
          //     ));
          //   }
          // }
          // else {
          //   createUserActivity(CreateUserActivityRequest(
          //     actMessageTitle:
          //         "${updateLadderRequest.ladStockName.toString().toUpperCase()} ${updateLadderRequest.ladLadderName.toString().toUpperCase()} UPDATED\nTarget Price: ${updateLadderRequest.ladTargetPrice}\nMinimum Price: ${updateLadderRequest.ladMinimumPrice}\nStep Size: ${updateLadderRequest.ladStepSize}",
          //     actMessageSubtitle: "Updated at",
          //   ));
          // }
          return UpdateLadderResponse.fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return UpdateLadderResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<TradeAnalyticsPriceValueGraphResponse?> tradeAnalyticsPriceValueGraph(
      TradeAnalyticsPriceValueGraphRequest stockData) async {
    try {
      var _accessToken = await _generateToken();
      if (_accessToken.isNotEmpty) {
        var userId = await getUserID();
        var payload = json.encode(stockData.toJson());
        Uri url = Uri.parse("$baseUrl$userId/stock/analytics");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: _accessToken
        });
        print("Analytics price vs stock value graph: ${response.body}");
        if (response.statusCode == 200) {
          var apiResponse = json.decode(response.body);
          if (apiResponse['status']) {
            return TradeAnalyticsPriceValueGraphResponse.fromJson(apiResponse);
          } else {
            return TradeAnalyticsPriceValueGraphResponse(
                data: [],
                msg: apiResponse['msg'],
                status: apiResponse['status']);
          }
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<String> deleteLadder(DeleteLadderRequest deleteLadderRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(deleteLadderRequest.toJson());
        var response = await http.delete(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("justiceleagjue${response.body}");
        if (response.statusCode != 204) {
          throw Exception(appModule.dataStrings.genericError);
        }
        return "Data has been deleted successfully";
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CreateUserActivityResponse?> createUserActivity(
      CreateUserActivityRequest createUserActivityRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity");
        var payload = json.encode(createUserActivityRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("gaigaij: ${response.statusCode}");
        print("gaigaij: ${response.body}");
        if (response.statusCode == 200) {
          return CreateUserActivityResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetUserActivityResponse?> getUserActivity() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetUserActivityResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserTradeDownloadCsvResponse?> userTradeDownloadCsv() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity/trading/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("user trade download csv: ${response.statusCode}");
        print("user trade download csv: ${response.body}");
        if (response.statusCode == 200) {
          return UserTradeDownloadCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserPositionDownloadCsvResponse?> userPositonDownloadCsv() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/position/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("user position download csv: ${response.statusCode}");
        print("user position download csv: ${response.body}");
        if (response.statusCode == 200) {
          return UserPositionDownloadCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserLadderDownloadCsvResponse?> userLadderDownloadCsv() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder/csv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("user ladder download csv: ${response.statusCode}");
        print("user ladder download csv: ${response.body}");
        if (response.statusCode == 200) {
          return UserLadderDownloadCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserOrderDownloadCsvResponse?> userOrderDownloadCsv() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder/openorder/downloadCsv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("user order download csv: ${response.statusCode}");
        print("user order download csv: ${response.body}");
        if (response.statusCode == 200) {
          return UserOrderDownloadCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<MultipleLadderSupportResponse?> multipleLadderSupport(
      MultipleLadderSupportRequest multipleLadderSupportRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/setting");
        var payload = json.encode(multipleLadderSupportRequest.toJson());
        print("gai13434:$payload");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("gai1:${response.statusCode}");
        print("gai2:${response.body}");
        if (response.statusCode == 200) {
          return MultipleLadderSupportResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetMultipleLadderSupportResponse?> getMultipleLadderSupport() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/setting");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("gaigai1:${response.statusCode}");
        print("gaigai2:${response.body}");
        if (response.statusCode == 200) {
          return GetMultipleLadderSupportResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CreateStockOrderListResponse?> createStockOrderList(
      CreateStockOrderListRequest createStockOrderListRequest) async {
    print("aldgnasn");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(createStockOrderListRequest.toJson());
        print("loadpay:$payload");
        var url = Uri.parse("$baseUrl$userId/ladder/order");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frmaalsfkn:${response.body}");
        if (response.statusCode == 200) {
          return CreateStockOrderListResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetAllStockOrderListResponse?> getAllStockOrderList() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder/openorder");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("truck:${response.statusCode}");
        print("truck2:${response.body}");
        if (response.statusCode == 200) {
          return GetAllStockOrderListResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<StartTradingResponse?> startTrading(
      StartTradingRequest startTradingRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(startTradingRequest.toJson());
        var url = Uri.parse("$baseUrl$userId/activity/trading");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("tukhomseshhar: ${response.body}");
        return StartTradingResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetStartTradingResponse?> getStartTrading() async {
    print("skdjngndfaxcm");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity/status");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext${response.body}");
        if (response.statusCode == 200) {
          return GetStartTradingResponse.fromJson(json.decode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      print("bfadbnfklans: ${e.toString()}");
      rethrow;
    }
  }

  Future<CreateTradesResponse?> createTradesResponse(
      CreateTradesRequest createTradesRequest) async {
    print("skdjngndfaxcm");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();

        var url = Uri.parse("$baseUrl$userId/ladder/order/trad");
        var payload = json.encode(createTradesRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext${response.body}");
        if (response.statusCode == 200) {
          return CreateTradesResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetTradesResponse?> getTrades() async {
    print("skdjngndfaxcm");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder/order/trad");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext${response.body}");
        if (response.statusCode == 200) {
          return GetTradesResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CreateTempExecutedTradResponse?> createTempExecutedTrad(
      CreateTempExecutedTradRequest createTempExecutedTradRequest) async {
    print("skdjngndfaxcm");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();

        var url = Uri.parse("$baseUrl$userId/ladder/order/temp/trad");
        var payload = json.encode(createTempExecutedTradRequest.toJson());
        print("drum$payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");

        if (response.statusCode == 201) {
          return CreateTempExecutedTradResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetAllTempExecutedTradResponse?> getAllTempExecutedTrad() async {
    print("skdjngndfaxcm");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder/order/temp/trad");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext5:${response.body}");
        if (response.statusCode == 200) {
          return GetAllTempExecutedTradResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ForgotPasswordResponse?> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/forgetpassword");
        var payload = json.encode(forgotPasswordRequest.toJson());
        print("drums$payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");
        return ForgotPasswordResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ResetPasswordLinkResponse?> resetPasswordLink(
      ResetPasswordLinkRequest resetPasswordLinkRequest) async {
    print("zumba${resetPasswordLinkRequest.otp}");
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url =
            Uri.parse("$baseUrl/resetpassword/${resetPasswordLinkRequest.otp}");
        var payload = json.encode(resetPasswordLinkRequest.toJson());
        print("drums$payload");
        var response = await http.patch(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");
        return ResetPasswordLinkResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetSearchingStocksByNameResponse?> getSearchingStocksByName(
      GetSearchingStocksByNameRequest getSearchingStocksByNameRequest) async {
    try {
      print("godderdam${getSearchingStocksByNameRequest.pageNumber}");
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final String test =
            "${baseUrl1}name?stockName=${Uri.encodeQueryComponent(getSearchingStocksByNameRequest.stockName)}&pageNumber=${getSearchingStocksByNameRequest.pageNumber}";
        var url = Uri.parse(test);
        print('paneer: $url');

        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");

        return GetSearchingStocksByNameResponse.fromJson(
            jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetReviewPurchaseResponse?> getReviewPurchase(
      GetReviewPurchaseRequest getReviewPurchaseRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/reviewPurchaseStock");
        var payload = json.encode(getReviewPurchaseRequest.toJson());
        print("drums$payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");

        return GetReviewPurchaseResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetUpdatedLadderStatusResponse?> getUpdatedLadderStatus(
      GetUpdatedLadderStatusRequest getUpdatedLadderStatusRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(getUpdatedLadderStatusRequest.toJson());
        print("drums$payload");
        var response = await http.patch(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");

        return GetUpdatedLadderStatusResponse.fromJson(
            jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ActivateAllLadderResponse?> activateAllLadder() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladders/activate-all");

        var response = await http.put(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("Activate all ladder: ${response.body}");
        if (response.statusCode == 200) {
          return ActivateAllLadderResponse.fromJson(jsonDecode(response.body));
        } else {
          return ActivateAllLadderResponse(
              msg: "Something went wrong", status: false);
        }
      }
    } catch (e) {
      return ActivateAllLadderResponse(
          msg: "Something went wrong", status: false);
    }
  }

  Future<GetNewUserActivityResponse?> getNewUserActivity() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetNewUserActivityResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetAllExecutedTradeListResponse?> getAllExecutedTradeList() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity/trading");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetAllExecutedTradeListResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<SimulateStockReponse?> simulateStock(
      SimulateStockRequest simulateStockRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/simulateStockPrice");
        var payload = json.encode(simulateStockRequest.toJson());
        print("drumsStick: $payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");

        return SimulateStockReponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<VerifyEmailResponse?> verifyEmail(
      VerifyEmailRequest verifyEmailRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/resendotp");
        var payload = json.encode(verifyEmailRequest.toJson());
        print("drumsStick1: $payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");
        if (response.statusCode == 200) {
          return VerifyEmailResponse.fromJson(jsonDecode(response.body));
        } else {
          return VerifyEmailResponse.fromJson(jsonDecode(response.body));
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<VerifyEmailOtpResponse?> verifyEmailOtp(
      VerifyEmailOtpRequest verifyEmailOtpRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url =
            Uri.parse("$baseUrl/emailverify/${verifyEmailOtpRequest.otp}");
        var response = await http.patch(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("frametext4:${response.body}");
        return VerifyEmailOtpResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetAllPositionResponse?> getAllPosition() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/position");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetAllPositionResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ActivityCsvResponse?> activityDownloadCsv() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/activity/csv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("Activity Csv: ${response.statusCode}");
        print("Activity Csv body: ${response.body}");
        if (response.statusCode == 200) {
          return ActivityCsvResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ClosePositionResponse> closePosition(
      ClosePositionRequest closePositon) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(closePositon.toJson());
        var url = Uri.parse("$baseUrl$userId/position/close");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "close position status: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return ClosePositionResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetPositionByIdResponse> getPositionById(int ladderId) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/position/exist?lad_id=$ladderId");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(response.statusCode);
        print("get position by id: ${response.statusCode}");
        print("get position by id: ${response.body}");
        if (response.statusCode == 200) {
          return GetPositionByIdResponse.fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          var apiResponse = jsonDecode(response.body);
          if (!apiResponse['status']) {
            return GetPositionByIdResponse.fromJson(jsonDecode(response.body));
          } else {
            throw Exception(appModule.dataStrings.genericError);
          }
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CloseOrderResponse> closeOrder(CloseOrderRequest closeOrder) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(closeOrder.toJson());
        var url = Uri.parse("$baseUrl$userId/ladder/openorder/close");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "close order status: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return CloseOrderResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ReplicateTradeResponse> replicateTrade(
      ReplicateTradeRequest replicateTradeRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(replicateTradeRequest.toJson());
        var url = Uri.parse("$baseUrl$userId/trade/replicate");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Replicate trade: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return ReplicateTradeResponse.fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return ReplicateTradeResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ReduceTradeResponse> reduceTrade(
      ReduceTradeRequest reduceTradeRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(reduceTradeRequest.toJson());
        print("Reduce trade payload: $payload");
        var url = Uri.parse("$baseUrl$userId/trade/reduce");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("Reduce trade: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return ReduceTradeResponse.fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return ReduceTradeResponse.fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<SettledClosestTradeCsvResponse> settledClosestTradeCsvRequest(
      SettledClosestTradeCsvRequest stockName) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(stockName.toJson());
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic-table/settled/downloadCSV");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Closest settled trade : ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return SettledClosestTradeCsvResponse.fromJson(
              jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return SettledClosestTradeCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UnsettledClosestBuyCsvResponse> unsettledClosestBuysCsvRequest(
      UnsettledClosestBuyCsvRequest stockName) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(stockName.toJson());
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic-table/unsettled/downloadCSV");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Unsettled closest buy : ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return UnsettledClosestBuyCsvResponse.fromJson(
              jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return UnsettledClosestBuyCsvResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UpdateStockAllocatedAmountResponse> updateStockAllocatedAmount(
      UpdateStockAllocatedAmountRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(stockData.toJson());
        var url = Uri.parse("$baseUrl$userId/updateStockAllowcatedAmount");
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Update stock allocated amount : $payload \n body: ${response.body}");
        if (response.statusCode == 200) {
          return UpdateStockAllocatedAmountResponse.fromJson(
              jsonDecode(response.body));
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

  Future<AllTradeAnalyticsResponse> allTradeAnalyticsTable(
      AllTradeAnalyticsRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(stockData.toJson());
        var url =
            Uri.parse("$baseUrl$userId/stock/analytic-table/allTradeList");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "All trade analytics : ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return AllTradeAnalyticsResponse.fromJson(jsonDecode(response.body));
        } else {
          return AllTradeAnalyticsResponse(
              data: [], msg: "Something went wrong", status: false);
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<TotalPositionTradeActionResponse> totalPositionTradeAction(
      TotalPositionTradeActionRequest totalPositionTradeAction) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var payload = json.encode(totalPositionTradeAction.toJson());
        var url = Uri.parse("$baseUrl$userId/trade/totalunit");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Total position after trade action: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return TotalPositionTradeActionResponse.fromJson(
              jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          dynamic apiResponse = jsonDecode(response.body);
          return TotalPositionTradeActionResponse(
            data: null,
            msg: apiResponse['msg'],
            status: apiResponse['status'],
          );
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<TotalCashAvailableResponse> totalCashAvailable() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/useraccounttcavalue");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print(
            "Total cash available: ${response.statusCode} \n body: ${response.body}");
        if (response.statusCode == 200) {
          return TotalCashAvailableResponse.fromJson(jsonDecode(response.body));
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

  Future<TradeAnalyticsUnsettledBuyTableResponse?>
      tradeAnalyticsUnsettledBuyTable(
          TradeAnalyticsUnsettledBuyTableRequest stockData,
          bool recentSorting) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return TradeAnalyticsUnsettledBuyTableResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url;
        if (recentSorting) {
          url = Uri.parse("$baseUrl$userId/stock/analytic-table?sort=recent");
        } else {
          url = Uri.parse("$baseUrl$userId/stock/analytic-table");
        }
        var payload = jsonEncode(stockData.toJson());
        print("Trade analytics table: $url");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Trade analytics table: $apiResponse");
          return TradeAnalyticsUnsettledBuyTableResponse.fromJson(apiResponse);
        } else {
          return TradeAnalyticsUnsettledBuyTableResponse(
              data: [], msg: "No data found", status: false);
        }
      }
    } catch (e) {
      return TradeAnalyticsUnsettledBuyTableResponse(
          msg: e.toString(), status: false);
    }
  }

  Future<AllTradeAnalyticsCsvResponse?> allTradeAnalyticsCsv(
      AllTradeAnalyticsCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return AllTradeAnalyticsCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytic-table/allTradeList/downloadcsv");

        var payload = jsonEncode(stockData.toJson());
        print("All trade table csv: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        print("All trade table csv: ${response.body}");
        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return AllTradeAnalyticsCsvResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return AllTradeAnalyticsCsvResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<ProfitVsPriceAnalyticsCsvResponse?> profitVsPriceAnalyticsCsv(
      ProfitVsPriceAnalyticsCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return ProfitVsPriceAnalyticsCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/stock/analytics/downloadCsv");

        var payload = jsonEncode(stockData.toJson());
        print("Profit vs price csv body: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Profit vs price csv response: $apiResponse");
          return ProfitVsPriceAnalyticsCsvResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ProfitVsPriceAnalyticsCsvResponse(
          msg: e.toString(), status: false);
    }
    return null;
  }

  Future<ActualVsComputedAlphaCsvResponse?> actualVsComputedAlphaCsv(
      ActualVsComputedAlphaCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return ActualVsComputedAlphaCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse(
            "$baseUrl$userId/stock/analytics/actual-vs-compute/downloadcsv");

        var payload = jsonEncode(stockData.toJson());
        print("Actual vs computed csv body: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Actual vs computed csv response: $apiResponse");
          return ActualVsComputedAlphaCsvResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ActualVsComputedAlphaCsvResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<AlphaGainCsvResponse?> alphaGainCsv(
      AlphaGainCsvRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return AlphaGainCsvResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url =
            Uri.parse("$baseUrl$userId/stock/analytics/alpha-gain/downloadcsv");

        var payload = jsonEncode(stockData.toJson());
        print("Alpha gain csv body: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Alpha gain csv response: $apiResponse");
          return AlphaGainCsvResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return AlphaGainCsvResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<ActualVscomputedAlphaResponse?> actualVsCalculatedAlpha(
      ActualVscomputedAlphaRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return ActualVscomputedAlphaResponse(
            msg: appModule.dataStrings.genericError, status: false, data: []);
      } else {
        final userId = await getUserID();
        var url =
            Uri.parse("$baseUrl$userId/stock/analytics/actual-vs-compute");

        var payload = jsonEncode(stockData.toJson());
        print(" body: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Actual vs computed alpha response: $apiResponse");
          return ActualVscomputedAlphaResponse.fromJson(apiResponse);
        } else {
          dynamic apiResponse = jsonDecode(response.body);
          return ActualVscomputedAlphaResponse(
              data: [],
              status: false,
              msg: apiResponse['msg'] ?? "Something went wrong");
        }
      }
    } catch (e) {
      return ActualVscomputedAlphaResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<AlphaGainAnalysisResponse?> alphaGainAnalysis(
      AlphaGainAnalysisRequest stockData) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return AlphaGainAnalysisResponse(
            msg: appModule.dataStrings.genericError, status: false, data: []);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/stock/analytics/alpha-gain");

        var payload = jsonEncode(stockData.toJson());
        print("alpha gain body: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("alpha gain response: $apiResponse");
          return AlphaGainAnalysisResponse.fromJson(apiResponse);
        } else {
          dynamic apiResponse = jsonDecode(response.body);
          return AlphaGainAnalysisResponse(
              msg: apiResponse['msg'] ?? appModule.dataStrings.genericError,
              status: false,
              data: []);
        }
      }
    } catch (e) {
      return AlphaGainAnalysisResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<ActiveLadderListResponse?> activeLadderList() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return ActiveLadderListResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder/active-list");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Trade analytics table: $apiResponse");
          return ActiveLadderListResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return ActiveLadderListResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<AccountDetailResponse?> accountDetails() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return AccountDetailResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/total-cash-active-ladders");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Account details: $apiResponse");
          return AccountDetailResponse.fromJson(apiResponse);
        }
      }
    } catch (e) {
      return AccountDetailResponse(msg: e.toString(), status: false);
    }
    return null;
  }

  Future<AllSelectedStockLadderExistResponse?> allStockLadderExist() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return AllSelectedStockLadderExistResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl2$userId/ladder/isAllStockLadExist");

        var response = await http.get(
          url,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("All selected stock ladder exist: $apiResponse");
          return AllSelectedStockLadderExistResponse.fromJson(apiResponse);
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

  Future<SettledTradeTableResponse?> settledTradeTable(
      SettledTradeTableRequest stockData, bool recentSorting) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        return SettledTradeTableResponse(
            msg: appModule.dataStrings.genericError, status: false);
      } else {
        final userId = await getUserID();
        var url;
        if (recentSorting) {
          url = Uri.parse(
              "$baseUrl$userId/stock/analytic-table/settled?sort=recent");
        } else {
          url = Uri.parse("$baseUrl$userId/stock/analytic-table/settled");
        }
        var payload = jsonEncode(stockData.toJson());
        print("Trade analytics settled table: $payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            Constants.authorizationHeaderKeyName: accessToken,
          },
        );

        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          print("Trade analytics settled table: $apiResponse");
          return SettledTradeTableResponse.fromJson(apiResponse);
        } else {
          return SettledTradeTableResponse(
              msg: "Something went wrong", status: false, data: []);
        }
      }
    } catch (e) {
      return SettledTradeTableResponse(
          msg: e.toString(), status: false, data: []);
    }
  }

  Future<GetUserAccountDetailsResponse?> getUserAccountDetails() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/account");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetUserAccountDetailsResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetUserStockAndLadderResponse?> getUserStockAndLadder() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/get-selected-stocks-with-ladders");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          Constants.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetUserStockAndLadderResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
