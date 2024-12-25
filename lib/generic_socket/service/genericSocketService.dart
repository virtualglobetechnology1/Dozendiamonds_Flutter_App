import 'dart:convert';

import 'package:dozen_diamond/generic_socket/models/genericSocketModel.dart';

import '../../global/constants/app_modules.dart';
import '../../authentication/services/authentication_rest_api_service.dart';
import '../../global/constants/api_constants.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class GenericRestApiService {
  AuthenticationRestApiService authentication = AuthenticationRestApiService();
  AppModule appModule = AppModule();
  static const domainWs = ApiConstant.wsDomain;
  WebSocketChannel? _channel;

  Future<int> get _getUserID => authentication.getUserID();

  Future<bool> genericSocketRestService() async {
    try {
      var userId = await _getUserID;

      var url = Uri.parse("$domainWs/generic?userId=$userId");
      bool isBlocked = false;
      _channel = WebSocketChannel.connect(url);
      _channel!.stream.listen((event) {
        final decodedJson = jsonDecode(event) as Map<String, dynamic>;
        print("here is the event $event");
        GenericSocketResponse genericSocketResponse =
            GenericSocketResponse().fromJson(decodedJson);
        isBlocked = genericSocketResponse.isBlocked ?? false;
        print("in the condition of isBlocked $isBlocked");
      });
      print("here is the blockage $isBlocked");
      return isBlocked;
    } catch (e) {
      throw e;
    }
  }
}
