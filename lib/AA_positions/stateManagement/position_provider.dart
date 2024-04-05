import 'package:flutter/material.dart';

import '../models/get_all_position_response.dart';
import '../services/positions_rest_api_service.dart';

class PositionProvider extends ChangeNotifier {
  GetAllPositionResponse? _positions;
  List<bool> _positionVisible = [];
  bool _isLoading = true;

  GetAllPositionResponse? get positions => _positions;
  List<bool> get positionVisible => _positionVisible;
  bool get isLoading => _isLoading;

  void fetchPositions() {
    try {
      PositionRestApiService().getAllPosition().then((res) {
        if (res?.status == true && res?.data != null) {
          _isLoading = false;
          _positions = res!;
          defaultVisibilitySOfPositionBtns = res.data!.length;
          notifyListeners();
        }
      });
    } catch (e) {}
  }

  set defaultVisibilitySOfPositionBtns(int i) {
    _positionVisible.clear();
    for (int j = 0; j < i; j++) {
      _positionVisible.add(false);
    }
  }

  set updatePositionBtnVisibilityAtIndex(int i) {
    _positionVisible[i] = !_positionVisible[i];
    for (int j = 0; j < _positionVisible.length; j++) {
      if (i != j) {
        _positionVisible[j] = false;
      }
    }
    notifyListeners();
  }

  set disableVisibilityPositionBtnAtIndex(int i) {
    _positionVisible[i] = false;
    notifyListeners();
  }
}
