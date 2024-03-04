// //written by Saif

// import 'dart:convert';

// import 'package:dozen_diamond/createLadder/constants/http_api_constant.dart';
// import 'package:dozen_diamond/createLadder/constants/message_constant.dart';

// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// enum ResponseTypes {
//   CreationStockList;
// }

// class RestApiVersionSaif {
//   static const baseUrl = HttpApiConstant.baseUrl;
//   static const baseUrl1 = HttpApiConstant.baseUrl1;
//   static const baseUrl2 = HttpApiConstant.baseUrl2;
//   MessageConstant constMessage = MessageConstant();

//   //generating a token api
//   Future<String> _generateToken() async {
//     try {
//       var accessToken = "";
//       var url = Uri.parse('${baseUrl}generateToken/');
//       var payload = json.encode({
//         "clientID": HttpApiConstant.clientID,
//         "secretKey": HttpApiConstant.secretKey,
//       });
//       var response = await http.post(
//         url,
//         body: payload,
//         headers: {
//           "Content-Type": "application/json",
//         },
//       );
//       if (response.statusCode == 200) {
//         dynamic apiResponse = jsonDecode(response.body);
//         if (apiResponse["status"] == true) {
//           accessToken = apiResponse["token"];
//         }
//       }
//       return accessToken;
//     } catch (e) {
//       return "";
//     }
//   }

//   //get the user ID
//   Future<int> getUserID() async {
//     final pref = await SharedPreferences.getInstance();
//     final userId = pref.getInt("reg_id") ?? 0;
//     return userId;
//   }

//   //post API
//   Future<String> _postAPI(String uri) async {
//     try {
//       var accessToken = "";
//       var url = Uri.parse(uri);
//       var payload = json.encode({
//         "clientID": HttpApiConstant.clientID,
//         "secretkey": HttpApiConstant.secretKey
//       });
//       var response = await http.post(url, body: payload, headers: {
//         "Content-Type": "application/json",
//       });
//     } catch (e) {
//       throw e;
//     }
//   }

//   //get API
//   Future<ResponseTypes> getApi(String uri) async {
//     try {
//       var accessToken = await _generateToken();
//       if (accessToken.isEmpty) {
//         throw Exception(constMessage.genericError);
//       } else {
//         final userID = await getUserID();
//         var url = Uri.parse(uri);
//         var response = await http.get(url, headers: {
//           "Content-Type": "application/json",
//           HttpApiConstant.authorizationHeaderKeyName: accessToken,
//         });
//         if (response.statusCode == 200) {
//           return ResponseTypes.CreationStockList.jsonDecode(response.body);
//         } else {}
//       }
//     } catch (e) {}
//   }
//   //delete API
//   //put API
// }
