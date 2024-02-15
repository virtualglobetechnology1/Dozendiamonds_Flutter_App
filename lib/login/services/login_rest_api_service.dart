import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../../login/models/forgot_password_request.dart';
import '../../login/models/forgot_password_response.dart';
import '../../login/models/login_user_request.dart';
import '../../login/models/login_user_response.dart';
import '../models/reset_password_link_request.dart';
import '../models/reset_password_link_response.dart';

class LoginRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();

  Future<ForgotPasswordResponse?> forgotPassword(
      ForgotPasswordRequest forgotPasswordRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/forgetpassword");
        var payload = json.encode(forgotPasswordRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        return ForgotPasswordResponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<ResetPasswordLinkResponse?> resetPasswordLink(
      ResetPasswordLinkRequest resetPasswordLinkRequest) async {
    print("zumba${resetPasswordLinkRequest.otp}");
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url =
            Uri.parse("$baseUrl/resetpassword/${resetPasswordLinkRequest.otp}");
        var payload = json.encode(resetPasswordLinkRequest.toJson());
        var response = await http.patch(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        return ResetPasswordLinkResponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginUserResponse?> getLoginUser(
      LoginUserRequest getLoginUserRequest) async {
    try {
      var accessToken = await _generateToken;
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
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        dynamic apiResponse = jsonDecode(response.body);
        return LoginUserResponse().fromJson(apiResponse);
      }
    } catch (e) {
      return LoginUserResponse(
        data: null,
        message: e.toString(),
      );
    }
  }
}
