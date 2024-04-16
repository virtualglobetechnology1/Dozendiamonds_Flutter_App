import 'package:dozen_diamond/AE_Activity/models/get_new_user_activity_response.dart';
import 'package:flutter/material.dart';

import '../services/activity_rest_api_service.dart';

class ActivityProvider extends ChangeNotifier {
  GetNewUserActivityResponse? _activities;
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  GetNewUserActivityResponse? get activities => _activities;

  void fetchActivities() {
    ActivityRestApiService().getNewUserActivity().then((res) {
      if (res?.status == true && res?.data != null) {
        _isLoading = false;
        _activities = res;
        notifyListeners();
      }
    });
  }
}
