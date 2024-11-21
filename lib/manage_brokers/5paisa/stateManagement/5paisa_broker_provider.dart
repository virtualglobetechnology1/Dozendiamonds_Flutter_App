import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../global/models/http_api_exception.dart';

class PaachPaisaBrokersProvider extends ChangeNotifier {
  PaachPaisaBrokersProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  TextEditingController paachPaisaClientIdTextController = TextEditingController(text: "");
  TextEditingController paachPaisaApiKeyTextController = TextEditingController(text: "");
  TextEditingController paachPaisaTotpTextController = TextEditingController(text: "");
  TextEditingController paachPaisaPinTextController = TextEditingController(text: "");

  TextEditingController paachPaisaKeyTextController = TextEditingController(text: "");
  TextEditingController paachPaisaEncryKeyTextController = TextEditingController(text: "");

  String _paachPaisaClientIdFieldError = "";

  String get paachPaisaClientIdFieldError => _paachPaisaClientIdFieldError;

  set paachPaisaClientIdFieldError(String value) {
    _paachPaisaClientIdFieldError = value;
    notifyListeners();
  }

  String _paachPaisaApiKeyFieldError = "";

  String get paachPaisaApiKeyFieldError => _paachPaisaApiKeyFieldError;

  set paachPaisaApiKeyFieldError(String value) {
    _paachPaisaApiKeyFieldError = value;
    notifyListeners();
  }

  String _paachPaisaTotpFieldError = "";

  String get paachPaisaTotpFieldError => _paachPaisaTotpFieldError;

  set paachPaisaTotpFieldError(String value) {
    _paachPaisaTotpFieldError = value;
    notifyListeners();
  }

  String _paachPaisaPinFieldError = "";

  String get paachPaisaPinFieldError => _paachPaisaPinFieldError;

  set paachPaisaPinFieldError(String value) {
    _paachPaisaPinFieldError = value;
    notifyListeners();
  }

  String _paachPaisaKeyFieldError = "";

  String get paachPaisaKeyFieldError => _paachPaisaKeyFieldError;

  set paachPaisaKeyFieldError(String value) {
    _paachPaisaKeyFieldError = value;
    notifyListeners();
  }

  String _paachPaisaEncryKeyFieldError = "";

  String get paachPaisaEncryKeyFieldError => _paachPaisaEncryKeyFieldError;

  set paachPaisaEncryKeyFieldError(String value) {
    _paachPaisaEncryKeyFieldError = value;
    notifyListeners();
  }

  Future<bool> sendPaachPaisaOtp() async {
    try {

      Map<String, dynamic> request = {
        "": paachPaisaClientIdTextController.text,
        "": paachPaisaApiKeyTextController.text,
        "": paachPaisaTotpTextController.text,
        "": paachPaisaPinTextController.text,
      };

      // KotakNeoOtpResponse? res =
      // await SmcRestApiService().sendSmcOtp(request);



      // if(res.message!.toLowerCase() == "success") {
      //   // otpResponse = res;
      //   Fluttertoast.showToast(msg: res.message ?? "");
      //   return true;
      // } else {
      //   return false;
      // }

      return false;

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }

  Future<bool> doPaachPaisaLogin() async {
    try {

      Map<String, dynamic> request = {
        "Key": paachPaisaKeyTextController.text,
        "EncryKey": paachPaisaEncryKeyTextController.text

      };

      // KotakNeoLoginResponse? res =
      // await SmcRestApiService().doSmcLogin(request);



      // if(res.message!.toLowerCase() == "success") {
      //   Fluttertoast.showToast(msg: res.message ?? "");
      //   return true;
      // } else {
      //   return false;
      // }

      return false;

    } on HttpApiException catch (err) {
      print(err.errorSuggestion);
      print(err.errorTitle);
      print(err.errorCode);
      Fluttertoast.showToast(msg: err.errorTitle);
      return false;
    }
  }
}