import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:provider/provider.dart';

import '../../F_funds/screens/addFunds.dart';
// import '../../ZZZZZ_notUsed/screens/create_portfolio1.dart';
import '../../ZH_analysis/screens/select_analysis_type.dart';
import '../../ZZZZY_tradingMainPage/screens/main_page.dart';
import '../../ZI_search/screens/search_page.dart';
// import '../../ZZZZZ_notUsed/screens/selected_stocks.dart';
import 'package:flutter/material.dart';

import './bottom_nav_bar.dart';

class CommonScreen extends StatefulWidget {
  final int? bottomNavigatonIndex;

  final bool enableBackButton;
  final bool enableMenuButton;
  final int goToIndex;
  final Function? updateIndex;
  final bool initiallyExpanded;
  final String selectedTicker;
  const CommonScreen({
    super.key,
    this.bottomNavigatonIndex,
    this.enableBackButton = false,
    this.enableMenuButton = true,
    this.goToIndex = 0,
    this.updateIndex,
    this.initiallyExpanded = true,
    this.selectedTicker = "Select ticker",
  });

  @override
  State<CommonScreen> createState() => _CommonScreenState();
}

class _CommonScreenState extends State<CommonScreen> {
  int selectedIndex = 0;

  bool displayFilterDialog = true;

  List get pages => [
        AddFunds(
          updateIndex: _onItemTapped,
          isAuthenticationPresent: true,
        ),
        SearchPage(updateIndex: () {}, refreshProviderState: true),

        MainPage(
          enableBackButton: false,
          enableMenuButton: true,
          updateIndex: _onItemTapped,
          goToIndex: widget.goToIndex,
          initiallyExpanded: widget.initiallyExpanded,
          selectedTicker: widget.selectedTicker,
        ),
        SelectAnalysisType()
        // FinalPage(
        //   updateIndex: _onItemTapped,
        // ),
      ];

  void _onItemTapped(int index,
      {bool displayFilterDialogInPortfolioPage = true}) {
    displayFilterDialog = displayFilterDialogInPortfolioPage;
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    if (widget.bottomNavigatonIndex != null) {
      _onItemTapped(widget.bottomNavigatonIndex!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationbar();
  }
}
