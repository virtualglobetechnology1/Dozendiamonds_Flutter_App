import 'package:dozen_diamond/AE_Activity/models/get_new_user_activity_response.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:flutter/material.dart';

import '../services/activity_rest_api_service.dart';

class ActivityProvider extends ChangeNotifier {
  GetNewUserActivityResponse? _activities;
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  GetNewUserActivityResponse? get activities => _activities;

  Future<bool> fetchActivities() async {
    try {
      GetNewUserActivityResponse? res =
          await ActivityRestApiService().getNewUserActivity();
      ApiStateProvider().resetApiRetry();
      if (res?.status == true && res?.data != null) {
        _isLoading = false;
        _activities = res;
        notifyListeners();
        return true;
      } else {
        throw HttpApiException(errorCode: 404);
      }
    } catch (e) {
      throw e;
    }
  }
}
