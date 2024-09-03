import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../../global/constants/constants.dart';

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
  late NavigationProvider navigationProvider;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    return Consumer<ThemeProvider>(builder: (context, value, child) {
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
                        : navigationProvider.selectedIndex == 1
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
                        : navigationProvider.selectedIndex == 2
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
                        : navigationProvider.selectedIndex == 3
                            ? Color(0xFF0099CC)
                            : Colors.white60),
                // ),
                label: 'Analytics',
                backgroundColor: kSecondaryTextColor,
              ),
            ],
            currentIndex: navigationProvider.selectedIndex,
            onTap: (index) {
              navigationProvider.onItemTapped(index);
            }),
      );
    });
  }
}
