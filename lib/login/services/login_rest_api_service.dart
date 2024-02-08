import 'dart:convert';
import 'package:dozen_diamond/global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../../models/api_models/verify_email_request.dart';
import '../../models/api_models/verify_email_response.dart';
import '../models/forgot_password_request.dart';
import '../models/forgot_password_response.dart';
import '../models/login_user_request.dart';
import '../models/login_user_response.dart';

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

  Future<VerifyEmailResponse?> verifyEmail(
      VerifyEmailRequest verifyEmailRequest) async {
    try {
      var accessToken = "";
      // await _generateToken();
      if (accessToken.isEmpty) {
        // throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/resendotp");
        var payload = json.encode(verifyEmailRequest.toJson());
        print("drumsStick1: $payload");
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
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
