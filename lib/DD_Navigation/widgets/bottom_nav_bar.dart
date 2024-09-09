import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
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

    return Container(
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
          type: BottomNavigationBarType.fixed,
          unselectedItemColor: Colors.white60,
          selectedItemColor: Color.fromARGB(255, 136, 174, 186),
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
                  color: navigationProvider.selectedIndex == 3
                      ? Color(0xFF0099CC)
                      : Colors.white60),
              label: 'Create ladder',
              backgroundColor: Colors.white,
            ),
            BottomNavigationBarItem(
              icon: Image.asset("lib/global/assets/icons/suitcase.png",
                  width: 25,
                  color: navigationProvider.selectedIndex == 1
                      ? Color(0xFF0099CC)
                      : Colors.white60),
              label: 'Trade',
              backgroundColor: kSecondaryTextColor,
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                  "lib/global/assets/icons/data-analytics-icon.png",
                  width: 25,
                  color: navigationProvider.selectedIndex == 2
                      ? Color(0xFF0099CC)
                      : Colors.white60),
              label: 'Analytics',
              backgroundColor: kSecondaryTextColor,
            ),
          ],
          currentIndex: navigationProvider.selectedIndex >= 4
              ? 1
              : navigationProvider.selectedIndex,
          onTap: (index) {
            // Map the visual index to the actual desired index
            int mappedIndex;
            switch (index) {
              case 0:
                mappedIndex = 0; // 'Add Funds'
                break;
              case 1:
                mappedIndex = 3; // 'Create Ladder' mapped to index 3
                break;
              case 2:
                mappedIndex = 1; // 'Trade' mapped to index 1
                break;
              case 3:
                mappedIndex = 2; // 'Analytics' mapped to index 2
                break;
              default:
                mappedIndex = 0;
            }

            // Use the mapped index
            navigationProvider.onItemTapped(mappedIndex);
          },
        ));
  }
}
