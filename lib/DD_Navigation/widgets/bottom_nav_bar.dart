import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:provider/provider.dart';

import '../../F_funds/screens/addFunds.dart';
import '../../ZH_analysis/screens/select_analysis_type.dart';
import '../../ZZZZY_tradingMainPage/screens/main_page.dart';
import '../../ZI_search/screens/search_page.dart';
import 'package:flutter/material.dart';

import '../../global/constants/constants.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';

class BottomNavigationbar extends StatefulWidget {
  final int? bottomNavigatonIndex;
  final bool enableBackButton;
  final bool enableMenuButton;
  final int goToIndex;
  final Function? updateIndex;
  final bool initiallyExpanded;
  final String selectedTicker;

  const BottomNavigationbar({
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
  State<BottomNavigationbar> createState() => _BottomNavigationbarState();
}

class _BottomNavigationbarState extends State<BottomNavigationbar> {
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
        SelectAnalysisType(),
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
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: Column(
        children: [
          Expanded(
            child: pages[selectedIndex],
          ),
          Consumer<ThemeProvider>(builder: (context, value, child) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: const Alignment(0, -0.1),
                  colors: value.defaultTheme
                      ? [kPrimaryTextColor.withOpacity(0), kPrimaryColor]
                      : [
                          kBackgroundColor.withOpacity(0),
                          kBackgroundColor,
                        ],
                ),
              ),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                unselectedItemColor: Colors.white60,
                selectedItemColor: Color(0xFF0099CC),
                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(
                      Icons.account_balance_wallet_outlined,
                    ),
                    label: 'Add Funds',
                    backgroundColor: kSecondaryTextColor,
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset("lib/global/assets/logos/ladder.png",
                        width: 25,
                        color: value.defaultTheme
                            ? kSecondaryColor
                            : selectedIndex == 1
                                ? Color(0xFF0099CC)
                                : Colors.white60),
                    label: 'Create ladder',
                    backgroundColor: Colors.white,
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset("lib/global/assets/icons/suitcase.png",
                        width: 25,
                        color: value.defaultTheme
                            ? kSecondaryColor
                            : selectedIndex == 2
                                ? Color(0xFF0099CC)
                                : Colors.white60),
                    // ),
                    label: 'Trade',
                    backgroundColor: kSecondaryTextColor,
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(
                        "lib/global/assets/icons/data-analytics-icon.png",
                        width: 25,
                        color: value.defaultTheme
                            ? kSecondaryTextColor
                            : selectedIndex == 3
                                ? Color(0xFF0099CC)
                                : Colors.white60),
                    // ),
                    label: 'Analytics',
                    backgroundColor: kSecondaryTextColor,
                  ),
                ],
                currentIndex: selectedIndex,
                onTap: _onItemTapped,
              ),
            );
          }),
        ],
      ),
    );
  }
}
