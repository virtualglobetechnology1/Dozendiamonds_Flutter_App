import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  set selectedIndex(int value) {
    _selectedIndex = value;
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
    selectedIndex = index;
    notifyListeners();
  }
}
