import 'package:dozen_diamond/F_Funds/models/account_detail_response.dart';
import 'package:flutter/material.dart';

import '../services/funds_rest_api_service.dart';

class FundsProvider extends ChangeNotifier {
  bool _isLoading = true;
  AccountDetailResponse? _accountDetails;

  bool get isLoading => _isLoading;
  AccountDetailResponse? get accountDetails => _accountDetails;

  set updateApiStatus(bool newStatus) {
    _isLoading = newStatus;
    notifyListeners();
  }

  void getAccountDetail() {
    try {
      FundsRestApiService().accountDetails().then((value) {
        if (value!.status!) {
          print('maccc ${value!.status!}');
          _accountDetails = value;
          updateApiStatus = false;
          notifyListeners();
        }
      });
    } catch (e) {
      print(e);
    }
  }
}
