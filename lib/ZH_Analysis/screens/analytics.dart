// import '../../ZY_backendConnection/stateManagement/api_data_provider.dart';
// import '../../ZH_analysisAlpha/models/actual_vs_computed_alpha_request.dart';
// import 'package:dozen_diamond/models/api_models/actual_vs_computed_alpha_response.dart';
//     as ActualVsComputed;
// import '../../ZH_analysisTradeAnalytics/models/all_trade_analytics_request.dart';
// import 'package:dozen_diamond/models/api_models/all_trade_analytics_response.dart';
//     as AllTrade;
// import '../../ZH_analysisAlpha/models/alpha_gain_analysis_request.dart';
// import '../../ZH_analysisSettledRecentTrade/models/settled_recent_trade_table_request.dart';

// import '../../ZH_analysisProfitVsPrice/models/trade_analytics_price_value_graph_request.dart';
// import '../../ZH_analysisProfitVsPrice/models/trade_analytics_price_value_graph_response.dart';
// import '../../ZH_analysisUnsettledRecentBuy/models/analytics_unsettled_recent_buy_table_request.dart';
// import 'package:dozen_diamond/models/api_models/trade_analytics_unsettled_buy_table_response.dart';
//     as Model;
// import '../../ZH_analysis/models/trade_analytics_time_dropdown_model.dart';
// import '../../ZH_analysisAlpha/widgets/actual_vs_computed_alpha_csv_dialog.dart';
// import '../../ZH_analysisTradeAnalytics/widgets/all_trade_csv_dialog.dart';
// import '../../ZH_analysisAlpha/widgets/alpha_gain_csv_dialog.dart';
// import '../../ZH_analysisProfitVsPrice/widgets/profit_vs_price_csv_dialog.dart';
// import '../../ZH_analysisSettledClosestTrade/widgets/settled_closest_trade_csv_dialog.dart';
// import '../../ZH_analysisUnsettledClosestBuy/widgets/unsettled_closest_buys_csv_dialog.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../ZH_analysis/models/analysis_type.dart';
// import '../models/api_models/alpha_gain_analysis_response.dart' as AlphaGain;
// import '../models/api_models/settled_trade_table_response.dart';
//     as settledTradeModel;
// import '../../ZH_analysis/models/sort_toggle_button.dart';
// import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';

// class Analytics extends StatefulWidget {
//   final AnalysisType userSelectedAnalysis;
//   final String userSelectedStock;
//   Analytics(
//       {super.key,
//       required this.userSelectedAnalysis,
//       required this.userSelectedStock});

//   @override
//   State<Analytics> createState() => _AnalyticsState();
// }

// class _AnalyticsState extends State<Analytics> {
//   final GlobalKey<ScaffoldState> _key = GlobalKey();
//   void _triggerDrawer() {
//     _key.currentState!.openDrawer();
//   }

//   AnalysisType? _selectedAnalysisType;
//   List<AnalysisType> _analysisTypes = [
//     AnalysisType(itemId: 0, itemString: 'Analysis'),
//     AnalysisType(itemId: 1, itemString: 'Profit vs Price\n(Chart)'),
//     AnalysisType(itemId: 2, itemString: 'Unsettled (Table)\nClosest buys'),
//     AnalysisType(itemId: 3, itemString: 'Settled (Table)\n Closest buys'),
//     AnalysisType(itemId: 4, itemString: 'Unsettled (Table)\n Recent buys'),
//     AnalysisType(itemId: 5, itemString: 'Settled (Table)\n Recent buys'),
//     AnalysisType(itemId: 6, itemString: 'All trade (Table)'),
//     AnalysisType(itemId: 7, itemString: 'Alpha (Chart)'),
//   ];

//   List<Data> graphData = [];

//   List<LineChartBarData> selectedGraphData = [];
//   List<FlSpot> hiddenGraphData = [];

//   List<TradeAnalyticsTimeDropdown> timePeriodOptions = [
//     TradeAnalyticsTimeDropdown("Time", 0),
//     TradeAnalyticsTimeDropdown("3 mos", 3),
//     TradeAnalyticsTimeDropdown("6 mos", 6),
//     TradeAnalyticsTimeDropdown("9 mos", 9),
//     TradeAnalyticsTimeDropdown("12 mos", 12),
//     TradeAnalyticsTimeDropdown("All", 100),
//   ];
//   TradeAnalyticsTimeDropdown? _selectedTimePeriod;

//   List<TradeAnalyticsTimeDropdown> timePeriodOptionsForAllTrade = [
//     TradeAnalyticsTimeDropdown("Time", 0),
//     TradeAnalyticsTimeDropdown("3 mos", 3),
//     TradeAnalyticsTimeDropdown("6 mos", 6),
//     TradeAnalyticsTimeDropdown("9 mos", 9),
//     TradeAnalyticsTimeDropdown("12 mos", 12),
//     TradeAnalyticsTimeDropdown("All", 100),
//   ];
//   TradeAnalyticsTimeDropdown? selectedTimeForAllTrade;

//   List<String> sortOption = ['#', 'Price', '#Buy', 'Gain'];
//   List<String> orderByOption = [
//     'Highest to lowest',
//     'Lowest to highest',
//   ];

  
//   List<SortToggleButton> RecentTableTitle = [
//     SortToggleButton(0, '#', true, true),
//     SortToggleButton(1, 'Price', false, false),
//     SortToggleButton(2, '#Buy', false, false),
//     SortToggleButton(3, 'Gain', false, false),
//   ];
//   List<SortToggleButton> settledTradeTableTitle = [
//     SortToggleButton(0, 'Purchase pr', true, true),
//     SortToggleButton(1, 'Sell pr', false, false),
//     SortToggleButton(2, '#Shares', false, false),
//     SortToggleButton(3, 'Profit', false, false),
//     SortToggleButton(4, 'Date', false, false),
//   ];
//   List<SortToggleButton> settledTradeRecentTableTitle = [
//     SortToggleButton(0, 'Purchase pr', true, true),
//     SortToggleButton(1, 'Sell pr', false, false),
//     SortToggleButton(2, '#Shares', false, false),
//     SortToggleButton(3, 'Profit', false, false),
//     SortToggleButton(4, 'Date', false, false),
//   ];
//   List<SortToggleButton> allTradeTableTitle = [
//     SortToggleButton(0, '#', true, true),
//     SortToggleButton(1, '#Buy', false, false),
//     SortToggleButton(2, 'Price', false, false),
//     SortToggleButton(3, 'Gain', false, false),
//     SortToggleButton(4, 'Profit', false, false),
//     SortToggleButton(5, 'Date', true, false),
//   ];

//   settledTradeModel.SettledTradeTableResponse? settledTrade;
//   settledTradeModel.SettledTradeTableResponse? settledTradeRecent;

//   List<String?> selectedStockList = [];

//   Model.TradeAnalyticsTableResponse? ;
//   Model.TradeAnalyticsTableResponse? Recent;

//   AllTrade.AllTradeAnalyticsResponse? allTrade;

//   String? _selectedStock;
//   String? _selectedStockDropdownPlaceholder = "";
//   bool _stockListApiCall = false;
//   bool _graphDataAvailable = false;

//   String? warningMessage = "";

//   ActualVsComputed.ActualVscomputedAlphaResponse? actualVsComputedAlpha;
//   AlphaGain.AlphaGainAnalysisResponse? alphaGain;
//   List<LineChartBarData> actualVsComputedAlphaGraphData = [];
//   List<LineChartBarData> alphaGainGraphData = [];
//   List<FlSpot> hiddenAlphaGainGraphData = [];
//   List<int> selectedSpots = [];

//   @override
//   void initState() {
//     super.initState();
//     // selectedGraphData = mapOfGraphData[3]!;
//     _selectedStock = widget.userSelectedStock;
//     _selectedTimePeriod = timePeriodOptions[0];
//     selectedTimeForAllTrade = timePeriodOptionsForAllTrade[0];
//     _selectedAnalysisType = widget.userSelectedAnalysis;
//     if (_selectedAnalysisType!.itemId == 1 ||
//         _selectedAnalysisType!.itemId == 6) {
//       warningMessage = "Please select duration";
//     }
//     getSelectedAnalysisData();
//     // getSelectedStockList();
//   }

//   void getSelectedAnalysisData() {
//     if (_selectedStock != 'Tickers' && _selectedAnalysisType!.itemId == 2) {
//       getsData();
//     } else if (_selectedStock != 'Tickers' &&
//         _selectedAnalysisType!.itemId == 3) {
//       getSettledTradeData();
//     } else if (_selectedStock != 'Tickers' &&
//         _selectedAnalysisType!.itemId == 4) {
//       getsRecentData();
//     } else if (_selectedStock != 'Tickers' &&
//         _selectedAnalysisType!.itemId == 5) {
//       getSettledTradeRecentData();
//     } else if (_selectedStock != 'Tickers' &&
//         _selectedAnalysisType!.itemId == 7) {
//       getActualVsComputedAlpha();
//     } else if (_selectedStock != 'Tickers' &&
//         _selectedAnalysisType!.itemId == 8) {
//       getAlphaGain();
//     }
//   }

//   _updateState() {
//     if (mounted) {
//       setState(() {});
//     }
//   }

  

  

//   Widget filterDataByTimeDialogBox(
//       void Function(void Function())? dialogSetState) {
//     return Container(
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<TradeAnalyticsTimeDropdown>(
//           padding: EdgeInsets.zero,
//           value: _selectedTimePeriod,
//           onChanged:
//               _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 1
//                   ? null
//                   : (value) {
//                       _selectedTimePeriod = value;
//                       if (value!.timePeriodNumber != 0) {
//                         if (dialogSetState != null) {
//                           dialogSetState(
//                             () {},
//                           );
//                         }
//                         _updateState();
//                       } else {
//                         if (dialogSetState != null) {
//                           dialogSetState(
//                             () {},
//                           );
//                         }
//                         graphData.clear();
//                         selectedGraphData.clear();
//                         _graphDataAvailable = false;
//                         _updateState();
//                       }
//                     },
//           dropdownColor: Colors.black,
//           items: timePeriodOptions
//               .map(
//                 (TradeAnalyticsTimeDropdown timePeriodOption) =>
//                     DropdownMenuItem<TradeAnalyticsTimeDropdown>(
//                   child: Text(
//                     timePeriodOption.timePeriod,
//                     style: TextStyle(color: Colors.white),
//                   ),
//                   value: timePeriodOption,
//                 ),
//               )
//               .toList(),
//         ),
//       ),
//       decoration: BoxDecoration(
//           border: Border.all(color: Colors.white),
//           borderRadius: BorderRadius.circular(5)),
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
//       height: 45,
//     );
//   }

//   Widget filterDataByTimeAllDialogBox(
//       void Function(void Function())? dialogSetState) {
//     return Container(
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<TradeAnalyticsTimeDropdown>(
//           padding: EdgeInsets.zero,
//           value: selectedTimeForAllTrade,
//           onChanged:
//               _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 6
//                   ? null
//                   : (value) {
//                       selectedTimeForAllTrade = value;
//                       if (value!.timePeriodNumber != 0) {
//                         if (dialogSetState != null) {
//                           dialogSetState(
//                             () {},
//                           );
//                         }
//                         _updateState();
//                       } else {
//                         if (dialogSetState != null) {
//                           dialogSetState(
//                             () {},
//                           );
//                         }
//                         allTrade = null;
//                         _updateState();
//                       }
//                     },
//           dropdownColor: Colors.black,
//           items: timePeriodOptionsForAllTrade
//               .map(
//                 (TradeAnalyticsTimeDropdown timePeriodOption) =>
//                     DropdownMenuItem<TradeAnalyticsTimeDropdown>(
//                   child: Text(
//                     timePeriodOption.timePeriod,
//                     style: TextStyle(color: Colors.white),
//                   ),
//                   value: timePeriodOption,
//                 ),
//               )
//               .toList(),
//         ),
//       ),
//       decoration: BoxDecoration(
//           border: Border.all(color: Colors.white),
//           borderRadius: BorderRadius.circular(5)),
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
//       height: 45,
//     );
//   }

//   // Widget analysisDropdown() {
//   //   return Container(
//   //     child: DropdownButtonHideUnderline(
//   //       child: DropdownButton<AnalysisType>(
//   //         padding: EdgeInsets.zero,
//   //         iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
//   //         value: _selectedAnalysisType,
//   //         onChanged: (value) {
//   //           _selectedAnalysisType = value;
//   //           print(value!.itemId);
//   //           switch (value.itemId) {
//   //             case 0:
//   //               {
//   //                 _selectedTimePeriod = timePeriodOptions[0];
//   //                 _graphDataAvailable = false;
//   //                  = null;
//   //                 settledTrade = null;
//   //                 Recent = null;
//   //                 settledTradeRecent = null;
//   //                 selectedGraphData.clear();
//   //                 graphData.clear();
//   //                 _updateState();
//   //                 break;
//   //               }
//   //             case 1:
//   //               {
//   //                 if (_selectedStock != 'Tickers' &&
//   //                     _selectedTimePeriod!.timePeriodNumber != 0) {
//   //                   getPriceStockValueGraphData();
//   //                 } else if (_selectedStock != 'Tickers' &&
//   //                     _selectedTimePeriod!.timePeriodNumber == 0) {
//   //                   selectDurationAccVsPricePopUp();
//   //                   warningMessage = "Please select duration";
//   //                   _updateState();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //             case 2:
//   //               {
//   //                 if (_selectedStock != 'Tickers') {
//   //                   _selectedTimePeriod = timePeriodOptions[0];
//   //                   getsData();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //             case 3:
//   //               {
//   //                 if (_selectedStock != 'Tickers') {
//   //                   _selectedTimePeriod = timePeriodOptions[0];
//   //                   getSettledTradeData();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //             case 4:
//   //               {
//   //                 if (_selectedStock != 'Tickers') {
//   //                   _selectedTimePeriod = timePeriodOptions[0];
//   //                   getsRecentData();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //             case 5:
//   //               {
//   //                 if (_selectedStock != 'Tickers') {
//   //                   _selectedTimePeriod = timePeriodOptions[0];
//   //                   getSettledTradeRecentData();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //             case 6:
//   //               {
//   //                 if (_selectedStock != 'Tickers') {
//   //                   _selectedTimePeriod = timePeriodOptions[0];
//   //                   getAllTradeData();
//   //                 } else {
//   //                   warningMessage = "Please select ticker";
//   //                   _updateState();
//   //                 }
//   //                 break;
//   //               }
//   //           }
//   //         },
//   //         dropdownColor: Colors.black,
//   //         items: _analysisTypes
//   //             .map(
//   //               (AnalysisType? analysisType) => DropdownMenuItem<AnalysisType>(
//   //                 child: Container(
//   //                   child: Text(
//   //                     analysisType!.itemString!,
//   //                     style: TextStyle(color: Colors.white),
//   //                   ),
//   //                 ),
//   //                 value: analysisType,
//   //               ),
//   //             )
//   //             .toList(),
//   //       ),
//   //     ),
//   //     decoration: BoxDecoration(
//   //         border: Border.all(color: Colors.white),
//   //         borderRadius: BorderRadius.circular(5)),
//   //     padding: EdgeInsets.symmetric(horizontal: 10),
//   //     height: 45,
//   //   );
//   // }

  

  

  

 

 

  

  

//   // Widget stockListDropdown() {
//   //   return _stockListApiCall
//   //       ? stockListDropdownButton()
//   //       : CircularProgressIndicator();
//   // }

//   // Widget stockListDropdownButton() {
//   //   return Container(
//   //     child: DropdownButtonHideUnderline(
//   //       child: DropdownButton<String>(
//   //         padding: EdgeInsets.zero,
//   //         iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
//   //         hint: Text(
//   //           _selectedStockDropdownPlaceholder!,
//   //           style: TextStyle(color: Colors.white),
//   //         ),
//   //         value: _selectedStock,
//   //         onChanged: (value) {
//   //           _selectedStock = value;
//   //           if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 1 &&
//   //               _selectedTimePeriod!.timePeriodNumber != 0) {
//   //             getPriceStockValueGraphData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 2) {
//   //             getsData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 1 &&
//   //               _selectedTimePeriod!.timePeriodNumber == 0) {
//   //             graphData.clear();
//   //             selectedGraphData.clear();
//   //             _graphDataAvailable = false;
//   //             warningMessage = "Please select Duration";
//   //             selectDurationAccVsPricePopUp();
//   //             _updateState();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 3) {
//   //             getSettledTradeData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 4) {
//   //             getsRecentData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 5) {
//   //             getSettledTradeRecentData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 6 &&
//   //               selectedTimeForAllTrade!.timePeriodNumber == 0) {
//   //             allTrade = null;
//   //             warningMessage = "Please select duration";
//   //             selectDurationAllTradePopUp();
//   //             _updateState();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 6 &&
//   //               selectedTimeForAllTrade!.timePeriodNumber != 0) {
//   //             getAllTradeData();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 7) {
//   //             getActualVsComputedAlpha();
//   //           } else if (value != 'Tickers' &&
//   //               _selectedAnalysisType!.itemId == 8) {
//   //             getAlphaGain();
//   //           } else {
//   //             clearAll();
//   //             _selectedTimePeriod = timePeriodOptions[0];
//   //             selectedTimeForAllTrade = timePeriodOptionsForAllTrade[0];
//   //             warningMessage = "Please select ticker";
//   //             _updateState();
//   //           }
//   //         },
//   //         dropdownColor: Colors.black,
//   //         items: selectedStockList
//   //             .map(
//   //               (String? stock) => DropdownMenuItem<String>(
//   //                 child: Text(
//   //                   stock!,
//   //                   style: TextStyle(color: Colors.white),
//   //                 ),
//   //                 value: stock,
//   //               ),
//   //             )
//   //             .toList(),
//   //       ),
//   //     ),
//   //     decoration: BoxDecoration(
//   //         border: Border.all(color: Colors.white),
//   //         borderRadius: BorderRadius.circular(5)),
//   //     padding: EdgeInsets.symmetric(horizontal: 10),
//   //     height: 45,
//   //   );
//   // }

  

  

 


  
//   final formatter = NumberFormat.compact(locale: "en_US", explicitSign: false);
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       key: _key,
//       resizeToAvoidBottomInset: false,
//       // drawer: const NavigationDrawerWidget(),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             CustomHomePageAppBar(
//               leadingAction: _triggerDrawer,
//               backButton: true,
//             ),
//             SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   SizedBox(
//                     height: AppBar().preferredSize.height * 1.2,
//                   ),
//                   Container(
//                     margin: EdgeInsets.symmetric(horizontal: 18, vertical: 5),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             "${widget.userSelectedStock}  ${widget.userSelectedAnalysis.itemString!}",
//                             style: TextStyle(
//                               fontSize: 20,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 10,
//                   ),
//                   Container(
//                     margin: EdgeInsets.symmetric(horizontal: 18),
//                     child: Wrap(
//                       children: [
//                         // stockListDropdown(),
//                         SizedBox(
//                           width: 10,
//                           // height: 50,
//                         ),
//                         // analysisDropdown(),
//                         SizedBox(
//                           width: 10,
//                           // height: 50,
//                         ),
//                         if (_selectedAnalysisType!.itemId == 1)
//                           filterDataByTime(),
//                         if (_selectedAnalysisType!.itemId == 6)
//                           filterDataByTimeAllTrade(),
//                       ],
//                     ),
//                   ),
//                   _selectedAnalysisType!.itemId == 0
//                       ? _selectedStock == 'Tickers'
//                           ? Container(
//                               margin: EdgeInsets.only(top: 10, left: 18),
//                               child: Text("Please select ticker"),
//                             )
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 18),
//                               child: Text("Please select analysis type"),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 1
//                       ? !_graphDataAvailable
//                           ? Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                           : Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 profitVsPriceCsvDialog(),
//                                 Container(
//                                     height: MediaQuery.of(context).size.height *
//                                         0.5,
//                                     width: MediaQuery.of(context).size.width,
//                                     margin: EdgeInsets.only(
//                                         right: 50, top: 5, bottom: 10),
//                                     child: accountVsPriceLineChart()),
//                                 Container(
//                                   alignment: Alignment.centerRight,
//                                   child: Row(
//                                     children: [
//                                       Icon(
//                                         Icons.fiber_manual_record,
//                                         color: const Color.fromARGB(
//                                             255, 255, 0, 0),
//                                         size: 15,
//                                       ),
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text("Sell"),
//                                       SizedBox(
//                                         width: 10,
//                                       ),
//                                       Icon(
//                                         Icons.fiber_manual_record,
//                                         color: Color.fromARGB(255, 0, 255, 34),
//                                         size: 15,
//                                       ),
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text("Buy"),
//                                       SizedBox(
//                                         width: 35,
//                                       ),
//                                     ],
//                                     mainAxisSize: MainAxisSize.min,
//                                   ),
//                                 )
//                               ],
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 2
//                       ?  != null
//                           ? TableWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 3
//                       ? settledTrade != null
//                           ? settledTradeWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 4
//                       ? Recent != null
//                           ? RecentTableWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 5
//                       ? settledTradeRecent != null
//                           ? settledTradeRecentWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 6
//                       ? allTrade != null
//                           ? allTradeWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 7
//                       ? actualVsComputedAlpha != null
//                           ? actualVsComputedAlphaWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                   _selectedAnalysisType!.itemId == 8
//                       ? alphaGain != null
//                           ? alphaGainAnalysisWidget()
//                           : Container(
//                               margin: EdgeInsets.only(top: 10, left: 40),
//                               child: Text(warningMessage!),
//                             )
//                       : Container(),
//                 ],
//               ),
//             ),
//             CustomHomePageAppBar(
//               leadingAction: _triggerDrawer,
//               backButton: true,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // void clearAll() {
//   //   graphData.clear();
//   //   hiddenGraphData.clear();
//   //   selectedGraphData.clear();
//   //   _graphDataAvailable = false;
//   //    = null;
//   //   settledTrade = null;
//   //   settledTradeRecent = null;
//   //   Recent = null;
//   //   allTrade = null;
//   //   actualVsComputedAlpha = null;
//   //   alphaGain = null;
//   //   actualVsComputedAlphaGraphData.clear();
//   //   hiddenAlphaGainGraphData.clear();
//   //   alphaGainGraphData.clear();
//   // }

  


  

  

  

  

//   String? formatUtcToLocalDate(String? utcTime) {
//     DateTime unFormatedUtcTime =
//         new DateFormat("dd/MM/yyyy").parse(utcTime!, true);
//     DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
//     DateFormat outputFormat = DateFormat('dd-MM-yy');

//     String localTime =
//         outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
//     return localTime;
//   }

//   Future<void> getSelectedStockList() async {
//     SharedPreferences.getInstance().then((pref) {
//       ApiDataProvider().tradeAnalyticStockList().then((value) {
//         _stockListApiCall = true;
//         selectedStockList = value!.data!;
//         selectedStockList.insert(0, 'Tickers');
//         if (value.data!.isNotEmpty) {
//           _selectedStock = value.data![0];
//           // getPriceStockValueGraphData();
//         } else {
//           _selectedStockDropdownPlaceholder = "No stocks available";
//         }
//         _updateState();
//       });
//     });
//   }

  

 

//   String? formatUtcToLocal(String? utcTime) {
//     DateTime unFormatedUtcTime =
//         new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(utcTime!, true);
//     DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
//     DateFormat outputFormat = DateFormat('dd/MM/yyyy hh:mm:ss a');

//     String localTime =
//         outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
//     return localTime;
//   }

//   String amountToInrFormat(double amount) {
//     return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
//   }

  

  

 

 

  
// }
