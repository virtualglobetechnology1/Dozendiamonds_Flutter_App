import 'package:dozen_diamond/screens/addFunds.dart';
import 'package:dozen_diamond/screens/new_screens/create_portfolio1.dart';
import 'package:dozen_diamond/screens/new_screens/main_page.dart';
import 'package:dozen_diamond/screens/new_screens/search_page.dart';
import 'package:dozen_diamond/screens/selected_stocks.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';
import '../screens/wallet.dart';
import 'nav_drawer.dart';

class BottomNavigationbar extends StatefulWidget {
  final int? switchIndex;

  final bool enableBackButton;
  final bool enableMenuButton;
  final int goToIndex;
  final Function? updateIndex;
  final bool initiallyExpanded;
  final String selectedTicker;
  const BottomNavigationbar({
    super.key,
    this.switchIndex,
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
        Wallet(),
        SearchPage(updateIndex: () {}, refreshProviderState: true),
        SelectedStocksPage(updateIndex: _onItemTapped),
        AddFunds(
          updateIndex: _onItemTapped,
        ),
        MainPage(
          enableBackButton: false,
          enableMenuButton: true,
          updateIndex: _onItemTapped,
          goToIndex: widget.goToIndex,
          initiallyExpanded: widget.initiallyExpanded,
          selectedTicker: widget.selectedTicker,
        )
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
    if (widget.switchIndex != null) {
      _onItemTapped(widget.switchIndex!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: const Alignment(0, -0.1),
            colors: [
              kBackgroundColor.withOpacity(0),
              kBackgroundColor,
            ],
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: kBackgroundColor,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(.60),
          items: [
            const BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                color: kSecondaryTextColor,
              ),
              label: 'Home',
              backgroundColor: kSecondaryTextColor,
            ),
            const BottomNavigationBarItem(
              icon: Icon(
                Icons.search,
                color: kSecondaryTextColor,
              ),
              label: 'Search',
              backgroundColor: kSecondaryTextColor,
            ),
            const BottomNavigationBarItem(
              icon: Icon(
                Icons.do_not_touch_sharp,
                color: kSecondaryTextColor,
              ),
              label: 'Select Stock',
              backgroundColor: kSecondaryTextColor,
            ),
            const BottomNavigationBarItem(
              icon: Icon(
                Icons.account_balance_wallet_outlined,
                color: kSecondaryTextColor,
              ),
              label: 'Add Funds',
              backgroundColor: kSecondaryTextColor,
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "lib/assets/icons/suitcase.png",
                width: 25,
                color: Colors.white,
              ),
              // ),
              label: 'Trade',
              backgroundColor: kSecondaryTextColor,
            ),
          ],
          currentIndex: selectedIndex,
          onTap: _onItemTapped,
        ),
      ),
      body: pages[selectedIndex],
    );
  }
}
