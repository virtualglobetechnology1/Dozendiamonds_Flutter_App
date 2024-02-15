import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/verify_email_otp_request.dart';
import '../models/verify_email_otp_response.dart';
import '../models/verify_email_request.dart';
import '../models/verify_email_response.dart';

class SignupEmailRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();

  Future<VerifyEmailResponse?> verifyEmail(
      VerifyEmailRequest verifyEmailRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url = Uri.parse("$baseUrl/resendotp");
        var payload = json.encode(verifyEmailRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return VerifyEmailResponse().fromJson(jsonDecode(response.body));
        } else {
          return VerifyEmailResponse().fromJson(jsonDecode(response.body));
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<VerifyEmailOtpResponse?> verifyEmailOtp(
      VerifyEmailOtpRequest verifyEmailOtpRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        var url =
            Uri.parse("$baseUrl/emailverify/${verifyEmailOtpRequest.otp}");
        var response = await http.patch(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        return VerifyEmailOtpResponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }
}
