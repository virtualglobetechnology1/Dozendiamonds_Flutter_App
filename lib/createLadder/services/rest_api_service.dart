import 'dart:convert';
import 'package:dozen_diamond/ZB_accountInfoBar/models/get_account_details_response.dart';
import 'package:dozen_diamond/createLadder/constants/message_constant.dart';
import 'package:dozen_diamond/createLadder/models/copy_ladder_response.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_stock_list.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_parameter_values.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_stock_list_update_values_response.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_stock_list_with_parameters.dart';
import 'package:dozen_diamond/createLadder/models/ladder_details_response.dart';
import 'package:dozen_diamond/createLadder/models/requests/copy_ladder_request.dart';
import 'package:dozen_diamond/createLadder/models/requests/ladder_creation_parameter_values_request.dart';
import 'package:dozen_diamond/createLadder/models/requests/ladder_creation_stock_list_update_values_request.dart';
import 'package:dozen_diamond/createLadder/models/requests/ladder_details_request.dart';
import 'package:dozen_diamond/createLadder/models/reset_creation_stock_list.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/http_api_constant.dart';

class RestApiService {
  static const baseUrl = HttpApiConstant.baseUrl;
  static const baseUrl1 = HttpApiConstant.baseUrl1;
  static const baseUrl2 = HttpApiConstant.baseUrl2;
  MessageConstant constMessage = MessageConstant();

  Future<String> _generateToken() async {
    try {
      var accessToken = "";
      var url = Uri.parse('${baseUrl}generateToken/');
      var payload = json.encode({
        "clientID": HttpApiConstant.clientID,
        "secretKey": HttpApiConstant.secretKey,
      });
      var response = await http.post(
        url,
        body: payload,
        headers: {
          "Content-Type": "application/json",
        },
      );
      if (response.statusCode == 200) {
        dynamic apiResponse = jsonDecode(response.body);
        if (apiResponse["status"] == true) {
          accessToken = apiResponse["token"];
        }
      }
      return accessToken;
    } catch (e) {
      return "";
    }
  }

  Future<int> getUserID() async {
    final pref = await SharedPreferences.getInstance();
    final userId = pref.getInt("reg_id") ?? 0;
    return userId;
  }

  Future<LadderCreationStockListWithParameters?>
      getUserStockAndLadderWithParameters() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/get-ladder-creation-stock-list");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          HttpApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          print(" body of your user response is :${response.body}");
          return LadderCreationStockListWithParameters()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<LadderCreationStockList?> deleteUserStockFromCreationStockList(
      int? userClpID) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder-creation-parameter/delete");
        var payload = json.encode({"clp_id": userClpID});
        var response = await http.delete(url, body: payload, headers: {
          "Content-Type": "application/json",
          HttpApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return LadderCreationStockList.fromJson(jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ResetCreationStockList> resetCreationStockList() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder-creation-all-stock/reset");
        var response = await http.put(url, headers: {
          "Content-Type": "application/json",
          HttpApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return ResetCreationStockList.fromJson(jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

//update the ladder
  Future<LadderCreationStockListUpdateValuesResponse>
      updateLadderValuesForCreationStock(
          LadderCreationStockListUpdateValuesRequest
              ladderCreationStockListUpdateValuesRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/ladder-creation-parameter/update");
        var payload =
            json.encode(ladderCreationStockListUpdateValuesRequest.toJson());
        print("lets see the payload that we are sending $payload");
        var response = await http.put(
          url,
          body: payload,
          headers: {
            'Content-Type': 'application/json',
            HttpApiConstant.authorizationHeaderKeyName: accessToken
          },
        );
        if (response.statusCode == 200) {
          return LadderCreationStockListUpdateValuesResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      throw ("Updating the ladder values has an error $e");
    }
  }

  Future<LadderCreationParameterValues> getLadderPrices(
      LadderCreationParameterValuesRequest
          ladderCreationParameterValuesRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url =
            Uri.parse("$baseUrl$userId/get-ladder-creation-stock-parameters");
        var payload =
            jsonEncode({"clp_id": ladderCreationParameterValuesRequest.clpId});
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          HttpApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          print("Purchasing somethiong ${response.body}");
          return LadderCreationParameterValues.fromJson(
              jsonDecode(response.body));
        } else {
          print("something went wrong in else statement");
          throw Exception(constMessage.genericError);
        }
      }
    } catch (e) {
      print("something went wrong in the try block $e");
      rethrow;
    }
  }

  Future<GetUserAccountDetailsResponse?> getUserAccountDetails() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/account");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetUserAccountDetailsResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<LadderDetailsResponse> getLadderDetails(
      LadderDetailsRequest ladderDetailsRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw "Error occured in accessing the Token";
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/get-ladder-details");
        var payload = json.encode(ladderDetailsRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("Here is the reponse of your getLadderDetails ${response.body}");
        return LadderDetailsResponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      throw "Here is the Exception $e";
    }
  }

  Future<CopyLadderResponse> copyLadderParameters(
      CopyLadderRequest copyLadderRequest) async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw "error in generating a Token";
      } else {
        var userId = await getUserID();
        var url =
            Uri.parse("$baseUrl$userId/ladder-creation-parameter/replicate");
        var payload = json.encode(copyLadderRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken
        });
        if (response.statusCode == 200) {
          return CopyLadderResponse().fromJson(jsonDecode(response.body));
        } else {
          throw "Error in copyLadderResponse ${response.statusCode}";
        }
      }
    } catch (e) {
      throw "there is an error in copyLadderResponse $e";
    }
  }
}

//post api
// Future<T?> performApiRequest<T, R>(
//   String url,
//   R request,
// ) async {
//   try {
//     var accessToken = await _generateToken();
//     print("accessToken: $accessToken");
//     if (accessToken.isEmpty) {
//       return DefaultResponse(
//         message: appModule.dataStrings.genericError,
//       ) as T?;
//     } else {
//       var requestUrl = Uri.parse(url);
//       var payload = request.toJson();
//       var response = await http.post(
//         requestUrl,
//         body: json.encode(payload),
//         headers: {
//           "Content-Type": "application/json",
//           Constants.authorizationHeaderKeyName: accessToken,
//         },
//       );

//       print("Request payload: ${json.encode(payload)}");
//       print("Response body: ${response.body}");

//       dynamic apiResponse = jsonDecode(response.body);
//       return DefaultResponse.fromJson(apiResponse) as T?;
//     }
//   } catch (e) {
//     return DefaultResponse(
//       message: e.toString(),
//     ) as T?;
//   }
// }
