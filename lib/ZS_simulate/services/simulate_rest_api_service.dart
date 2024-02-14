import 'dart:convert';
import '../../Reusableconstantservices/notknown/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:http/http.dart' as http;

import '../models/simulate_stock_reponse.dart';
import '../models/simulate_stock_request.dart';

class SimulateRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const baseUrl = ApiConstant.baseUrl;
  static const baseUrl1 = ApiConstant.baseUrl1;
  static const baseUrl2 = ApiConstant.baseUrl2;

  Future<String> get _generateToken => authentication.generateToken();
  Future<int> get _getUserID => authentication.getUserID();

  Future<SimulateStockReponse?> simulateStock(
      SimulateStockRequest simulateStockRequest) async {
    try {
      var accessToken = await _generateToken;
      if (accessToken.isEmpty) {
        throw Exception(appModule.dataStrings.genericError);
      } else {
        final userId = await _getUserID;
        var url = Uri.parse("$baseUrl$userId/simulateStockPrice");
        var payload = json.encode(simulateStockRequest.toJson());
        var response = await http.post(url, body: payload, headers: {
          "Content-Type": "application/json",
          ApiConstant.authorizationHeaderKeyName: accessToken,
        });
        return SimulateStockReponse().fromJson(jsonDecode(response.body));
      }
    } catch (e) {
      rethrow;
    }
  }
}
