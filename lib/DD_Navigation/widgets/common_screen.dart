// import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
// import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';

import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
import 'package:dozen_diamond/F_Funds/screens/addFunds.dart';
import 'package:dozen_diamond/ZH_Analysis/screens/select_analysis_type.dart';
import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:dozen_diamond/ZI_Search/screens/stock_by_sector_page.dart';
import 'package:dozen_diamond/create_ladder_detailed/screens/createladderSelectStock.dart';
import 'package:dozen_diamond/create_ladder_detailed/screens/createladder_step2.dart';
import 'package:dozen_diamond/create_ladder_detailed/screens/createladder_step3.dart';
import 'package:dozen_diamond/create_ladder_detailed/screens/createladder_step4.dart';
import 'package:dozen_diamond/global/constants/data_string.dart';
import 'package:dozen_diamond/global/services/socket_manager.dart';
import 'package:dozen_diamond/ladder_add_or_withdraw_cash/screens/ladder_add_or_withdraw_cash_screen.dart';
import 'package:dozen_diamond/merge_ladder/screens/merge_ladder_screen.dart';
import 'package:provider/provider.dart';

import '../../ZZZZY_TradingMainPage/screens/main_page.dart';

import 'package:flutter/material.dart';

import '../../broker_info/screens/broker_info_screen.dart';
import '../../create_ladder_easy/create_ladder_easy_main.dart';
import '../../manage_brokers/screens/broker_setup_successfull.dart';
import '../../modify_ladder_target_price/screen/adjust_order_size_screen.dart';
import '../../modify_ladder_target_price/screen/adjust_step_size_screen.dart';
import '../../modify_ladder_target_price/screen/adjust_target_price_screen.dart';
import '../../move_funds_to_ladder/screens/move_funds_to_ladder_screen.dart';
import '../../replicate_or_reduce/screens/replicate_or_reduce_screen.dart';
import '../../socket_manager/stateManagement/web_socket_service_provider.dart';
import '../../watchlist/screens/watchlist_screen.dart';
import './bottom_nav_bar.dart';
import './nav_drawer.dart';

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
  DataStrings dataStrings = DataStrings();
  bool displayFilterDialog = true;

  late NavigationProvider navigationProvider;

  List get pages => [
        AddFunds(
          updateIndex: navigationProvider.onItemTapped,
          isAuthenticationPresent: true,
        ),
        MainPage(
          enableBackButton: false,
          enableMenuButton: true,
          updateIndex: navigationProvider.onItemTapped,
          goToIndex: widget.goToIndex,
          initiallyExpanded: widget.initiallyExpanded,
          selectedTicker: widget.selectedTicker,
        ),
        SelectAnalysisType(),
        SearchPage(updateIndex: () {}, refreshProviderState: true),
        CreateLadderSelectStock(),
        CreateLadder2(),
        CreateLadder3(),
        CreateLadder4(),
        CreateLadderEasyMain(),
        StockBySectorPage(
          refreshProviderState: true,
        ),
        LadderAddOrWithdrawCashScreen(),
        MergeLadderScreen(),
        BrokerSetupSuccessfull(),
        ReplicateOrReduceScreen(), // 13
        ModifyLadderTargetPriceScreen(), // 14
        AdjustStepSizeScreen(), // 15
        AdjustOrderSizeScreen(), // 16
        MoveFundsToLadderScreen(), // 17
        WatchlistScreen(
          updateIndex: navigationProvider.onItemTapped,
          isAuthenticationPresent: true,
        ), // 18
        BrokerInfoScreen() // 19
      ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Start the API fetching service when the home screen is shown
      Provider.of<WebSocketServiceProvider>(context, listen: false).startFetching();
    });
  }

  @override
  Widget build(BuildContext context) {
    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    return Scaffold(
      backgroundColor: Color(0xFF15181F),
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: Stack(children: [
        Column(
          children: [
            Expanded(
              child: pages[navigationProvider.selectedIndex], // Main content
            ),
            const BottomNavigationbar(), // Bottom navigation bar
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("${dataStrings.version}",
              style: TextStyle(
                  fontSize: 22,
                color: Colors.white
              )),
        ),
      ]),
    );
  }
}
