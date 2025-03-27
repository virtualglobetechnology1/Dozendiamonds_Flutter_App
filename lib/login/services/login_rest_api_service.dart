import 'dart:convert';

import 'package:dozen_diamond/global/constants/shared_preferences_manager.dart';

import '../../global/constants/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../../global/functions/http_api_helpers.dart';
import '../../global/models/http_api_exception.dart';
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

      var url = Uri.parse("${baseUrl}forgetpassword");
      // var url = Uri.parse("https://api-app.dozendiamonds.com/user/forgetpassword");
      var payload = json.encode(forgotPasswordRequest.toJson());
      var response = await http.post(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      if (httpStatusChecker(response)) {
        return ForgotPasswordResponse().fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<ResetPasswordLinkResponse?> resetPasswordLink(
      ResetPasswordLinkRequest resetPasswordLinkRequest) async {
    try {
      var accessToken = await _generateToken;

      var url =
          Uri.parse("$baseUrl/resetpassword/${resetPasswordLinkRequest.otp}");
      var payload = json.encode(resetPasswordLinkRequest.toJson());
      var response = await http.patch(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      if (httpStatusChecker(response)) {
        return ResetPasswordLinkResponse().fromJson(jsonDecode(response.body));
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<LoginUserResponse?> getLoginUser(
      LoginUserRequest getLoginUserRequest) async {
    try {
      var accessToken = await _generateToken;
      print("here is the accesstoken ${accessToken}");
      var url = Uri.parse("${baseUrl}login/");

      String fcmToken = await SharedPreferenceManager.getFCMToken() ?? "";
      var payload = json.encode(
        {
          "useremail": getLoginUserRequest.useremail,
          "password": getLoginUserRequest.password,
          "fcm_token": fcmToken,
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
      if (httpStatusChecker(response)) {
        dynamic apiResponse = jsonDecode(response.body);

        LoginUserResponse data = LoginUserResponse().fromJson(apiResponse);

        print("before saving issuper");
        print(data.data!.isSuper);
        SharedPreferenceManager.saveIsSuper(data.data!.isSuper ?? false);

        return LoginUserResponse().fromJson(apiResponse);
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }

  Future<bool> verifyOtpForResetPassword(
      Map<String, dynamic>? requestBody) async {
    try {
      var accessToken = await _generateToken;

      // var payload = json.encode(partialOrderGenerationRequest.toJson());
      var payload = json.encode(requestBody);
      print(payload);

      var url = Uri.parse("${baseUrl}verifyOtpForResetPassword");
      var response = await http.post(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      print(response.body);
      if (httpStatusChecker(response)) {
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }


  Future<bool> resetPassword(
      Map<String, dynamic>? requestBody) async {
    try {
      var accessToken = await _generateToken;

      // var payload = json.encode(partialOrderGenerationRequest.toJson());
      var payload = json.encode(requestBody);
      print(payload);

      var url = Uri.parse("${baseUrl}resetPassword");
      var response = await http.post(url, body: payload, headers: {
        "Content-Type": "application/json",
        ApiConstant.authorizationHeaderKeyName: accessToken,
      });
      print(response.body);
      if (httpStatusChecker(response)) {
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
