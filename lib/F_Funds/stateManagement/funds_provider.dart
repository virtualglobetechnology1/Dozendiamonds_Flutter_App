import 'package:dozen_diamond/F_Funds/models/account_cash_details_response.dart';
import 'package:dozen_diamond/F_Funds/models/account_detail_response.dart';
import 'package:dozen_diamond/F_Funds/models/get_ladders_funds_info_response.dart';
import 'package:dozen_diamond/F_Funds/models/get_user_account_details_respone_addFunds.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/F_Funds/services/funds_rest_api_service.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';

import '../../AB_Ladder/models/ladder_list_model.dart';

class FundsProvider extends ChangeNotifier {
  bool _isLoading = true;
  List<bool> _ladderExpansionControllers = [];

  AccountDetailResponse _accountDetails = AccountDetailResponse();

  AccountCashDetailsResponse _accountCashDetails = AccountCashDetailsResponse();
  PortfolioCashDetails _portfolioCashDetails = PortfolioCashDetails();

  AccountDetailResponse get accountDetails => _accountDetails;

  PortfolioCashDetails get portfolioCashDetails => _portfolioCashDetails;

  set updatePortfolioCashDetails(PortfolioCashDetails newValues) {
    _portfolioCashDetails = newValues;
    notifyListeners();
  }

  set initializeExpansionTileControllers(int i) {
    _ladderExpansionControllers.clear();
    for (int j = 0; j < i; j++) {
      _ladderExpansionControllers.add(true);
    }
  }

  bool get isLoading => _isLoading;
  AccountCashDetailsResponse? get accountCashDetails => _accountCashDetails;

  set updateApiStatus(bool newStatus) {
    _isLoading = newStatus;
    notifyListeners();
  }

  Future<void> callInitialApi() async {
    _isLoading = false;
    _accountCashDetails =
        (await FundsRestApiService().getAccountCashDetails())!;
    notifyListeners();
  }
}
