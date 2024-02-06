import 'dart:convert';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../../login/models/forgot_password_request.dart';
import '../../login/models/forgot_password_response.dart';
import '../../login/models/login_user_request.dart';
import '../../login/models/login_user_response.dart';

class LoginRestApiService {
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<ForgotPasswordResponse?> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      var accessToken = "";
      // await _generateToken();
      if (accessToken.isEmpty) {
        // throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/forgetpassword");
        var payload = json.encode(forgotPasswordRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        return ForgotPasswordResponse.fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginUserResponse?> getLoginUser(
      LoginUserRequest getLoginUserRequest) async {
    try {
      var accessToken = "";
      // await _generateToken();
      print("accessToken$accessToken");
      if (accessToken.isEmpty) {
        return LoginUserResponse(
            // message: appModule.dataStrings.genericError,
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
            ApiConstant.authorizationHeaderKeyName: accessToken,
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
        data: null,
        message: e.toString(),
      );
    }
  }
}
