import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/get_mpin_request.dart';
import '../models/get_mpin_response.dart';
import '../models/get_validate_mpin_request.dart';
import '../models/get_validate_mpin_response.dart';

class MpinRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();

  Future<GetMpinResponse?> getMpin(GetMpinRequest getMpinRequest) async {
    try {
      print("object786");
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return GetMpinResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        print("object687");
        var url = Uri.parse("${baseUrl}generateMpin/");
        var payload = json.encode(
          {
            "userId": getMpinRequest.userId,
            "mPinNo": getMpinRequest.mPinNo,
            "confirmMpinNo": getMpinRequest.confirmMpinNo,
          },
        );
        print("payload$payload");
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        print("response.body${response.body}");
        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return GetMpinResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return GetMpinResponse(
        message: e.toString(),
      );
    }
    return null;
  }

  Future<GetValidateMpinResponse?> getValidateMpin(
      GetValidateMpinRequest getValidateMpinRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        return GetValidateMpinResponse(
          message: appModule.dataStrings.genericError,
        );
      } else {
        var url = Uri.parse("${baseUrl}validateMpin/");
        var payload = json.encode(
          {
            "userId": getValidateMpinRequest.userId,
            "mPinNo": getValidateMpinRequest.mPinNo,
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
        if (response.statusCode == 200) {
          dynamic apiResponse = jsonDecode(response.body);
          return GetValidateMpinResponse().fromJson(apiResponse);
        }
      }
    } catch (e) {
      return GetValidateMpinResponse(
        message: e.toString(),
      );
    }
    return null;
  }
}
