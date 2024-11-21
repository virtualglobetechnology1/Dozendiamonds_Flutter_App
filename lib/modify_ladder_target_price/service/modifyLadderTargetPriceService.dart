// import 'dart:convert';

// import 'package:dozen_diamond/authentication/services/authentication_rest_api_service.dart';
// import 'package:dozen_diamond/create_ladder_detailed/constants/http_api_constant.dart';
// import 'package:dozen_diamond/global/constants/api_constants.dart';
// import 'package:dozen_diamond/global/constants/app_modules.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;

// class ModifyLadderTargetPriceService {
//   AuthenticationRestApiService authentication = AuthenticationRestApiService();
//   AppModule appModule = AppModule();
//   static const baseUrl_v2 = ApiConstant.baseUrl_v2;
//   static const baseUrl = ApiConstant.baseUrl;
//   static const baseUrl1 = ApiConstant.baseUrl1;
//   static const baseUrl2 = ApiConstant.baseUrl2;

//   Future<String> get _generateToken => authentication.generateToken();
//   Future<int> getUserID() async {
//     final pref = await SharedPreferences.getInstance();
//     final userId = pref.getInt("reg_id") ?? 0;
//     return userId;
//   }

//   Future<ModifyLadderTargetPriceResponse> changeTargetPrice(
//       ModifyLadderPriceRequest modifyLadderPriceRequest) async {
//     try {
//       var accessToken = await _generateToken;
//       var userId = await getUserID();
//       var url = Uri.parse("$baseUrl_v2$userId/modify_target_price");
//       var payload = jsonEncode(modifyLadderPriceRequest);
//       var response = await http.post(url, body: payload, headers: {
//         "Content-Type": "application/json",
//         HttpApiConstant.authorizationHeaderKeyName: accessToken,
//       });
//     } catch (e) {}
//   }
// }
