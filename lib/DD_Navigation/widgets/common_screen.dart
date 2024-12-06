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
import 'package:dozen_diamond/ladder_add_or_withdraw_cash/screens/ladder_add_or_withdraw_cash_screen.dart';
import 'package:dozen_diamond/merge_ladder/screens/merge_ladder_screen.dart';
import 'package:provider/provider.dart';

// import '../../AA_positions/screens/position_tab.dart';
// import '../../AB_Ladder/screens/ladder_tab.dart';
// import '../../AC_trades/screens/modify_trade.dart';
// import '../../AC_trades/screens/trade_tab.dart';
// import '../../AD_Orders/screens/modify_orders.dart';
// import '../../AD_Orders/screens/orders_tab.dart';
// import '../../AE_Activity/screens/activity_tab.dart';
// import '../../createLadder/screens/createladderSelectStock.dart';
// import '../../createLadder/screens/createladder_step2.dart';
// import '../../createLadder/screens/createladder_step3.dart';
// import '../../createLadder/screens/createladder_step4.dart';
// import '../../F_Funds/screens/aboutPaperCash.dart';
// import '../../F_Funds/screens/addFunds.dart';
// import '../../F_Funds/screens/withdrawFunds.dart';
// import '../../login/screens/forgot_password_screen.dart';
// import '../../login/screens/login_page.dart';
// import '../../Settings/screens/multiple_ladder_creation_setting.dart';
// import '../../Settings/screens/notification_page1.dart';
// import '../../Settings/screens/push_notification_page.dart';
// import '../../Settings/screens/settings_page.dart';
// import '../../Settings/screens/support_app_page.dart';
// import '../../Settings/screens/switch_trade_options.dart';
// import '../../Settings/screens/theme_screen.dart';
// import '../../Settings/screens/trading_options_info.dart';
// import '../../Settings/screens/unused_code_old.dart';
// import '../../ZH_Analysis/screens/select_analysis_type.dart';
// import '../../ZH_analysisAlpha/screens/analysis_alpha.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/analysisDifferentialCostVsNOS.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/analysisPriceVsNOS.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/analysisPriceVsValue.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/analysisValueVsNOS.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/averageCostVsNOS.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/averageCostVsPrice.dart';
// import '../../ZH_analysisPriceVsNumberOfStocks/screens/extraCashVsPrice.dart';
// import '../../ZH_analysisProfitVsPrice/screens/analysis_profit_vs_price.dart';
// import '../../ZH_analysisSettledClosestTrade/screens/analysis_settled_closest_trade.dart';
// import '../../ZH_analysisSettledRecentTrade/screens/analysis_settled_recent_trade.dart';
// import '../../ZH_analysisTradeAnalytics/screens/analysis_trade_analytics.dart';
// import '../../ZH_analysisUnsettledClosestBuy/screens/analysis_unsettled_closest_buy.dart';
// import '../../ZH_analysisUnsettledRecentBuy/screens/analysis_unsettled_recent_buy.dart';
// import '../../ZI_Search/screens/search_page.dart';
// import '../../ZI_Search/screens/sector_wise_stock_dialog.dart';
// import '../../ZI_Search/screens/stock_by_sector_page.dart';
// import '../../ZL_Register/screens/signup_page.dart';
// import '../../ZM_mpin/screens/mpin_generation_page.dart';
// import '../../ZM_mpin/screens/mpin_validator_page.dart';
import '../../ZZZZY_TradingMainPage/screens/main_page.dart';

import 'package:flutter/material.dart';

import '../../create_ladder_easy/create_ladder_easy_main.dart';
import '../../manage_brokers/screens/broker_setup_successfull.dart';
import '../../modify_ladder_target_price/screen/adjust_order_size_screen.dart';
import '../../modify_ladder_target_price/screen/adjust_step_size_screen.dart';
import '../../modify_ladder_target_price/screen/adjust_target_price_screen.dart';
import '../../move_funds_to_ladder/screens/move_funds_to_ladder_screen.dart';
import '../../replicate_or_reduce/screens/replicate_or_reduce_screen.dart';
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
        MoveFundsToLadderScreen() // 17
      ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    return Scaffold(
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: Stack(
        children: [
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
            child: Text(
              "${DataStrings().version}",
              style: TextStyle(fontSize: 24),
            ),
          ),
        ],
      ),
    );
  }
}
