import 'dart:convert';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:http/http.dart' as http;

import 'package:dozen_diamond/Reusableconstantservices/notknown/app_modules.dart';
import 'package:dozen_diamond/global/constants/api_constants.dart';

import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/functions/http_api_helpers.dart';
import '../models/create_ladder_request.dart';
import '../models/create_ladder_response.dart';
import '../models/delete_ladder_request.dart';
import '../models/get_ladder_response.dart';
import '../models/get_position_by_id_response.dart';
import '../models/get_updated_laddder_status_request.dart';
import '../models/get_updated_ladder_status_response.dart';
import '../models/update_ladder_request.dart';
import '../models/update_ladder_response.dart';
import '../models/user_ladder_download_csv_response.dart';

class LadderRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<String> deleteLadder(DeleteLadderRequest deleteLadderRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(deleteLadderRequest.toJson());
        var response = await http.delete(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode != 204) {
          throw Exception(appModule.dataStrings.genericError);
        }
        return "Data has been deleted successfully";
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UpdateLadderResponse?> updateLadder(
      UpdateLadderRequest updateLadderRequest,
      {bool activateLadder = false,
      bool deactivateLadder = false}) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(updateLadderRequest.toJson());
        var response = await http.put(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return UpdateLadderResponse().fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          return UpdateLadderResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<CreateLadderResponse?> createLadder(
      CreateLadderRequest createLadderRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        print("hello");

        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(createLadderRequest.toJson());
        var response = await http.post(
          url,
          body: payload,
          headers: {
            "Content-Type": "application/json",
            ApiConstant.authorizationHeaderKeyName: accessToken,
          },
        );
        if (response.statusCode == 201) {
          return CreateLadderResponse().fromJson(jsonDecode(response.body));
        }
        if (response.statusCode == 409) {
          return CreateLadderResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<UserLadderDownloadCsvResponse?> userLadderDownloadCsv() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder/csv");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });

        if (httpStatusChecker(response)) {
          return UserLadderDownloadCsvResponse()
              .fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetUpdatedLadderStatusResponse?> getUpdatedLadderStatus(
      GetUpdatedLadderStatusRequest getUpdatedLadderStatusRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var payload = json.encode(getUpdatedLadderStatusRequest.toJson());
        var response = await http.patch(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        // http.Response response = http.Response('', 408);
        if (httpStatusChecker(response)) {
          return GetUpdatedLadderStatusResponse()
              .fromJson(jsonDecode(response.body));
        } else {
          throw HttpApiException(errorCode: 404);
        }
      }
    } catch (e) {
      throw e;
    }
  }

  Future<GetLadderResponse?> getLadder() async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl2$userId/ladder");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (httpStatusChecker(response)) {
          return GetLadderResponse().fromJson(jsonDecode(response.body));
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<GetPositionByIdResponse> getPositionById(int ladderId) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/position/exist?lad_id=$ladderId");
        var response = await http.get(url, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        if (response.statusCode == 200) {
          return GetPositionByIdResponse().fromJson(jsonDecode(response.body));
        } else if (response.statusCode == 400) {
          var apiResponse = jsonDecode(response.body);
          if (!apiResponse['status']) {
            return GetPositionByIdResponse()
                .fromJson(jsonDecode(response.body));
          } else {
            throw Exception(appModule.dataStrings.genericError);
          }
        }
        throw Exception(appModule.dataStrings.genericError);
      }
    } catch (e) {
      rethrow;
    }
  }
}
