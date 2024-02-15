import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../models/get_new_user_activity_response.dart';

class ActivityRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<GetNewUserActivityResponse?> getNewUserActivity() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/activity");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        print("dusktiol: ${response.statusCode}");
        print("dawnm: ${response.body}");
        if (response.statusCode == 200) {
          return GetNewUserActivityResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
