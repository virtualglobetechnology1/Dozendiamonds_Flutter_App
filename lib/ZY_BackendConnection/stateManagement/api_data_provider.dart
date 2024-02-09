// import 'dart:convert';

// import '../../reusableConstantServices/notknown/app_modules.dart';
// import '../../AB_ladder/models/activate_all_ladder_response.dart';
// import '../../AB_ladder/models/active_ladder_list_response.dart';
// import '../../ZH_analysisAlpha/models/actual_vs_computed_alpha_request.dart';
// import '../../F_funds/models/add_funds_to_user_account_request.dart';
// import '../../F_funds/models/add_funds_to_user_account_response.dart';
// import '../../ZZZZZ_notUsed/models/all_selected_stock_ladder_exist_response.dart';
// import '../../ZH_analysisTradeAnalytics/models/all_trade_analytics_csv_response.dart';
// import '../../ZH_analysisAlpha/models/alpha_gain_analysis_response.dart';
// import '../../AD_orders/models/close_order_request.dart';
// import '../../AD_orders/models/close_order_response.dart';
// import '../../AA_positions/models/close_position_request.dart';
// import '../../AA_positions/models/close_position_response.dart';
// import '../../ZZZZZ_notUsed/models/create_trades_request.dart';
// import '../../ZZZZZ_notUsed/models/get_all_temp_executed_trad_response.dart';
// import '../../AB_ladder/models/get_position_by_id_response.dart';
// import '../../ZR_allocation/models/get_stocks_allocated_amount_request.dart';
// import '../../ZR_allocation/models/get_stocks_allocated_amount_response.dart';
// import '../../ZZZZZ_notUsed/notknown/get_user_stock_and_ladder_response.dart';
// import '../../login/models/login_user_request.dart';
// import '../../login/models/login_user_response.dart';
// import '../../ZH_analysisProfitVsPrice/models/profit_vs_price_analytics_csv_request.dart';
// import '../../ZH_analysisProfitVsPrice/models/profit_vs_price_analytics_csv_response.dart';
// import '../../AC_trades/models/replicate_trade_request.dart';
// import '../../AC_trades/models/replicate_trade_response.dart';
// import '../../ZH_analysisSettledClosestTrade/models/settled_closest_trade_csv_request.dart';
// import '../../ZH_analysisSettledClosestTrade/models/settled_closest_trade_csv_response.dart';
// import '../../ZH_analysisSettledRecentTrade/models/settled_recent_trade_table_request.dart';
// import '../../ZH_analysisSettledRecentTrade/models/settled_recent_trade_table_response.dart';
// import '../../ZZZZY_tradingMainPage/models/start_trading_request.dart';
// import '../../ZH_analysisProfitVsPrice/models/trade_analytics_price_value_graph_request.dart';
// import '../../ZH_analysisProfitVsPrice/models/trade_analytics_price_value_graph_response.dart';
// import '../../ZH_analysis/models/trade_analytics_stocks_response.dart';
// import '../../ZH_analysisUnsettledClosestBuy/models/unsettled_closest_buy_csv_request.dart';
// import '../../ZH_analysisUnsettledClosestBuy/models/unsettled_closest_buy_csv_response.dart';
// import '../../AC_trades/models/user_trade_download_csv_response.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../global/constants/api_constants.dart';
// import '../../login/models/reset_password_link_request.dart';
// import '../../login/models/reset_password_link_response.dart';
// import '../../F_funds/models/account_detail_response.dart';
// import '../../AE_Activity/models/activity_csv_response.dart';
// import '../../ZH_analysisAlpha/models/actual_vs_computed_alpha_csv_request.dart';
// import '../../ZH_analysisAlpha/models/actual_vs_computed_alpha_csv_response.dart';
// import '../../ZH_analysisAlpha/models/actual_vs_computed_alpha_response.dart';
// import '../../ZU_rebalance/models/add_rebalance_stock_request.dart';
// import '../../ZU_rebalance/models/add_rebalance_stock_response.dart';
// import '../../search/models/add_user_stocks_draft_Response.dart';
// import '../../search/models/add_user_stocks_draft_request.dart';
// import '../../ZH_analysisTradeAnalytics/models/all_trade_analytics_csv_request.dart';
// import '../../ZH_analysisTradeAnalytics/models/all_trade_analytics_request.dart';
// import '../../ZH_analysisTradeAnalytics/models/all_trade_analytics_response.dart';
// import '../../ZH_analysisAlpha/models/alpha_gain_analysis_request.dart';
// import '../../ZH_analysisAlpha/models/alpha_gain_csv_request.dart';
// import '../../ZH_analysisAlpha/models/alpha_gain_csv_response.dart';
// import '../../AC_trades/models/close_trade_request.dart';
// import '../../AC_trades/models/close_trade_response.dart';
// import '../../AB_ladder/models/create_ladder_request.dart';
// import '../../AB_ladder/models/create_ladder_response.dart';
// import '../../ZZZZZ_notUsed/models/create_stock_ladder_list_request.dart';
// import '../../ZZZZZ_notUsed/models/create_stock_ladder_list_response.dart';
// import '../../ZZZZZ_notUsed/models/create_temp_executed_trad_reponse.dart';
// import '../../ZZZZZ_notUsed/models/create_temp_executed_trad_request.dart';
// import '../../ZZZZZ_notUsed/models/create_trades_response.dart';
// import '../../ZZZZZ_notUsed/models/create_user_activity_request.dart';
// import '../../ZZZZZ_notUsed/models/create_user_activity_response.dart';
// import '../../AB_ladder/models/delete_ladder_request.dart';
// import '../../search/models/delete_user_stocks_draft_request.dart';
// import '../../search/models/delete_user_stocks_draft_response.dart';
// import '../../ZZZZZ_notUsed/models/download_as_csv_response.dart';
// import '../../login/models/forgot_password_response.dart';
// import '../../login/models/forgot_password_request.dart';
// import '../../ZB_accountInfoBar/models/get_account_details_response.dart';
// import '../../AC_trades/models/get_all_executed_trade_list_response.dart';
// import '../../AA_positions/models/get_all_position_response.dart';
// import '../../AD_orders/models/get_all_stock_order_list_reponse.dart';
// import '../../AB_ladder/models/get_ladder_response.dart';
// import '../../ZM_mpin/models/get_mpin_request.dart';
// import '../../ZM_mpin/models/get_mpin_response.dart';
// import '../../settings/models/get_multiple_ladder_support_response.dart';
// import '../../AE_Activity/models/get_new_user_activity_response.dart';
// import '../../ZT_reviewPurchase/models/get_review_purchase_request.dart';
// import '../../ZT_reviewPurchase/models/get_review_purchase_response.dart';
// import '../../ZI_search/models/get_searching_stocks_by_name_request.dart';
// import '../../ZI_search/models/get_searching_stocks_by_name_response.dart';
// import '../../ZZZZY_tradingMainPage/models/get_start_trading_response.dart';
// import '../../ZZZZY_tradingMainPage/models/get_trade_reponse.dart';
// import '../../AB_ladder/models/get_updated_laddder_status_request.dart';
// import '../../AB_ladder/models/get_updated_ladder_status_response.dart';
// import '../../settings/models/multiple_ladder_support_request.dart';
// import '../../settings/models/multiple_ladder_support_response.dart';
// import '../../ZU_rebalance/models/get_rebalance_stock_draft.dart';
// import '../../ZU_rebalance/models/get_rebalance_stock_draft_request.dart';
// import '../../ZL_register/models/get_registered_user_response.dart';
// import '../../ZL_register/models/get_resgistered_user_request.dart';
// import '../../ZI_search/models/get_sector_wise_stock_list_response.dart';
// import '../../ZI_search/models/get_stock_name_list_request.dart';
// import '../../ZI_search/models/get_stock_name_list_response.dart';
// import '../../ZZZZZ_notUsed/models/get_user_activity_response.dart';
// import '../../ZR_allocation/models/get_user_remaining_amount_request.dart';
// import '../../ZR_allocation/models/get_user_remaining_amount_response.dart';
// import '../../ZI_search/models/get_user_stock_draft_request.dart';
// import '../../ZI_search/models/get_user_stock_draft_response.dart';
// import '../../ZM_mpin/models/get_validate_mpin_request.dart';
// import '../../ZM_mpin/models/get_validate_mpin_response.dart';
// import '../../AC_trades/models/reduce_trade_request.dart';
// import '../../AC_trades/models/reduce_trade_response.dart';
// import '../../ZS_simulate/models/simulate_stock_reponse.dart';
// import '../../ZS_simulate/models/simulate_stock_request.dart';
// import '../../ZZZZY_tradingMainPage/models/start_trading_response.dart';
// import '../../F_funds/models/total_cash_available_response.dart';
// import '../../AC_trades/models/total_position_trade_action_request.dart';
// import '../../AC_trades/models/total_position_trade_action_response.dart';
// import '../../ZH_analysisUnsettledRecentBuy/models/analytics_unsettled_recent_buy_table_request.dart';
// import '../../ZH_analysisUnsettledRecentBuy/models/analytics_unsettled_recent_buy_table_response.dart';
// import '../../AB_ladder/models/update_ladder_request.dart';
// import '../../AB_ladder/models/update_ladder_response.dart';
// import '../../ZR_allocation/models/update_stock_allocated_amount_request.dart';
// import '../../ZR_allocation/models/update_stock_allocated_amount_response.dart';
// import '../../AB_ladder/models/user_ladder_download_csv_response.dart';
// import '../../AD_orders/models/user_order_download_csv_response.dart';
// import '../../AA_positions/models/user_position_download_csv_response.dart';
// import '../../ZG_signupEmail/models/verify_email_otp_request.dart';
// import '../../ZG_signupEmail/models/verify_email_otp_response.dart';
// import '../../ZG_signupEmail/models/verify_email_request.dart';
// import '../../ZG_signupEmail/models/verify_email_response.dart';

// class ApiDataProvider {
//   static const baseUrl = ApiConstant.baseUrl;
//   static const baseUrl1 = ApiConstant.baseUrl1;
//   static const baseUrl2 = ApiConstant.baseUrl2;

//   AppModule get appModule => AppModule();

//   Future<String> _generateToken() async {
//     try {
//       var accessToken = "";
//       var url = Uri.parse('${baseUrl}generateToken/');
//       var payload = json.encode({
//         "clientID": ApiConstant.clientID,
//         "secretKey": ApiConstant.secretKey,
//       });
//       var response = await http.post(
//         url,
//         body: payload,
//         headers: {
//           "Content-Type": "application/json",
//         },
//       );
//       print("hust${response.body}");
//       if (response.statusCode == 200) {
//         dynamic apiResponse = jsonDecode(response.body);
//         if (apiResponse["status"] == true) {
//           accessToken = apiResponse["token"];
//         }
//       }
//       return accessToken;
//     } catch (e) {
//       print("access token error$e");
//       return "";
//     }
//   }

//   Future<LoginUserResponse?> getLoginUser(
//       LoginUserRequest getLoginUserRequest) async {
//     try {
//       var accessToken = await _generateToken();
//       print("accessToken$accessToken");
//       if (accessToken.isEmpty) {
//         return LoginUserResponse(
//           message: appModule.dataStrings.genericError,
//         );
//       } else {
//         var url = Uri.parse("${baseUrl}login/");
//         var payload = json.encode(
//           {
//             "useremail": getLoginUserRequest.useremail,
//             "password": getLoginUserRequest.password,
//           },
//         );
//         print("frmafgsg$payload");
//         var response = await http.post(
//           url,
//           body: payload,
//           headers: {
//             "Content-Type": "application/json",
//             ApiConstant.authorizationHeaderKeyName: accessToken,
//           },
//         );
//         print("objectrestted: ${response.statusCode}");
//         print("object${response.body}");
//         dynamic apiResponse = jsonDecode(response.body);
//         return LoginUserResponse.fromJson(apiResponse);
//       }
//     } catch (e) {
//       print("hello world$e");
//       return LoginUserResponse(
//         data: null,
//         message: e.toString(),
//       );
//     }
//   }

//   // Future<GetWebSocketUserLoginResponse?> getWebSocketUserLogin(
//   //     GetWebSocketUserLoginRequest getWebSocketUserLoginRequest) async {
//   //   try {
//   //     var accessToken = await _generateToken();
//   //     if (accessToken.isEmpty) {
//   //       return null;
//   //     } else {
//   //       var url = Uri.parse("${baseUrl}getAmountAllocationStock/");
//   //       var payload =
//   //           json.encode({"reg_id": getWebSocketUserLoginRequest.stockId});
//   //       var response = await http. (
//   //         url,
//   //         body: payload,
//   //         headers: {
//   //           "Content-Type": "application/json",
//   //           ApiConstant.authorizationHeaderKeyName: accessToken,
//   //         },
//   //       );
//   //       print("getAmountAllocationStock123$payload");
//   //       if (response.statusCode == 200) {
//   //         print("objectZero123:${response.body}");
//   //         final apiResponse = json.decode(response.body);
//   //         return GetWebSocketUserLoginResponse.fromJson(apiResponse);
//   //       }
//   //     }
//   //   } catch (e) {
//   //     return null;
//   //   }
//   //   return null;
//   // }

  

 

 

 

  

 

  
 

  

  

//   Future<int> getUserID() async {
//     final pref = await SharedPreferences.getInstance();
//     final userId = pref.getInt("reg_id") ?? 0;
//     return userId;
//   }

//   // Future<int> otp() async {
//   //   final pref = await SharedPreferences.getInstance();
//   //   final otp = pref.getInt("reg_id") ?? 0;
//   //   return otp;
//   // }

  

//   Future<DownloadAsCSVResponse?> downloadAsCSV() async {
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var url = Uri.parse("$baseUrl2$userId/ladder/csv");
//         var response = await http.get(url, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("goodfame${response.body}");
//         if (response.statusCode == 200) {
//           return DownloadAsCSVResponse.fromJson(jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

  

 

//   Future<CreateUserActivityResponse?> createUserActivity(
//       CreateUserActivityRequest createUserActivityRequest) async {
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var url = Uri.parse("$baseUrl$userId/activity");
//         var payload = json.encode(createUserActivityRequest.toJson());
//         var response = await http.post(url, body: payload, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("gaigaij: ${response.statusCode}");
//         print("gaigaij: ${response.body}");
//         if (response.statusCode == 200) {
//           return CreateUserActivityResponse.fromJson(jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<GetUserActivityResponse?> getUserActivity() async {
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var url = Uri.parse("$baseUrl$userId/activity");
//         var response = await http.get(url, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("dusktiol: ${response.statusCode}");
//         print("dawnm: ${response.body}");
//         if (response.statusCode == 200) {
//           return GetUserActivityResponse.fromJson(jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

  

  

  

 

  

//   Future<CreateStockOrderListResponse?> createStockOrderList(
//       CreateStockOrderListRequest createStockOrderListRequest) async {
//     print("aldgnasn");
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var payload = json.encode(createStockOrderListRequest.toJson());
//         print("loadpay:$payload");
//         var url = Uri.parse("$baseUrl$userId/ladder/order");
//         var response = await http.post(url, body: payload, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("frmaalsfkn:${response.body}");
//         if (response.statusCode == 200) {
//           return CreateStockOrderListResponse.fromJson(
//               jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<CreateTradesResponse?> createTradesResponse(
//       CreateTradesRequest createTradesRequest) async {
//     print("skdjngndfaxcm");
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();

//         var url = Uri.parse("$baseUrl$userId/ladder/order/trad");
//         var payload = json.encode(createTradesRequest.toJson());
//         var response = await http.post(url, body: payload, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("frametext${response.body}");
//         if (response.statusCode == 200) {
//           return CreateTradesResponse.fromJson(jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<GetTradesResponse?> getTrades() async {
//     print("skdjngndfaxcm");
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var url = Uri.parse("$baseUrl$userId/ladder/order/trad");
//         var response = await http.get(url, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("frametext${response.body}");
//         if (response.statusCode == 200) {
//           return GetTradesResponse.fromJson(jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<CreateTempExecutedTradResponse?> createTempExecutedTrad(
//       CreateTempExecutedTradRequest createTempExecutedTradRequest) async {
//     print("skdjngndfaxcm");
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();

//         var url = Uri.parse("$baseUrl$userId/ladder/order/temp/trad");
//         var payload = json.encode(createTempExecutedTradRequest.toJson());
//         print("drum$payload");
//         var response = await http.post(url, body: payload, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("frametext4:${response.body}");

//         if (response.statusCode == 201) {
//           return CreateTempExecutedTradResponse.fromJson(
//               jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<GetAllTempExecutedTradResponse?> getAllTempExecutedTrad() async {
//     print("skdjngndfaxcm");
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(appModule.dataStrings.genericError);
//       } else {
//         final userId = await getUserID();
//         var url = Uri.parse("$baseUrl$userId/ladder/order/temp/trad");
//         var response = await http.get(url, headers: {
//           "Content-Type": "application/json",
//           ApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         print("frametext5:${response.body}");
//         if (response.statusCode == 200) {
//           return GetAllTempExecutedTradResponse.fromJson(
//               jsonDecode(response.body));
//         }
//         throw Exception(appModule.dataStrings.genericError);
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

  
 

 

  

  

  

  

  

 

  
// }
