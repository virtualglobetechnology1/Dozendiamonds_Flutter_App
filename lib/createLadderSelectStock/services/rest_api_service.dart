import 'dart:convert';
import 'package:dozen_diamond/createLadderSelectStock/constants/message_constant.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/api_models/get_user_stock_and_ladder_response.dart';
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

  Future<GetUserStockAndLadderResponse?> getUserStockAndLadder() async {
    try {
      var accessToken = await _generateToken();
      if (accessToken.isEmpty) {
        throw Exception(constMessage.genericError);
      } else {
        final userId = await getUserID();
        var url = Uri.parse("$baseUrl$userId/get-selected-stocks-with-ladders");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          HttpApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return GetUserStockAndLadderResponse.fromJson(
              jsonDecode(response.body));
        }
        throw Exception(constMessage.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
