import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  int _previousSelectedIndex = 0;

  int get selectedIndex => _selectedIndex;
  int get previousSelectedIndex => _previousSelectedIndex;

  set selectedIndex(int value) {
    print("here is the value in the selectedIndex $value");
    previousSelectedIndex = selectedIndex;
    previousSelectedIndex--;
    _selectedIndex = value;
    notifyListeners();
  }

  set previousSelectedIndex(int index) {
    _previousSelectedIndex = index;
    notifyListeners();
  }

  bool _displayFilterDialog = true;

  bool get displayFilterDialog => _displayFilterDialog;

  set displayFilterDialog(bool value) {
    _displayFilterDialog = value;
    notifyListeners();
  }

  void onItemTapped(int index,
      {bool displayFilterDialogInPortfolioPage = true}) {
    displayFilterDialog = displayFilterDialogInPortfolioPage;
    previousSelectedIndex = selectedIndex;
    previousSelectedIndex--;
    selectedIndex = index;
    notifyListeners();
  }
}
