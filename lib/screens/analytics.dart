import 'dart:io';

import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/helpers/responsive_widget.dart';
import 'package:dozen_diamond/models/api_models/actual_vs_computed_alpha_request.dart';
import 'package:dozen_diamond/models/api_models/actual_vs_computed_alpha_response.dart'
    as ActualVsComputed;
import 'package:dozen_diamond/models/api_models/all_trade_analytics_request.dart';
import 'package:dozen_diamond/models/api_models/all_trade_analytics_response.dart'
    as AllTrade;
import 'package:dozen_diamond/models/api_models/alpha_gain_analysis_request.dart';
import 'package:dozen_diamond/models/api_models/settled_trade_table_request.dart';

import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_request.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_response.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_unsettled_buy_table_request.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_unsettled_buy_table_response.dart'
    as unsettledBuyModel;
import 'package:dozen_diamond/models/trade_analytics_time_dropdown._model.dart';
import 'package:dozen_diamond/widgets/actual_vs_computed_alpha_csv_dialog.dart';
import 'package:dozen_diamond/widgets/all_trade_csv_dialog.dart';
import 'package:dozen_diamond/widgets/alpha_gain_csv_dialog.dart';
import 'package:dozen_diamond/widgets/profit_vs_price_csv_dialog.dart';
import 'package:dozen_diamond/widgets/settled_closest_trade_csv_dialog.dart';
import 'package:dozen_diamond/widgets/unsettled_closest_buys_csv_dialog.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:package_info_plus/package_info_plus.dart';

import '../models/analysis_type.dart';
import '../models/api_models/alpha_gain_analysis_response.dart' as AlphaGain;
import '../models/api_models/settled_trade_table_response.dart'
    as settledTradeModel;
import '../models/sort_toggle_button.dart';
import '../widgets/custom_home_app_bar.dart';
import 'dart:html' as html;

class Analytics extends StatefulWidget {
  final String userSelectedStock;
  Analytics({
    super.key,
    required this.userSelectedStock,
  });

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  String _appVersion = "";
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  AnalysisType? _selectedAnalysisType;
  List<AnalysisType> _analysisTypesTrade = [
    AnalysisType(itemId: 2, itemString: 'Unsettled (Table) Closest buys'),
    AnalysisType(itemId: 3, itemString: 'Settled (Table) Closest buys'),
    AnalysisType(itemId: 4, itemString: 'Unsettled (Table) Recent buys'),
    AnalysisType(itemId: 5, itemString: 'Settled (Table) Recent buys'),
    AnalysisType(itemId: 6, itemString: 'All trade (Table)'),
  ];
  List<AnalysisType> _analysisTypesAlpha = [
    AnalysisType(itemId: 7, itemString: 'Actual vs Computed Alpha (Chart)'),
    AnalysisType(itemId: 8, itemString: 'Alpha gain (Chart)'),
  ];

  List<Data> graphData = [];

  List<LineChartBarData> selectedGraphData = [];
  List<FlSpot> hiddenGraphData = [];

  List<TradeAnalyticsTimeDropdown> timePeriodOptions = [
    // TradeAnalyticsTimeDropdown("Time", 0),
    TradeAnalyticsTimeDropdown("3 mos", 3),
    TradeAnalyticsTimeDropdown("6 mos", 6),
    TradeAnalyticsTimeDropdown("9 mos", 9),
    TradeAnalyticsTimeDropdown("12 mos", 12),
    TradeAnalyticsTimeDropdown("All", 100),
  ];
  TradeAnalyticsTimeDropdown? _selectedTimePeriod;

  List<TradeAnalyticsTimeDropdown> timePeriodOptionsForAllTrade = [
    TradeAnalyticsTimeDropdown("Time", 0),
    TradeAnalyticsTimeDropdown("3 mos", 3),
    TradeAnalyticsTimeDropdown("6 mos", 6),
    TradeAnalyticsTimeDropdown("9 mos", 9),
    TradeAnalyticsTimeDropdown("12 mos", 12),
    TradeAnalyticsTimeDropdown("All", 100),
  ];
  TradeAnalyticsTimeDropdown? selectedTimeForAllTrade;

  List<AnalysisType> _mainTypesOfAnalytics = [
    AnalysisType(itemId: 0, itemString: "Trade analysis"),
    AnalysisType(itemId: 1, itemString: "Alpha analysis"),
    AnalysisType(itemId: 2, itemString: "Ladder"),
    AnalysisType(itemId: 3, itemString: "Account details"),
  ];
  late AnalysisType _mainSelectedTypeOfAnalytic;
  List<String> sortOption = ['#', 'Price', '#Buy', 'Gain'];
  List<String> orderByOption = [
    'Highest to lowest',
    'Lowest to highest',
  ];

  List<SortToggleButton> unsettledBuyTableTitle = [
    SortToggleButton(0, '#', true, true),
    SortToggleButton(1, 'Price', false, false),
    SortToggleButton(2, '#Buy', false, false),
    SortToggleButton(3, 'Gain', false, false),
  ];
  List<SortToggleButton> unsettledBuyRecentTableTitle = [
    SortToggleButton(0, '#', true, true),
    SortToggleButton(1, 'Price', false, false),
    SortToggleButton(2, '#Buy', false, false),
    SortToggleButton(3, 'Gain', false, false),
  ];
  List<SortToggleButton> settledTradeTableTitle = [
    SortToggleButton(0, 'Purchase pr', true, true),
    SortToggleButton(1, 'Sell pr', false, false),
    SortToggleButton(2, '#Shares', false, false),
    SortToggleButton(3, 'Profit', false, false),
    SortToggleButton(4, 'Date', false, false),
  ];
  List<SortToggleButton> settledTradeRecentTableTitle = [
    SortToggleButton(0, 'Purchase pr', true, true),
    SortToggleButton(1, 'Sell pr', false, false),
    SortToggleButton(2, '#Shares', false, false),
    SortToggleButton(3, 'Profit', false, false),
    SortToggleButton(4, 'Date', false, false),
  ];
  List<SortToggleButton> allTradeTableTitle = [
    SortToggleButton(0, '#', true, true),
    SortToggleButton(1, '#Buy', false, false),
    SortToggleButton(2, 'Price', false, false),
    SortToggleButton(3, 'Gain', false, false),
    SortToggleButton(4, 'Profit', false, false),
    SortToggleButton(5, 'Date', true, false),
  ];

  settledTradeModel.SettledTradeTableResponse? settledTrade;
  settledTradeModel.SettledTradeTableResponse? settledTradeRecent;

  List<String?> selectedStockList = [];

  unsettledBuyModel.TradeAnalyticsUnsettledBuyTableResponse? unsettledBuy;
  unsettledBuyModel.TradeAnalyticsUnsettledBuyTableResponse? unsettledBuyRecent;

  AllTrade.AllTradeAnalyticsResponse? allTrade;

  String? _selectedStock;
  String? _selectedStockDropdownPlaceholder = "";
  bool _stockListApiCall = false;
  bool _graphDataAvailable = false;

  String? warningMessage = "";

  ActualVsComputed.ActualVscomputedAlphaResponse? actualVsComputedAlpha;
  AlphaGain.AlphaGainAnalysisResponse? alphaGain;
  List<LineChartBarData> actualVsComputedAlphaGraphData = [];
  List<LineChartBarData> alphaGainGraphData = [];
  List<FlSpot> hiddenAlphaGainGraphData = [];
  List<int> selectedSpots = [];

  @override
  void initState() {
    super.initState();
    // selectedGraphData = mapOfGraphData[3]!;
    _selectedStock = widget.userSelectedStock;
    _selectedTimePeriod = timePeriodOptions[0];
    selectedTimeForAllTrade = timePeriodOptionsForAllTrade[0];
    _mainSelectedTypeOfAnalytic = _mainTypesOfAnalytics[0];
    _selectedAnalysisType = _analysisTypesTrade[0];
    if (_selectedAnalysisType!.itemId == 1 ||
        _selectedAnalysisType!.itemId == 6) {
      warningMessage = "Please select duration";
    }
    _loadVersion();
    getSelectedAnalysisData();
    // getSelectedStockList();
  }

  Future<void> _loadVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String version = packageInfo.version;
      print("these is your app's version: $version");
      setState(() {
        _appVersion = version;
      });
    } catch (e) {
      print("Error loading version: $e");
    }
  }

  void getSelectedAnalysisData() {
    getPriceStockValueGraphData();
    if (_selectedStock != 'Tickers' && _selectedAnalysisType!.itemId == 2) {
      getUnsettledBuysData();
    } else if (_selectedStock != 'Tickers' &&
        _selectedAnalysisType!.itemId == 3) {
      getSettledTradeData();
    } else if (_selectedStock != 'Tickers' &&
        _selectedAnalysisType!.itemId == 4) {
      getUnsettledBuysRecentData();
    } else if (_selectedStock != 'Tickers' &&
        _selectedAnalysisType!.itemId == 5) {
      getSettledTradeRecentData();
    } else if (_selectedStock != 'Tickers' &&
        _selectedAnalysisType!.itemId == 7) {
      getActualVsComputedAlpha();
    } else if (_selectedStock != 'Tickers' &&
        _selectedAnalysisType!.itemId == 8) {
      getAlphaGain();
    }
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Widget filterDataByTime() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TradeAnalyticsTimeDropdown>(
          padding: EdgeInsets.zero,
          value: _selectedTimePeriod,
          onChanged:
              _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 1
                  ? null
                  : (value) {
                      _selectedTimePeriod = value;
                      if (value!.timePeriodNumber != 0) {
                        getPriceStockValueGraphData();
                      } else {
                        graphData.clear();
                        selectedGraphData.clear();
                        _graphDataAvailable = false;
                        _updateState();
                      }
                    },
          dropdownColor: Colors.black,
          items: timePeriodOptions
              .map(
                (TradeAnalyticsTimeDropdown timePeriodOption) =>
                    DropdownMenuItem<TradeAnalyticsTimeDropdown>(
                  child: Text(
                    timePeriodOption.timePeriod,
                    style: TextStyle(color: Colors.white),
                  ),
                  value: timePeriodOption,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      height: 45,
    );
  }

  Widget filterDataByTimeAllTrade() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TradeAnalyticsTimeDropdown>(
          padding: EdgeInsets.zero,
          value: selectedTimeForAllTrade,
          onChanged:
              _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 6
                  ? null
                  : (value) {
                      selectedTimeForAllTrade = value;
                      if (value!.timePeriodNumber != 0) {
                        getAllTradeData();
                      } else {
                        allTrade = null;

                        _updateState();
                      }
                    },
          dropdownColor: Colors.black,
          items: timePeriodOptionsForAllTrade
              .map(
                (TradeAnalyticsTimeDropdown timePeriodOption) =>
                    DropdownMenuItem<TradeAnalyticsTimeDropdown>(
                  child: Text(
                    timePeriodOption.timePeriod,
                    style: TextStyle(color: Colors.white),
                  ),
                  value: timePeriodOption,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      height: 45,
    );
  }

  Widget filterDataByTimeDialogBox(
      void Function(void Function())? dialogSetState) {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TradeAnalyticsTimeDropdown>(
          padding: EdgeInsets.zero,
          value: _selectedTimePeriod,
          onChanged:
              _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 1
                  ? null
                  : (value) {
                      _selectedTimePeriod = value;
                      if (value!.timePeriodNumber != 0) {
                        if (dialogSetState != null) {
                          dialogSetState(
                            () {},
                          );
                        }
                        _updateState();
                      } else {
                        if (dialogSetState != null) {
                          dialogSetState(
                            () {},
                          );
                        }
                        graphData.clear();
                        selectedGraphData.clear();
                        _graphDataAvailable = false;
                        _updateState();
                      }
                    },
          dropdownColor: Colors.black,
          items: timePeriodOptions
              .map(
                (TradeAnalyticsTimeDropdown timePeriodOption) =>
                    DropdownMenuItem<TradeAnalyticsTimeDropdown>(
                  child: Text(
                    timePeriodOption.timePeriod,
                    style: TextStyle(color: Colors.white),
                  ),
                  value: timePeriodOption,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      height: 45,
    );
  }

  Widget filterDataByTimeAllDialogBox(
      void Function(void Function())? dialogSetState) {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TradeAnalyticsTimeDropdown>(
          padding: EdgeInsets.zero,
          value: selectedTimeForAllTrade,
          onChanged:
              _selectedStock == 'Tickers' || _selectedAnalysisType!.itemId != 6
                  ? null
                  : (value) {
                      selectedTimeForAllTrade = value;
                      if (value!.timePeriodNumber != 0) {
                        if (dialogSetState != null) {
                          dialogSetState(
                            () {},
                          );
                        }
                        _updateState();
                      } else {
                        if (dialogSetState != null) {
                          dialogSetState(
                            () {},
                          );
                        }
                        allTrade = null;
                        _updateState();
                      }
                    },
          dropdownColor: Colors.black,
          items: timePeriodOptionsForAllTrade
              .map(
                (TradeAnalyticsTimeDropdown timePeriodOption) =>
                    DropdownMenuItem<TradeAnalyticsTimeDropdown>(
                  child: Text(
                    timePeriodOption.timePeriod,
                    style: TextStyle(color: Colors.white),
                  ),
                  value: timePeriodOption,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      height: 45,
    );
  }

  void getDataForSelectedAnalysis(AnalysisType? value) {
    switch (value!.itemId) {
      case 0:
        {
          _selectedTimePeriod = timePeriodOptions[0];
          _graphDataAvailable = false;
          unsettledBuy = null;
          settledTrade = null;
          unsettledBuyRecent = null;
          settledTradeRecent = null;
          selectedGraphData.clear();
          graphData.clear();
          _updateState();
          break;
        }
      case 1:
        {
          if (_selectedStock != 'Tickers' &&
              _selectedTimePeriod!.timePeriodNumber != 0) {
            getPriceStockValueGraphData();
          } else if (_selectedStock != 'Tickers' &&
              _selectedTimePeriod!.timePeriodNumber == 0) {
            selectDurationAccVsPricePopUp();
            warningMessage = "Please select duration";
            _updateState();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 2:
        {
          if (_selectedStock != 'Tickers') {
            _selectedTimePeriod = timePeriodOptions[0];
            getUnsettledBuysData();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 3:
        {
          if (_selectedStock != 'Tickers') {
            _selectedTimePeriod = timePeriodOptions[0];
            getSettledTradeData();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 4:
        {
          if (_selectedStock != 'Tickers') {
            _selectedTimePeriod = timePeriodOptions[0];
            getUnsettledBuysRecentData();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 5:
        {
          if (_selectedStock != 'Tickers') {
            _selectedTimePeriod = timePeriodOptions[0];
            getSettledTradeRecentData();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 6:
        {
          if (_selectedStock != 'Tickers') {
            _selectedTimePeriod = timePeriodOptions[0];
            getAllTradeData();
          } else {
            warningMessage = "Please select ticker";
            _updateState();
          }
          break;
        }
      case 7:
        {
          getActualVsComputedAlpha();
          break;
        }
      case 8:
        {
          getAlphaGain();
          break;
        }
    }
  }

  Widget analysisDropdownTrade() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<AnalysisType>(
          padding: EdgeInsets.zero,
          iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
          value: _selectedAnalysisType,
          onChanged: (value) {
            _selectedAnalysisType = value;
            getDataForSelectedAnalysis(value);
          },
          dropdownColor: Colors.black,
          items: _analysisTypesTrade
              .map(
                (AnalysisType? analysisType) => DropdownMenuItem<AnalysisType>(
                  child: Container(
                    child: Text(
                      analysisType!.itemString!,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  value: analysisType,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 45,
    );
  }

  Widget analysisDropdownAlpha() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<AnalysisType>(
          padding: EdgeInsets.zero,
          iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
          value: _selectedAnalysisType,
          onChanged: (value) {
            _selectedAnalysisType = value;
            getDataForSelectedAnalysis(value);
          },
          dropdownColor: Colors.black,
          items: _analysisTypesAlpha
              .map(
                (AnalysisType? analysisType) => DropdownMenuItem<AnalysisType>(
                  child: Container(
                    child: Text(
                      analysisType!.itemString!,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  value: analysisType,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 45,
    );
  }

  Widget unsettledBuyTableWidget() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            child: TextButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return UnsettledClosestBuysCsvDialog(
                          stockName: _selectedStock);
                    });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.download,
                    color: Colors.blue,
                  ),
                  Text(
                    "CSV",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
            ),
          ),
          unsettledBuy!.data!.isNotEmpty
              ? Container(
                  decoration: BoxDecoration(
                      border: Border(
                          top: BorderSide(color: Colors.white),
                          left: BorderSide(color: Colors.white),
                          right: BorderSide(color: Colors.white))),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (int i = 0; i < unsettledBuyTableTitle.length; i++)
                          Expanded(
                            child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 5),
                                child: InkWell(
                                  onTap: () {
                                    for (int j = 0;
                                        j < unsettledBuyTableTitle.length;
                                        j++) {
                                      if (i == j) {
                                        unsettledBuyTableTitle[j].selected =
                                            true;
                                        unsettledBuyTableTitle[j]
                                                .orderIncreasing =
                                            !unsettledBuyTableTitle[j]
                                                .orderIncreasing!;
                                        sortUnsettledBuys(
                                            j,
                                            unsettledBuyTableTitle[j]
                                                .orderIncreasing!);
                                      } else {
                                        unsettledBuyTableTitle[j].selected =
                                            false;
                                        unsettledBuyTableTitle[j]
                                                .orderIncreasing =
                                            !unsettledBuyTableTitle[j]
                                                .orderIncreasing!;
                                      }
                                    }
                                    // _updateState();
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                          child: Text(
                                        unsettledBuyTableTitle[i].buttonTitle!,
                                        textAlign: TextAlign.center,
                                      )),
                                      if (unsettledBuyTableTitle[i].selected!)
                                        Icon(
                                          unsettledBuyTableTitle[i]
                                                  .orderIncreasing!
                                              ? Icons.arrow_upward
                                              : Icons.arrow_downward,
                                          color: Colors.blue,
                                          size: 18,
                                        )
                                    ],
                                  ),
                                )),
                          ),
                      ]),
                )
              : Container(),
          unsettledBuy!.data!.isNotEmpty
              ? Container(
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: RawScrollbar(
                    thumbColor: Colors.blue,
                    thickness: 4,
                    radius: Radius.circular(18),
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      child: Table(
                        border: TableBorder(
                            top: BorderSide(color: Colors.white),
                            bottom: BorderSide(color: Colors.white),
                            left: BorderSide(color: Colors.white),
                            right: BorderSide(color: Colors.white)),
                        children: [
                          ...unsettledBuy!.data!
                              .map((tableData) => TableRow(
                                      children: [
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              tableData.tradeNumber.toString(),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              amountToInrFormat(double.parse(
                                                  tableData.price!)),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              tableData.bought.toString(),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: double.parse(
                                                        tableData.gain!) >
                                                    0
                                                ? Text(
                                                    amountToInrFormat(
                                                        double.parse(
                                                            tableData.gain!)),
                                                    textAlign: TextAlign.center,
                                                  )
                                                : Text(
                                                    "{ ${amountToInrFormat(double.parse(tableData.gain!))} }",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        color: Colors.orange),
                                                  )),
                                      ],
                                      decoration: BoxDecoration(
                                          border: Border(
                                              top: BorderSide(
                                                  color: Colors.white)))))
                              .toList()
                        ],
                      ),
                    ),
                  ),
                )
              : Container(),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Settled buy profit'),
              Text(
                '${double.parse(unsettledBuy!.settledBuyProfit!) > 0 ? "+" : ""} ${amountToInrFormat(double.parse(unsettledBuy!.settledBuyProfit!))}',
                style: TextStyle(
                  color: double.parse(unsettledBuy!.settledBuyProfit!) > 0
                      ? Colors.green
                      : Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Unsettled cash'),
              Text(amountToInrFormat(
                  double.parse(unsettledBuy!.unsettledCash!))),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Unsettled stocks'),
              Text(unsettledBuy!.unsettledStocks!.toString()),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Average unsettled cost'),
              Text(amountToInrFormat(
                  double.parse(unsettledBuy!.averageUnsettledCost!))),
            ],
          ),
        ],
      ),
      margin: EdgeInsets.only(
        left: 15,
        right: 15,
      ),
    );
  }

  Widget unsettledBuyRecentTableWidget() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            child: TextButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return UnsettledClosestBuysCsvDialog(
                          stockName: _selectedStock);
                    });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.download,
                    color: Colors.blue,
                  ),
                  Text(
                    "CSV",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
            ),
          ),
          unsettledBuyRecent!.data!.isNotEmpty
              ? Container(
                  decoration: BoxDecoration(
                      border: Border(
                          top: BorderSide(color: Colors.white),
                          left: BorderSide(color: Colors.white),
                          right: BorderSide(color: Colors.white))),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (int i = 0;
                            i < unsettledBuyRecentTableTitle.length;
                            i++)
                          Expanded(
                            child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 5),
                                child: InkWell(
                                  onTap: () {
                                    for (int j = 0;
                                        j < unsettledBuyRecentTableTitle.length;
                                        j++) {
                                      if (i == j) {
                                        unsettledBuyRecentTableTitle[j]
                                            .selected = true;
                                        unsettledBuyRecentTableTitle[j]
                                                .orderIncreasing =
                                            !unsettledBuyRecentTableTitle[j]
                                                .orderIncreasing!;
                                        sortUnsettledBuysRecent(
                                            j,
                                            unsettledBuyRecentTableTitle[j]
                                                .orderIncreasing!);
                                      } else {
                                        unsettledBuyRecentTableTitle[j]
                                            .selected = false;
                                        unsettledBuyRecentTableTitle[j]
                                                .orderIncreasing =
                                            !unsettledBuyRecentTableTitle[j]
                                                .orderIncreasing!;
                                      }
                                    }
                                    // _updateState();
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                          child: Text(
                                        unsettledBuyRecentTableTitle[i]
                                            .buttonTitle!,
                                        textAlign: TextAlign.center,
                                      )),
                                      if (unsettledBuyRecentTableTitle[i]
                                          .selected!)
                                        Icon(
                                          unsettledBuyRecentTableTitle[i]
                                                  .orderIncreasing!
                                              ? Icons.arrow_upward
                                              : Icons.arrow_downward,
                                          color: Colors.blue,
                                          size: 18,
                                        )
                                    ],
                                  ),
                                )),
                          ),
                      ]),
                )
              : Container(),
          unsettledBuyRecent!.data!.isNotEmpty
              ? Container(
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: RawScrollbar(
                    thumbColor: Colors.blue,
                    thickness: 4,
                    radius: Radius.circular(18),
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      child: Table(
                        border: TableBorder(
                            top: BorderSide(color: Colors.white),
                            bottom: BorderSide(color: Colors.white),
                            left: BorderSide(color: Colors.white),
                            right: BorderSide(color: Colors.white)),
                        children: [
                          ...unsettledBuyRecent!.data!
                              .map((tableData) => TableRow(
                                      children: [
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              tableData.tradeNumber.toString(),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              amountToInrFormat(double.parse(
                                                  tableData.price!)),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: Text(
                                              tableData.bought.toString(),
                                              textAlign: TextAlign.center,
                                            )),
                                        Container(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 5),
                                            child: double.parse(
                                                        tableData.gain!) >
                                                    0
                                                ? Text(
                                                    amountToInrFormat(
                                                        double.parse(
                                                            tableData.gain!)),
                                                    textAlign: TextAlign.center,
                                                  )
                                                : Text(
                                                    "{ ${amountToInrFormat(double.parse(tableData.gain!))} }",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        color: Colors.orange),
                                                  )),
                                      ],
                                      decoration: BoxDecoration(
                                          border: Border(
                                              top: BorderSide(
                                                  color: Colors.white)))))
                              .toList()
                        ],
                      ),
                    ),
                  ),
                )
              : Container(),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Settled buy profit'),
              Text(
                '${double.parse(unsettledBuyRecent!.settledBuyProfit!) > 0 ? "+" : ""} ${amountToInrFormat(double.parse(unsettledBuyRecent!.settledBuyProfit!))}',
                style: TextStyle(
                  color: double.parse(unsettledBuyRecent!.settledBuyProfit!) > 0
                      ? Colors.green
                      : Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Unsettled cash'),
              Text(amountToInrFormat(
                  double.parse(unsettledBuyRecent!.unsettledCash!))),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Unsettled stocks'),
              Text(unsettledBuyRecent!.unsettledStocks!.toString()),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Average unsettled cost'),
              Text(amountToInrFormat(
                  double.parse(unsettledBuyRecent!.averageUnsettledCost!))),
            ],
          ),
        ],
      ),
      margin: EdgeInsets.only(
        left: 15,
        right: 15,
      ),
    );
  }

  Widget settledTradeWidget() {
    return Container(
      // height: MediaQuery.of(context).size.height * 0.45,
      // width: MediaQuery.of(context).size.width * 0.45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            child: TextButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return SettledClosestTradeCsvDialog(
                        stockName: _selectedStock,
                      );
                    });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.download,
                    color: Colors.blue,
                  ),
                  Text(
                    "CSV",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Container(
            decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(color: Colors.white),
                    left: BorderSide(color: Colors.white),
                    right: BorderSide(color: Colors.white))),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (int i = 0; i < settledTradeTableTitle.length; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          for (int j = 0;
                              j < settledTradeTableTitle.length;
                              j++) {
                            if (i == j) {
                              settledTradeTableTitle[j].selected = true;
                              settledTradeTableTitle[j].orderIncreasing =
                                  !settledTradeTableTitle[j].orderIncreasing!;
                              sortSettledTrades(j,
                                  settledTradeTableTitle[j].orderIncreasing!);
                            } else {
                              settledTradeTableTitle[j].selected = false;
                              settledTradeTableTitle[j].orderIncreasing =
                                  !settledTradeTableTitle[j].orderIncreasing!;
                            }
                          }
                        },
                        child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                    child: Text(
                                  settledTradeTableTitle[i].buttonTitle!,
                                  textAlign: TextAlign.center,
                                )),
                                if (settledTradeTableTitle[i].selected!)
                                  Icon(
                                    settledTradeTableTitle[i].orderIncreasing!
                                        ? Icons.arrow_upward
                                        : Icons.arrow_downward,
                                    color: Colors.blue,
                                    size: 18,
                                  )
                              ],
                            )),
                      ),
                    ),
                ]),
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.57,
            child: RawScrollbar(
              thumbColor: Colors.blue,
              thickness: 4,
              radius: Radius.circular(18),
              thumbVisibility: true,
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder(
                      top: BorderSide(color: Colors.white),
                      bottom: BorderSide(color: Colors.white),
                      left: BorderSide(color: Colors.white),
                      right: BorderSide(color: Colors.white)),
                  children: [
                    ...settledTrade!.data!
                        .map((tableData) => TableRow(
                                children: [
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        amountToInrFormat(double.parse(
                                            tableData.purchasePrice!)),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        amountToInrFormat(
                                            double.parse(tableData.salePrice!)),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        tableData.shares.toString(),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: double.parse(tableData.profit!) >=
                                              0
                                          ? Text(
                                              amountToInrFormat(double.parse(
                                                  tableData.profit!)),
                                              textAlign: TextAlign.center,
                                            )
                                          : Text(
                                              "{ ${amountToInrFormat(double.parse(tableData.profit!))} }",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.orange),
                                            )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        formatUtcToLocalDate(
                                            tableData.purchaseDate!)!,
                                        textAlign: TextAlign.center,
                                      )),
                                ],
                                decoration: BoxDecoration(
                                    border: Border(
                                        top: BorderSide(color: Colors.white)))))
                        .toList(),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Settled profit',
                // style: TextStyle(color: Colors.white),
              ),
              Text(
                '+ ${amountToInrFormat(double.parse(settledTrade!.totalProfit!))}',
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ],
      ),
      margin: EdgeInsets.only(
        left: 15,
        right: 15,
      ),
    );
  }

  Widget allTradeWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        filterDataByTimeAllTrade(),
        allTrade!.data!.isNotEmpty
            ? Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      child: TextButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return AllTradeCsvDialog(
                                    stockName: _selectedStock, duration: 3);
                              });
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.download,
                              color: Colors.blue,
                            ),
                            Text(
                              "CSV",
                              style: TextStyle(
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          border: Border(
                              top: BorderSide(color: Colors.white),
                              left: BorderSide(color: Colors.white),
                              right: BorderSide(color: Colors.white))),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            for (int i = 0; i < allTradeTableTitle.length; i++)
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    for (int j = 0;
                                        j < allTradeTableTitle.length;
                                        j++) {
                                      if (i == j) {
                                        allTradeTableTitle[j].selected = true;
                                        allTradeTableTitle[j].orderIncreasing =
                                            !allTradeTableTitle[j]
                                                .orderIncreasing!;
                                        sortAllTrade(
                                            j,
                                            allTradeTableTitle[j]
                                                .orderIncreasing!);
                                      } else {
                                        allTradeTableTitle[j].selected = false;
                                        allTradeTableTitle[j].orderIncreasing =
                                            !allTradeTableTitle[j]
                                                .orderIncreasing!;
                                      }
                                    }
                                  },
                                  child: Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Expanded(
                                              child: Text(
                                            allTradeTableTitle[i].buttonTitle!,
                                            textAlign: TextAlign.center,
                                          )),
                                          if (allTradeTableTitle[i].selected!)
                                            Icon(
                                              allTradeTableTitle[i]
                                                      .orderIncreasing!
                                                  ? Icons.arrow_upward
                                                  : Icons.arrow_downward,
                                              color: Colors.blue,
                                              size: 18,
                                            )
                                        ],
                                      )),
                                ),
                              ),
                          ]),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height * 0.535,
                      child: RawScrollbar(
                        thumbColor: Colors.blue,
                        thickness: 4,
                        radius: Radius.circular(18),
                        thumbVisibility: true,
                        child: SingleChildScrollView(
                          child: Table(
                            border: TableBorder(
                                top: BorderSide(color: Colors.white),
                                bottom: BorderSide(color: Colors.white),
                                left: BorderSide(color: Colors.white),
                                right: BorderSide(color: Colors.white)),
                            children: [
                              ...allTrade!.data!
                                  .map((tableData) => TableRow(
                                          children: [
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: Text(
                                                  tableData.tradeNumber
                                                      .toString(),
                                                  textAlign: TextAlign.center,
                                                )),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: tableData.bought! >= 0
                                                    ? Text(
                                                        tableData.bought
                                                            .toString(),
                                                        textAlign:
                                                            TextAlign.center,
                                                      )
                                                    : Text(
                                                        "{ ${tableData.bought!} }",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            color:
                                                                Colors.orange),
                                                      )),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: Text(
                                                  amountToInrFormat(
                                                      double.parse(
                                                          tableData.price!)),
                                                  textAlign: TextAlign.center,
                                                )),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: double.parse(
                                                            tableData.cost!) >=
                                                        0
                                                    ? Text(
                                                        amountToInrFormat(
                                                            double.parse(
                                                                tableData
                                                                    .cost!)),
                                                        textAlign:
                                                            TextAlign.center,
                                                      )
                                                    : Text(
                                                        "{ ${amountToInrFormat(double.parse(tableData.cost!))} }",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            color:
                                                                Colors.orange),
                                                      )),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: double.parse(tableData
                                                            .profit!) >=
                                                        0
                                                    ? Text(
                                                        amountToInrFormat(
                                                            double.parse(
                                                                tableData
                                                                    .profit!)),
                                                        textAlign:
                                                            TextAlign.center,
                                                      )
                                                    : Text(
                                                        "{ ${amountToInrFormat(double.parse(tableData.profit!))} }",
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                            color:
                                                                Colors.orange),
                                                      )),
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 5),
                                                child: Text(
                                                  tableData.purchaseDate!,
                                                  textAlign: TextAlign.center,
                                                )),
                                          ],
                                          decoration: BoxDecoration(
                                              border: Border(
                                                  top: BorderSide(
                                                      color: Colors.white)))))
                                  .toList(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                margin: EdgeInsets.only(
                  left: 15,
                  right: 15,
                ),
              )
            : Container(
                margin: EdgeInsets.only(top: 10, left: 18),
                child: Text("No records available"),
              ),
      ],
    );
  }

  Widget alphaGainAnalysisWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        alphaGainCsvDialog(),
        Container(
          height: MediaQuery.of(context).size.height * 0.65,
          margin: EdgeInsets.only(right: 50, top: 5, bottom: 10),
          child: LineChart(
            LineChartData(
              lineBarsData: alphaGainGraphData,
              // clipData: FlClipData.all(),
              // minX: 0,
              // minY: 0,
              // maxX: 500,
              gridData: FlGridData(
                getDrawingHorizontalLine: (value) {
                  return FlLine(
                      color: Colors.white,
                      dashArray: [10, 5],
                      strokeWidth: 0.6);
                },
                getDrawingVerticalLine: (value) {
                  return FlLine(
                      color: Colors.white,
                      dashArray: [10, 5],
                      strokeWidth: 0.6);
                },
              ),
              maxY: null,
              lineTouchData: LineTouchData(
                // getTouchedSpotIndicator: (barData, spotIndexes) {
                //   print("gareed ${barData.spots}");
                //   return [
                //     TouchedSpotIndicatorData(FlLine(color: Colors.red), FlDotData(
                //       getDotPainter: (p0, p1, p2, p3) {
                //         return FlDotCirclePainter(color: Colors.white);
                //       },
                //     ))
                //   ];
                // },
                // handleBuiltInTouches: false,
                touchTooltipData: LineTouchTooltipData(
                  getTooltipItems: (value) {
                    List<LineTooltipItem> tooltipData = [];
                    // for (var spotData in value) {
                    //   print("paneer: ${spotData.bar} ${value.length}");
                    //   tooltipData.add(LineTooltipItem(
                    //       "Execution price: ${spotData.x}\nStock value: ${spotData.y}\nTrade Execution time: ${formatUtcToLocal(graphData[spotData.spotIndex].createdAt)}",
                    //       TextStyle(color: Colors.white)));
                    // }
                    for (int i = 0; i < value.length; i++) {
                      if (i == value.length - 1) {
                        tooltipData
                            .add(LineTooltipItem("", TextStyle(fontSize: 0)));
                      } else {
                        tooltipData.add(LineTooltipItem(
                            "${i == 0 ? 'Price: ${value[i].x}\n' : ''}Alpha gain: ${value[i].y}",
                            TextStyle(color: Colors.white),
                            textAlign: TextAlign.left));
                      }
                    }
                    return tooltipData;
                  },
                  fitInsideHorizontally: true,
                  fitInsideVertically: true,
                ),
                touchSpotThreshold: 3,
              ),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  axisNameWidget: Text("Price"),
                  sideTitles: SideTitles(
                    showTitles: true,
                    // interval: 30,
                    getTitlesWidget: (value, meta) {
                      Widget axisTitle = Text(formatter.format(value));
                      // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                      if (value == meta.max) {
                        final remainder = value % meta.appliedInterval;
                        if (remainder != 0.0 &&
                            remainder / meta.appliedInterval < 0.5) {
                          axisTitle = const SizedBox.shrink();
                        }
                      }

                      return SideTitleWidget(
                          axisSide: meta.axisSide, child: axisTitle);
                    },
                    reservedSize: 25,
                  ),
                  axisNameSize: 16,
                ),
                leftTitles: AxisTitles(
                  axisNameWidget: Text("Alpha gain"),
                  axisNameSize: 16,
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 50,
                    getTitlesWidget: (value, meta) {
                      Widget axisTitle = Text(formatter.format(value));
                      // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                      if (value == meta.max) {
                        final remainder = value % meta.appliedInterval;
                        if (remainder != 0.0 &&
                            remainder / meta.appliedInterval < 0.5) {
                          axisTitle = const SizedBox.shrink();
                        }
                      }
                      return SideTitleWidget(
                          axisSide: meta.axisSide, child: axisTitle);
                    },
                  ),
                ),
                topTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: false,
                  ),
                ),
              ),
              borderData: FlBorderData(
                show: true,
                border: Border(
                  left: BorderSide(color: Colors.white),
                  bottom: BorderSide(color: Colors.white),
                ),
              ),
              // backgroundColor: Colors.white,
            ),
            swapAnimationDuration: Duration(milliseconds: 150), // Optional
            swapAnimationCurve: Curves.linear, // Optional
          ),
        ),
        Container(
          margin: EdgeInsets.only(right: 20),
          alignment: Alignment.centerRight,
          child: Row(
            children: [
              Icon(
                Icons.fiber_manual_record,
                color: Colors.orange,
                size: 15,
              ),
              SizedBox(
                width: 5,
              ),
              Text("Alpha gain"),
            ],
            mainAxisSize: MainAxisSize.min,
          ),
        )
      ],
    );
  }

  Widget actualVsComputedAlphaWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        actualVsComputedAlphaCsvDialog(),
        Container(
            height: MediaQuery.of(context).size.height * 0.65,
            margin: EdgeInsets.only(
              right: 50,
              top: 0,
            ),
            child: LineChart(
              LineChartData(
                lineBarsData: actualVsComputedAlphaGraphData,
                // clipData: FlClipData.all(),
                // minX: 0,
                // minY: 0,
                // maxX: 500,
                gridData: FlGridData(
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                        color: Colors.white,
                        dashArray: [10, 5],
                        strokeWidth: 0.6);
                  },
                  getDrawingVerticalLine: (value) {
                    print(value);
                    return FlLine(
                        color: Colors.white,
                        dashArray: [10, 5],
                        strokeWidth: 0.6);
                  },
                ),
                maxY: null,
                lineTouchData: LineTouchData(
                  // touchCallback: (p0, p1) {
                  //   print("pak ${p1!.lineBarSpots!.length}");
                  // },
                  // getTouchedSpotIndicator: (barData, spotIndexes) {
                  //   print("gareed ${barData.spots}");
                  //   return [
                  //     TouchedSpotIndicatorData(FlLine(color: Colors.red), FlDotData(
                  //       getDotPainter: (p0, p1, p2, p3) {
                  //         return FlDotCirclePainter(color: Colors.white);
                  //       },
                  //     ))
                  //   ];
                  // },
                  // handleBuiltInTouches: false,
                  touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (value) {
                        List<LineTooltipItem> tooltipData = [];
                        // for (var spotData in value) {
                        //   print("paneer: ${spotData.bar} ${value.length}");
                        //   tooltipData.add(LineTooltipItem(
                        //       "Execution price: ${spotData.x}\nStock value: ${spotData.y}\nTrade Execution time: ${formatUtcToLocal(graphData[spotData.spotIndex].createdAt)}",
                        //       TextStyle(color: Colors.white)));
                        // }
                        for (int i = 0; i < value.length; i++) {
                          if (i % 2 == 0) {
                            tooltipData.add(
                                LineTooltipItem("", TextStyle(fontSize: 0)));
                          } else {
                            tooltipData.add(LineTooltipItem(
                                "${i == 1 ? 'Price: ${value[i].x}\n' : ''}",
                                TextStyle(color: Colors.white),
                                textAlign: TextAlign.left,
                                children: [
                                  TextSpan(
                                      text:
                                          "${value[i].bar.color!.value == Color(0xffff9800).value ? 'Computed α' : 'Actual α'}: ${value[i].y}",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500))
                                ]));
                          }
                        }
                        return tooltipData;
                      },
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                      tooltipHorizontalAlignment: FLHorizontalAlignment.right),
                  touchSpotThreshold: 3,
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    axisNameWidget: Text("Price"),
                    sideTitles: SideTitles(
                      showTitles: true,
                      // interval: 30,
                      getTitlesWidget: (value, meta) {
                        Widget axisTitle = Text(formatter.format(value));
                        // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                        if (value == meta.max) {
                          final remainder = value % meta.appliedInterval;
                          if (remainder != 0.0 &&
                              remainder / meta.appliedInterval < 0.5) {
                            axisTitle = const SizedBox.shrink();
                          }
                        }

                        return SideTitleWidget(
                            axisSide: meta.axisSide, child: axisTitle);
                      },
                      reservedSize: 25,
                    ),
                    axisNameSize: 16,
                  ),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text("Quantity"),
                    axisNameSize: 16,
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 50,
                      getTitlesWidget: (value, meta) {
                        Widget axisTitle = Text(formatter.format(value));
                        // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                        if (value == meta.max) {
                          final remainder = value % meta.appliedInterval;
                          if (remainder != 0.0 &&
                              remainder / meta.appliedInterval < 0.5) {
                            axisTitle = const SizedBox.shrink();
                          }
                        }
                        return SideTitleWidget(
                            axisSide: meta.axisSide, child: axisTitle);
                      },
                    ),
                  ),
                  topTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: false,
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    left: BorderSide(color: Colors.white),
                    bottom: BorderSide(color: Colors.white),
                  ),
                ),
                // backgroundColor: Colors.white,
              ),
              swapAnimationDuration: Duration(milliseconds: 150), // Optional
              swapAnimationCurve: Curves.linear, // Optional
            )),
        Container(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(
                Icons.fiber_manual_record,
                color: Colors.orange,
                size: 15,
              ),
              SizedBox(
                width: 5,
              ),
              Text("Alpha"),
              SizedBox(
                width: 10,
              ),
              Icon(
                Icons.fiber_manual_record,
                color: Colors.blue,
                size: 15,
              ),
              SizedBox(
                width: 5,
              ),
              Text("Actual quantity"),
              SizedBox(
                width: 35,
              ),
            ],
            // mainAxisSize: MainAxisSize.min,
          ),
        )
      ],
    );
  }

  Widget settledTradeRecentWidget() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            child: TextButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return SettledClosestTradeCsvDialog(
                        stockName: _selectedStock,
                      );
                    });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.download,
                    color: Colors.blue,
                  ),
                  Text(
                    "CSV",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
            ),
          ),
          Container(
            decoration: BoxDecoration(
                border: Border(
                    top: BorderSide(color: Colors.white),
                    left: BorderSide(color: Colors.white),
                    right: BorderSide(color: Colors.white))),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (int i = 0; i < settledTradeRecentTableTitle.length; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          for (int j = 0;
                              j < settledTradeRecentTableTitle.length;
                              j++) {
                            if (i == j) {
                              settledTradeRecentTableTitle[j].selected = true;
                              settledTradeRecentTableTitle[j].orderIncreasing =
                                  !settledTradeRecentTableTitle[j]
                                      .orderIncreasing!;
                              sortSettledRecentTrades(
                                  j,
                                  settledTradeRecentTableTitle[j]
                                      .orderIncreasing!);
                            } else {
                              settledTradeRecentTableTitle[j].selected = false;
                              settledTradeRecentTableTitle[j].orderIncreasing =
                                  !settledTradeRecentTableTitle[j]
                                      .orderIncreasing!;
                            }
                          }
                        },
                        child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 5),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                    child: Text(
                                  settledTradeRecentTableTitle[i].buttonTitle!,
                                  textAlign: TextAlign.center,
                                )),
                                if (settledTradeRecentTableTitle[i].selected!)
                                  Icon(
                                    settledTradeRecentTableTitle[i]
                                            .orderIncreasing!
                                        ? Icons.arrow_upward
                                        : Icons.arrow_downward,
                                    color: Colors.blue,
                                    size: 18,
                                  )
                              ],
                            )),
                      ),
                    ),
                ]),
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.574,
            child: RawScrollbar(
              thumbColor: Colors.blue,
              thickness: 4,
              radius: Radius.circular(18),
              thumbVisibility: true,
              child: SingleChildScrollView(
                child: Table(
                  border: TableBorder(
                      top: BorderSide(color: Colors.white),
                      bottom: BorderSide(color: Colors.white),
                      left: BorderSide(color: Colors.white),
                      right: BorderSide(color: Colors.white)),
                  children: [
                    ...settledTradeRecent!.data!
                        .map((tableData) => TableRow(
                                children: [
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        amountToInrFormat(double.parse(
                                            tableData.purchasePrice!)),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        amountToInrFormat(
                                            double.parse(tableData.salePrice!)),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        tableData.shares.toString(),
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: double.parse(tableData.profit!) > 0
                                          ? Text(
                                              amountToInrFormat(double.parse(
                                                  tableData.profit!)),
                                              textAlign: TextAlign.center,
                                            )
                                          : Text(
                                              "{ ${amountToInrFormat(double.parse(tableData.profit!))} }",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.orange),
                                            )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        formatUtcToLocalDate(
                                            tableData.purchaseDate!)!,
                                        textAlign: TextAlign.center,
                                      )),
                                ],
                                decoration: BoxDecoration(
                                    border: Border(
                                        top: BorderSide(color: Colors.white)))))
                        .toList(),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Settled profit',
                // style: TextStyle(color: Colors.white),
              ),
              Text(
                '+ ${amountToInrFormat(double.parse(settledTradeRecent!.totalProfit!))}',
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ],
      ),
      margin: EdgeInsets.only(
        left: 15,
        right: 15,
      ),
    );
  }

  Widget stockListDropdown() {
    return _stockListApiCall
        ? stockListDropdownButton()
        : CircularProgressIndicator();
  }

  Widget stockListDropdownButton() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          padding: EdgeInsets.zero,
          iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
          hint: Text(
            _selectedStockDropdownPlaceholder!,
            style: TextStyle(color: Colors.white),
          ),
          value: _selectedStock,
          onChanged: (value) {
            _selectedStock = value;
            if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 1 &&
                _selectedTimePeriod!.timePeriodNumber != 0) {
              getPriceStockValueGraphData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 2) {
              getUnsettledBuysData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 1 &&
                _selectedTimePeriod!.timePeriodNumber == 0) {
              graphData.clear();
              selectedGraphData.clear();
              _graphDataAvailable = false;
              warningMessage = "Please select Duration";
              selectDurationAccVsPricePopUp();
              _updateState();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 3) {
              getSettledTradeData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 4) {
              getUnsettledBuysRecentData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 5) {
              getSettledTradeRecentData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 6 &&
                selectedTimeForAllTrade!.timePeriodNumber == 0) {
              allTrade = null;
              warningMessage = "Please select duration";
              selectDurationAllTradePopUp();
              _updateState();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 6 &&
                selectedTimeForAllTrade!.timePeriodNumber != 0) {
              getAllTradeData();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 7) {
              getActualVsComputedAlpha();
            } else if (value != 'Tickers' &&
                _selectedAnalysisType!.itemId == 8) {
              getAlphaGain();
            } else {
              clearAll();
              _selectedTimePeriod = timePeriodOptions[0];
              selectedTimeForAllTrade = timePeriodOptionsForAllTrade[0];
              warningMessage = "Please select ticker";
              _updateState();
            }
          },
          dropdownColor: Colors.black,
          items: selectedStockList
              .map(
                (String? stock) => DropdownMenuItem<String>(
                  child: Text(
                    stock!,
                    style: TextStyle(color: Colors.white),
                  ),
                  value: stock,
                ),
              )
              .toList(),
        ),
      ),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(5)),
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: 45,
    );
  }

  Widget accountVsPriceLineChart() {
    return LineChart(
      LineChartData(
        lineBarsData: selectedGraphData,

        gridData: FlGridData(
          getDrawingHorizontalLine: (value) {
            return FlLine(
                color: Colors.white, dashArray: [10, 5], strokeWidth: 0.6);
          },
          getDrawingVerticalLine: (value) {
            return FlLine(
                color: Colors.white, dashArray: [10, 5], strokeWidth: 0.6);
          },
        ),
        maxY: null,
        lineTouchData: LineTouchData(
          // touchCallback: (p0, p1) {
          //   print("pak ${p1!.lineBarSpots!.length}");
          // },
          touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (value) {
                List<LineTooltipItem> tooltipData = [];

                for (int i = 0; i < value.length; i++) {
                  if (i == value.length - 1) {
                    tooltipData
                        .add(LineTooltipItem("", TextStyle(fontSize: 0)));
                  } else {
                    tooltipData.add(LineTooltipItem(
                        "${i == 0 ? 'Price: ${value[i].x}\n' : ''}Profit: ${value[i].y}",
                        TextStyle(color: Colors.white),
                        textAlign: TextAlign.left));
                  }
                }
                return tooltipData;
              },
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              tooltipHorizontalAlignment: FLHorizontalAlignment.right),
          touchSpotThreshold: 3,
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            axisNameWidget: Text("Price"),
            sideTitles: SideTitles(
              showTitles: true,
              // interval: 30,
              getTitlesWidget: (value, meta) {
                Widget axisTitle = Text(formatter.format(value));
                // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                if (value == meta.max) {
                  final remainder = value % meta.appliedInterval;
                  if (remainder != 0.0 &&
                      remainder / meta.appliedInterval < 0.5) {
                    axisTitle = const SizedBox.shrink();
                  }
                }

                return SideTitleWidget(
                    axisSide: meta.axisSide, child: axisTitle);
              },
              reservedSize: 25,
            ),
            axisNameSize: 16,
          ),
          leftTitles: AxisTitles(
            axisNameWidget: Text("Profit"),
            axisNameSize: 16,
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 50,
              getTitlesWidget: (value, meta) {
                Widget axisTitle = Text(formatter.format(value));
                // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                if (value == meta.max) {
                  final remainder = value % meta.appliedInterval;
                  if (remainder != 0.0 &&
                      remainder / meta.appliedInterval < 0.5) {
                    axisTitle = const SizedBox.shrink();
                  }
                }
                return SideTitleWidget(
                    axisSide: meta.axisSide, child: axisTitle);
              },
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: false,
            ),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border(
            left: BorderSide(color: Colors.white),
            bottom: BorderSide(color: Colors.white),
          ),
        ),
        // backgroundColor: Colors.white,
      ),
      swapAnimationDuration: Duration(milliseconds: 150), // Optional
      swapAnimationCurve: Curves.linear, // Optional
    );
  }

  Future<void> selectDurationAccVsPricePopUp() async {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (ctx, localSetState) {
            return AlertDialog(
              title: Text('Please select duration'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [filterDataByTimeDialogBox(localSetState)],
              ),
              actions: [
                Row(
                  children: [
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          getPriceStockValueGraphData();
                          Navigator.pop(context);
                        },
                        child: Text('proceed', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel', style: TextStyle(fontSize: 18)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.blue),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                  ],
                )
              ],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
                side: const BorderSide(
                  color: Colors.white,
                  width: 1,
                ),
              ),
              actionsAlignment: MainAxisAlignment.center,
              backgroundColor: const Color(0xFF15181F),
            );
          });
        });
  }

  Future<void> selectDurationAllTradePopUp() async {
    return showDialog(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (ctx, localSetState) {
            return AlertDialog(
              title: Text('Please select duration'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [filterDataByTimeAllDialogBox(localSetState)],
              ),
              actions: [
                Row(
                  children: [
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          getAllTradeData();
                          Navigator.pop(context);
                        },
                        child: Text('proceed', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel', style: TextStyle(fontSize: 18)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.blue),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                  ],
                )
              ],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
                side: const BorderSide(
                  color: Colors.white,
                  width: 1,
                ),
              ),
              actionsAlignment: MainAxisAlignment.center,
              backgroundColor: const Color(0xFF15181F),
            );
          });
        });
  }

  Widget profitVsPriceCsvDialog() {
    return Container(
      child: TextButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (context) {
                return ProfitVsPriceCsvDialog(
                    stockName: _selectedStock,
                    duration: _selectedTimePeriod!.timePeriodNumber);
              });
        },
        child: Row(
          children: [
            Icon(
              Icons.download,
              color: Colors.blue,
            ),
            Text(
              "CSV",
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
          ],
        ),
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
      ),
      margin: EdgeInsets.fromLTRB(0, 0, 18, 0),
    );
  }

  Widget actualVsComputedAlphaCsvDialog() {
    return Container(
      child: TextButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (context) {
                return ActualVsComputedAlphaCsvDialog(
                  stockName: _selectedStock,
                );
              });
        },
        child: Text(
          "Download CSV",
          style: TextStyle(
            color: Colors.cyan,
          ),
        ),
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
      ),
      margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
    );
  }

  Widget alphaGainCsvDialog() {
    return Container(
      child: TextButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (context) {
                return AlphaGainCsvDialog(
                  stockName: _selectedStock,
                );
              });
        },
        child: Text(
          "Download CSV",
          style: TextStyle(
            color: Colors.cyan,
          ),
        ),
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
      ),
      margin: EdgeInsets.fromLTRB(0, 0, 18, 0),
    );
  }

  Widget mainAnalysisTypeWidget(AnalysisType analysisType) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      decoration: BoxDecoration(
          border: Border.all(width: 1, color: Colors.blue),
          borderRadius: BorderRadius.circular(10),
          color: _mainSelectedTypeOfAnalytic.itemId == analysisType.itemId
              ? Colors.blue
              : null),
      padding: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      child: TextButton(
          onPressed: () {
            _mainSelectedTypeOfAnalytic = analysisType;
            switch (analysisType.itemId) {
              case 0:
                {
                  _selectedAnalysisType = _analysisTypesTrade[0];
                  break;
                }
              case 1:
                {
                  _selectedAnalysisType = _analysisTypesAlpha[0];
                  break;
                }
            }
            _updateState();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (analysisType.itemId == 0)
                Container(
                  child: FaIcon(
                    FontAwesomeIcons.chartLine,
                    color: Colors.white,
                  ),
                ),
              if (analysisType.itemId == 1)
                Container(
                  alignment: Alignment.centerRight,
                  width: 25,
                  height: 25,
                  child: Image.asset(
                    "lib/assets/icons/alpha-icon.png",
                    color: Colors.white,
                    // height: 27,
                  ),
                ),
              if (analysisType.itemId == 2)
                Container(
                  alignment: Alignment.centerRight,
                  width: 25,
                  height: 25,
                  child: Image.asset(
                    "lib/assets/icons/ladder4.png",
                    color: Colors.white,
                    height: 27,
                  ),
                ),
              if (analysisType.itemId == 3)
                Container(
                  child: Icon(
                    Icons.account_balance_outlined,
                    color: Colors.white,
                  ),
                ),
              SizedBox(
                width: 10,
              ),
              Text(
                analysisType.itemString!,
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          )),
    );
  }

  Widget _mainProfitVsPriceTime(TradeAnalyticsTimeDropdown timeOption) {
    return TextButton(
        onPressed: () {
          _selectedTimePeriod = timeOption;
          if (_selectedTimePeriod!.timePeriodNumber != 0) {
            getPriceStockValueGraphData();
          } else {
            graphData.clear();
            selectedGraphData.clear();
            _graphDataAvailable = false;
            _updateState();
          }
        },
        child: Text(
          timeOption.timePeriod,
          style: TextStyle(
            color: _selectedTimePeriod!.timePeriodNumber ==
                    timeOption.timePeriodNumber
                ? Colors.blue
                : Colors.white,
          ),
        ));
  }

  Widget _mainProfitVsPriceLg() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 50,
                ),
                ...timePeriodOptions
                    .map((timeOption) => _mainProfitVsPriceTime(timeOption))
              ],
            ),
            profitVsPriceCsvDialog(),
          ],
        ),
        !_graphDataAvailable
            ? Container(
                margin: EdgeInsets.only(top: 10, left: 40),
                child: Text(warningMessage!),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      height: MediaQuery.of(context).size.height * 0.65,
                      // width: MediaQuery.of(context).size.width * 0.5,
                      margin: EdgeInsets.only(right: 50, top: 15, bottom: 10),
                      child: accountVsPriceLineChart()),
                ],
              ),
      ],
    );
  }

  Widget _mainTradeTabularAnalysis() {
    return Column(
      children: [
        _selectedAnalysisType!.itemId == 2
            ? unsettledBuy != null
                ? unsettledBuyTableWidget()
                : Container(
                    margin: EdgeInsets.only(top: 10, left: 40),
                    child: Text(warningMessage!),
                  )
            : Container(),
        _selectedAnalysisType!.itemId == 3
            ? settledTrade != null
                ? settledTradeWidget()
                : Container(
                    margin: EdgeInsets.only(top: 10, left: 40),
                    child: Text(warningMessage!),
                  )
            : Container(),
        _selectedAnalysisType!.itemId == 4
            ? unsettledBuyRecent != null
                ? unsettledBuyRecentTableWidget()
                : Container(
                    margin: EdgeInsets.only(top: 10, left: 40),
                    child: Text(warningMessage!),
                  )
            : Container(),
        _selectedAnalysisType!.itemId == 5
            ? settledTradeRecent != null
                ? settledTradeRecentWidget()
                : Container(
                    margin: EdgeInsets.only(top: 10, left: 40),
                    child: Text(warningMessage!),
                  )
            : Container(),
        _selectedAnalysisType!.itemId == 6
            ? allTrade != null
                ? allTradeWidget()
                : Container(
                    margin: EdgeInsets.only(top: 10, left: 40),
                    child: Text(warningMessage!),
                  )
            : Container(),
      ],
    );
  }

  Widget _mainTradeAnalysisLg() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
              height: MediaQuery.of(context).size.height * 0.07,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 50,
                      ),
                      Text(
                        widget.userSelectedStock,
                        style: TextStyle(fontSize: 20),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      analysisDropdownTrade(),
                    ],
                  )
                ],
              )),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _mainProfitVsPriceLg()),
              Expanded(child: _mainTradeTabularAnalysis())
            ],
          ),
        ],
      ),
    );
  }

  Widget _mainAlphaChartLg() {
    return Container(
      child: Column(
        children: [
          _selectedAnalysisType!.itemId == 7
              ? actualVsComputedAlpha != null
                  ? actualVsComputedAlphaWidget()
                  : Container(
                      margin: EdgeInsets.only(top: 10, left: 40),
                      child: Text(warningMessage!),
                    )
              : Container(),
          _selectedAnalysisType!.itemId == 8
              ? alphaGain != null
                  ? alphaGainAnalysisWidget()
                  : Container(
                      margin: EdgeInsets.only(top: 10, left: 40),
                      child: Text(warningMessage!),
                    )
              : Container(),
        ],
      ),
    );
  }

  Widget _mainAlphaTableLg() {
    return Container();
  }

  Widget _mainAlphaAnalysisLg() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
              height: MediaQuery.of(context).size.height * 0.07,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 50,
                      ),
                      Text(
                        widget.userSelectedStock,
                        style: TextStyle(fontSize: 20),
                      )
                    ],
                  ),
                  Row(
                    children: [
                      analysisDropdownAlpha(),
                    ],
                  )
                ],
              )),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _mainAlphaChartLg()),
              Expanded(child: _mainAlphaTableLg())
            ],
          ),
        ],
      ),
    );
  }

  Widget _mainHeaderLg() {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      height: AppBar().preferredSize.height * 1.1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                color: Colors.white,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.07,
            child: Row(
              children: [
                ..._mainTypesOfAnalytics
                    .map((analysisType) => mainAnalysisTypeWidget(analysisType))
              ],
            ),
          ),
          Row(
            children: [
              Column(
                children: [
                  Container(
                    child: Image.asset(
                      "lib/assets/logos/dozendiamond_logo.jpeg",
                      fit: BoxFit.contain,
                      height: MediaQuery.of(context).size.height * 0.06,
                      width: MediaQuery.of(context).size.width * 0.35,
                    ),
                  ),
                  Text(_appVersion, style: TextStyle(color: Colors.white)),
                ],
              ),
              IconButton(
                icon: FaIcon(
                  FontAwesomeIcons.circleUser,
                  color: Colors.white,
                  size: 35,
                ),
                padding: EdgeInsets.zero,
                onPressed: () {},
                hoverColor: Colors.blue.withOpacity(0.5),
              ),
              SizedBox(
                width: 20,
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget mainAnalysisLg() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _mainHeaderLg(),
            Container(
                height: MediaQuery.of(context).size.height * 0.82,
                child: Column(
                  children: [
                    if (_mainSelectedTypeOfAnalytic.itemId == 0)
                      _mainTradeAnalysisLg(),
                    if (_mainSelectedTypeOfAnalytic.itemId == 1)
                      _mainAlphaAnalysisLg(),
                  ],
                )),
          ],
        ),
      ),
    );
  }

  // SingleChildScrollView(
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 SizedBox(
  //                   height: AppBar().preferredSize.height * 1.2,
  //                 ),
  //                 Container(
  //                   margin: EdgeInsets.symmetric(horizontal: 18, vertical: 5),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.start,
  //                     children: [
  //                       Expanded(
  //                         child: Text(
  //                           "${widget.userSelectedStock}  ${widget.userSelectedAnalysis.itemString!}",
  //                           style: TextStyle(
  //                             fontSize: 20,
  //                           ),
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //                 SizedBox(
  //                   height: 10,
  //                 ),
  //                 Container(
  //                   margin: EdgeInsets.symmetric(horizontal: 18),
  //                   child: Wrap(
  //                     children: [
  //                       // stockListDropdown(),
  //                       SizedBox(
  //                         width: 10,
  //                         // height: 50,
  //                       ),
  //                       // analysisDropdown(),
  //                       SizedBox(
  //                         width: 10,
  //                         // height: 50,
  //                       ),
  //                       if (_selectedAnalysisType!.itemId == 1)
  //                         filterDataByTime(),
  //                       if (_selectedAnalysisType!.itemId == 6)
  //                         filterDataByTimeAllTrade(),
  //                     ],
  //                   ),
  //                 ),
  //                 _selectedAnalysisType!.itemId == 0
  //                     ? _selectedStock == 'Tickers'
  //                         ? Container(
  //                             margin: EdgeInsets.only(top: 10, left: 18),
  //                             child: Text("Please select ticker"),
  //                           )
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 18),
  //                             child: Text("Please select analysis type"),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 1
  //                     ? !_graphDataAvailable
  //                         ? Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                         : Column(
  //                             crossAxisAlignment: CrossAxisAlignment.end,
  //                             mainAxisSize: MainAxisSize.min,
  //                             children: [
  //                               profitVsPriceCsvDialog(),
  //                               Container(
  //                                   height: MediaQuery.of(context).size.height *
  //                                       0.5,
  //                                   width: MediaQuery.of(context).size.width,
  //                                   margin: EdgeInsets.only(
  //                                       right: 50, top: 5, bottom: 10),
  //                                   child: accountVsPriceLineChart()),
  //                               Container(
  //                                 alignment: Alignment.centerRight,
  //                                 child: Row(
  //                                   children: [
  //                                     Icon(
  //                                       Icons.fiber_manual_record,
  //                                       color: const Color.fromARGB(
  //                                           255, 255, 0, 0),
  //                                       size: 15,
  //                                     ),
  //                                     SizedBox(
  //                                       width: 5,
  //                                     ),
  //                                     Text("Sell"),
  //                                     SizedBox(
  //                                       width: 10,
  //                                     ),
  //                                     Icon(
  //                                       Icons.fiber_manual_record,
  //                                       color: Color.fromARGB(255, 0, 255, 34),
  //                                       size: 15,
  //                                     ),
  //                                     SizedBox(
  //                                       width: 5,
  //                                     ),
  //                                     Text("Buy"),
  //                                     SizedBox(
  //                                       width: 35,
  //                                     ),
  //                                   ],
  //                                   mainAxisSize: MainAxisSize.min,
  //                                 ),
  //                               )
  //                             ],
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 2
  //                     ? unsettledBuy != null
  //                         ? unsettledBuyTableWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 3
  //                     ? settledTrade != null
  //                         ? settledTradeWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 4
  //                     ? unsettledBuyRecent != null
  //                         ? unsettledBuyRecentTableWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 5
  //                     ? settledTradeRecent != null
  //                         ? settledTradeRecentWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 6
  //                     ? allTrade != null
  //                         ? allTradeWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 7
  //                     ? actualVsComputedAlpha != null
  //                         ? actualVsComputedAlphaWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //                 _selectedAnalysisType!.itemId == 8
  //                     ? alphaGain != null
  //                         ? alphaGainAnalysisWidget()
  //                         : Container(
  //                             margin: EdgeInsets.only(top: 10, left: 40),
  //                             child: Text(warningMessage!),
  //                           )
  //                     : Container(),
  //               ],
  //             ),
  //           ),

  final formatter = NumberFormat.compact(locale: "en_US", explicitSign: false);
  @override
  Widget build(BuildContext context) {
    html.window.localStorage['initialRoute'] = "/web-analytics";
    html.window.localStorage['selectedStock'] = widget.userSelectedStock;

    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      // drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            ResponsiveWidget(largeScreen: mainAnalysisLg()),
            // CustomHomePageAppBar(
            //   leadingAction: _triggerDrawer,
            //   backButton: true,
            // ),
          ],
        ),
      ),
    );
  }

  void clearAll() {
    // graphData.clear();
    // hiddenGraphData.clear();
    // selectedGraphData.clear();
    // _graphDataAvailable = false;
    unsettledBuy = null;
    settledTrade = null;
    settledTradeRecent = null;
    unsettledBuyRecent = null;
    allTrade = null;
    actualVsComputedAlpha = null;
    alphaGain = null;
    actualVsComputedAlphaGraphData.clear();
    hiddenAlphaGainGraphData.clear();
    alphaGainGraphData.clear();
  }

  Future<void> getUnsettledBuysData() async {
    clearAll();
    ApiDataProvider()
        .tradeAnalyticsUnsettledBuyTable(
            TradeAnalyticsUnsettledBuyTableRequest(stockName: _selectedStock),
            false)
        .then((value) {
      if (value!.status!) {
        unsettledBuy = value;
        _updateState();
      } else {}
    });
  }

  Future<void> getUnsettledBuysRecentData() async {
    clearAll();
    ApiDataProvider()
        .tradeAnalyticsUnsettledBuyTable(
            TradeAnalyticsUnsettledBuyTableRequest(stockName: _selectedStock),
            true)
        .then((value) {
      if (value!.status!) {
        unsettledBuyRecent = value;
        _updateState();
      } else {}
    });
  }

  Future<void> getPriceStockValueGraphData() async {
    // clearAll();

    ApiDataProvider()
        .tradeAnalyticsPriceValueGraph(TradeAnalyticsPriceValueGraphRequest(
            month: _selectedTimePeriod!.timePeriodNumber,
            stockName: _selectedStock))
        .then((value) {
      graphData.clear();
      hiddenGraphData.clear();
      selectedGraphData.clear();
      _graphDataAvailable = false;
      if (value!.status!) {
        graphData = value.data!;

        for (var i = 0; i < value.data!.length; i++) {
          hiddenGraphData.add(FlSpot(double.parse(value.data![i].price!),
              double.parse(value.data![i].profit!)));
          selectedGraphData.add(LineChartBarData(
            spots: [
              FlSpot(double.parse(value.data![i].price!),
                  double.parse(value.data![i].profit!))
            ],
            color: Color.fromARGB(255, 0, 145, 255),
            dotData: FlDotData(
              getDotPainter: (p0, p1, p2, p3) {
                if (value.data![i].type == 'BUY') {
                  if (i == 0) {
                    return FlDotCrossPainter(
                        color: Color.fromARGB(255, 0, 255, 34), size: 12);
                  } else if (i == value.data!.length - 1) {
                    return FlDotCrossPainter(
                        color: Color.fromARGB(255, 0, 255, 34), size: 12);
                  } else {
                    return FlDotCirclePainter(
                        color: Color.fromARGB(255, 0, 255, 34));
                  }
                } else if (value.data![i].type == 'SELL') {
                  if (i == 0) {
                    return FlDotCrossPainter(
                        color: const Color.fromARGB(255, 255, 0, 0), size: 12);
                  } else if (i == value.data!.length - 1) {
                    return FlDotCrossPainter(
                        color: const Color.fromARGB(255, 255, 0, 0), size: 12);
                  } else {
                    return FlDotCirclePainter(
                        color: const Color.fromARGB(255, 255, 0, 0));
                  }
                }
                return FlDotCirclePainter(color: Colors.yellow);
              },
            ),
          ));
        }
        selectedGraphData.add(LineChartBarData(
          spots: hiddenGraphData,
          color: Color.fromARGB(255, 0, 145, 255),
          dotData: FlDotData(
            getDotPainter: (p0, p1, p2, p3) {
              for (var i = 0; i < graphData.length; i++) {
                if (p0.x == double.parse(graphData[i].price!) &&
                    p0.y == double.parse(graphData[i].profit!)) {
                  if (graphData[i].type == 'BUY') {
                    if (i == 0) {
                      return FlDotCrossPainter(
                          color: Color.fromARGB(255, 0, 255, 34), size: 12);
                    } else if (i == graphData.length - 1) {
                      return FlDotCrossPainter(
                          color: Color.fromARGB(255, 0, 255, 34), size: 12);
                    } else {
                      return FlDotCirclePainter(
                          color: Color.fromARGB(255, 0, 255, 34));
                    }
                  } else if (graphData[i].type == 'SELL') {
                    if (i == 0) {
                      return FlDotCrossPainter(
                          color: const Color.fromARGB(255, 255, 0, 0),
                          size: 12);
                    } else if (i == graphData.length - 1) {
                      return FlDotCrossPainter(
                          color: const Color.fromARGB(255, 255, 0, 0),
                          size: 12);
                    } else {
                      return FlDotCirclePainter(
                          color: const Color.fromARGB(255, 255, 0, 0));
                    }
                  }
                }
              }

              return FlDotCirclePainter(color: Colors.yellow);
            },
          ),
        ));
        _graphDataAvailable = selectedGraphData.length > 0;
        _updateState();
      }
    });
  }

  Future<void> getSettledTradeData() async {
    clearAll();
    ApiDataProvider()
        .settledTradeTable(
            SettledTradeTableRequest(stockName: _selectedStock), false)
        .then((value) {
      if (value!.data!.isNotEmpty) {
        settledTrade = value;
      } else {
        warningMessage = "No records available";
      }
      _updateState();
    });
  }

  Future<void> getSettledTradeRecentData() async {
    clearAll();
    ApiDataProvider()
        .settledTradeTable(
            SettledTradeTableRequest(stockName: _selectedStock), false)
        .then((value) {
      if (value!.data!.isNotEmpty) {
        settledTradeRecent = value;
      } else {
        settledTradeRecent = null;
        warningMessage = "No records available";
      }
      _updateState();
    });
  }

  Future<void> getAllTradeData() async {
    clearAll();
    ApiDataProvider()
        .allTradeAnalyticsTable(AllTradeAnalyticsRequest(
      stockName: _selectedStock,
      month: selectedTimeForAllTrade!.timePeriodNumber,
    ))
        .then((value) {
      allTrade = value;
      _updateState();
    });
  }

  String? formatUtcToLocalDate(String? utcTime) {
    DateTime unFormatedUtcTime =
        new DateFormat("dd/MM/yyyy").parse(utcTime!, true);
    DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
    DateFormat outputFormat = DateFormat('dd-MM-yy');

    String localTime =
        outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
    return localTime;
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider().tradeAnalyticStockList().then((value) {
        _stockListApiCall = true;
        selectedStockList = value!.data!;
        selectedStockList.insert(0, 'Tickers');
        if (value.data!.isNotEmpty) {
          _selectedStock = value.data![0];
          // getPriceStockValueGraphData();
        } else {
          _selectedStockDropdownPlaceholder = "No stocks available";
        }
        _updateState();
      });
    });
  }

  Future<void> getActualVsComputedAlpha() async {
    clearAll();
    // 100 indicates fetching all records from starting
    ApiDataProvider()
        .actualVsCalculatedAlpha(
            ActualVscomputedAlphaRequest(month: 100, stockName: _selectedStock))
        .then((value) {
      if (value!.status!) {
        actualVsComputedAlpha = value;
        if (value.data!.isNotEmpty) {
          List<FlSpot> actualAlpha = [];
          List<FlSpot> computedAlpha = [];
          value.data!.forEach((stockData) {
            computedAlpha.add(FlSpot(double.parse(stockData.price!),
                double.parse(stockData.alpha!)));
            actualAlpha.add(FlSpot(double.parse(stockData.price!),
                stockData.stocksHeld!.toDouble()));

            actualVsComputedAlphaGraphData.add(LineChartBarData(
              spots: [
                FlSpot(double.parse(stockData.price!),
                    double.parse(stockData.alpha!))
              ],
              color: Color.fromARGB(255, 0, 145, 255),
              dotData: FlDotData(
                getDotPainter: (p0, p1, p2, p3) {
                  return FlDotCirclePainter(color: Colors.orange);
                },
              ),
            ));
            actualVsComputedAlphaGraphData.add(LineChartBarData(
              spots: [
                FlSpot(double.parse(stockData.price!),
                    stockData.stocksHeld!.toDouble())
              ],
              color: Color.fromARGB(255, 0, 145, 255),
              dotData: FlDotData(
                getDotPainter: (p0, p1, p2, p3) {
                  return FlDotCirclePainter(color: Colors.blue);
                },
              ),
            ));
          });
          actualVsComputedAlphaGraphData.add(LineChartBarData(
            spots: actualAlpha,
            color: Color.fromARGB(255, 0, 145, 255),
            dotData: FlDotData(
              getDotPainter: (p0, p1, p2, p3) {
                return FlDotCirclePainter(color: Colors.blue);
              },
            ),
          ));
          actualVsComputedAlphaGraphData.add(LineChartBarData(
            spots: computedAlpha,
            color: Colors.orange,
            dotData: FlDotData(
              getDotPainter: (p0, p1, p2, p3) {
                return FlDotCirclePainter(color: Colors.orange);
              },
            ),
          ));
        }
      } else {
        warningMessage = "Insufficient trade record for analysis";
      }
      _updateState();
    });
  }

  Future<void> getAlphaGain() async {
    clearAll();
    // 100 indicates fetching all records from starting
    ApiDataProvider()
        .alphaGainAnalysis(
            AlphaGainAnalysisRequest(month: 100, stockName: _selectedStock))
        .then((value) {
      if (value!.status!) {
        alphaGain = value;
        for (var graphData in value.data!) {
          if (graphData.alphaGain! != "NaN") {
            hiddenAlphaGainGraphData.add(FlSpot(double.parse(graphData.price!),
                double.parse(graphData.alphaGain!)));

            alphaGainGraphData.add(LineChartBarData(
              spots: [
                FlSpot(double.parse(graphData.price!),
                    double.parse(graphData.alphaGain!))
              ],
              color: Color.fromARGB(255, 0, 145, 255),
              dotData: FlDotData(getDotPainter: (p0, p1, p2, p3) {
                return FlDotCirclePainter(color: Colors.orange, radius: 3);
              }),
              // isCurved: true,
            ));
          }
        }
        alphaGainGraphData.add(LineChartBarData(
          spots: hiddenAlphaGainGraphData,
          color: Color.fromARGB(255, 0, 145, 255),
          dotData: FlDotData(
            getDotPainter: (p0, p1, p2, p3) {
              return FlDotCirclePainter(color: Colors.orange, radius: 3);
            },
          ),
        ));
      } else {
        warningMessage = "Insufficient trade records for analysis";
      }
      _updateState();
    });
  }

  String? formatUtcToLocal(String? utcTime) {
    DateTime unFormatedUtcTime =
        new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(utcTime!, true);
    DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
    DateFormat outputFormat = DateFormat('dd/MM/yyyy hh:mm:ss a');

    String localTime =
        outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
    return localTime;
  }

  String amountToInrFormat(double amount) {
    return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
  }

  void sortUnsettledBuys(int titleIndex, bool increasingOrder) {
    if (unsettledBuy != null && unsettledBuy!.data!.isNotEmpty) {
      switch (titleIndex) {
        case 0:
          {
            if (increasingOrder) {
              unsettledBuy!.data!
                  .sort((a, b) => a.tradeNumber!.compareTo(b.tradeNumber!));
            } else {
              unsettledBuy!.data!
                  .sort((a, b) => b.tradeNumber!.compareTo(a.tradeNumber!));
            }
            _updateState();
            break;
          }
        case 1:
          {
            if (increasingOrder) {
              unsettledBuy!.data!.sort((a, b) =>
                  double.parse(a.price!).compareTo(double.parse(b.price!)));
            } else {
              unsettledBuy!.data!.sort((a, b) =>
                  double.parse(b.price!).compareTo(double.parse(a.price!)));
            }
            _updateState();
            break;
          }
        case 2:
          {
            if (increasingOrder) {
              unsettledBuy!.data!
                  .sort((a, b) => a.bought!.compareTo(b.bought!));
            } else {
              unsettledBuy!.data!
                  .sort((a, b) => b.bought!.compareTo(a.bought!));
            }
            _updateState();
            break;
          }
        case 3:
          {
            if (increasingOrder) {
              unsettledBuy!.data!.sort((a, b) =>
                  double.parse(a.gain!).compareTo(double.parse(b.gain!)));
            } else {
              unsettledBuy!.data!.sort((a, b) =>
                  double.parse(b.gain!).compareTo(double.parse(a.gain!)));
            }
            _updateState();
            break;
          }
      }
    }
  }

  void sortUnsettledBuysRecent(int titleIndex, bool increasingOrder) {
    if (unsettledBuyRecent != null && unsettledBuyRecent!.data!.isNotEmpty) {
      switch (titleIndex) {
        case 0:
          {
            if (increasingOrder) {
              unsettledBuyRecent!.data!
                  .sort((a, b) => a.tradeNumber!.compareTo(b.tradeNumber!));
            } else {
              unsettledBuyRecent!.data!
                  .sort((a, b) => b.tradeNumber!.compareTo(a.tradeNumber!));
            }
            _updateState();
            break;
          }
        case 1:
          {
            if (increasingOrder) {
              unsettledBuyRecent!.data!.sort((a, b) =>
                  double.parse(a.price!).compareTo(double.parse(b.price!)));
            } else {
              unsettledBuyRecent!.data!.sort((a, b) =>
                  double.parse(b.price!).compareTo(double.parse(a.price!)));
            }
            _updateState();
            break;
          }
        case 2:
          {
            if (increasingOrder) {
              unsettledBuyRecent!.data!
                  .sort((a, b) => a.bought!.compareTo(b.bought!));
            } else {
              unsettledBuyRecent!.data!
                  .sort((a, b) => b.bought!.compareTo(a.bought!));
            }
            _updateState();
            break;
          }
        case 3:
          {
            if (increasingOrder) {
              unsettledBuyRecent!.data!.sort((a, b) =>
                  double.parse(a.gain!).compareTo(double.parse(b.gain!)));
            } else {
              unsettledBuyRecent!.data!.sort((a, b) =>
                  double.parse(b.gain!).compareTo(double.parse(a.gain!)));
            }
            _updateState();
            break;
          }
      }
    }
  }

  void sortAllTrade(int titleIndex, bool increasingOrder) {
    if (allTrade != null && allTrade!.data!.isNotEmpty) {
      switch (titleIndex) {
        case 0:
          {
            if (increasingOrder) {
              allTrade!.data!
                  .sort((a, b) => a.tradeNumber!.compareTo(b.tradeNumber!));
            } else {
              allTrade!.data!
                  .sort((a, b) => b.tradeNumber!.compareTo(a.tradeNumber!));
            }
            _updateState();
            break;
          }
        case 1:
          {
            if (increasingOrder) {
              allTrade!.data!.sort((a, b) => a.bought!.compareTo(b.bought!));
            } else {
              allTrade!.data!.sort((a, b) => b.bought!.compareTo(a.bought!));
            }
            _updateState();
            break;
          }
        case 2:
          {
            if (increasingOrder) {
              allTrade!.data!.sort((a, b) =>
                  double.parse(a.price!).compareTo(double.parse(b.price!)));
            } else {
              allTrade!.data!.sort((a, b) =>
                  double.parse(b.price!).compareTo(double.parse(a.price!)));
            }
            _updateState();
            break;
          }
        case 3:
          {
            if (increasingOrder) {
              allTrade!.data!.sort((a, b) => a.cost!.compareTo(b.cost!));
            } else {
              allTrade!.data!.sort((a, b) => b.cost!.compareTo(a.cost!));
            }
            _updateState();
            break;
          }
        case 4:
          {
            if (increasingOrder) {
              allTrade!.data!.sort((a, b) => a.profit!.compareTo(b.profit!));
            } else {
              allTrade!.data!.sort((a, b) => b.profit!.compareTo(a.profit!));
            }
            _updateState();
            break;
          }
        case 5:
          {
            if (increasingOrder) {
              allTrade!.data!
                  .sort((a, b) => a.tradeNumber!.compareTo(b.tradeNumber!));
            } else {
              allTrade!.data!
                  .sort((a, b) => b.tradeNumber!.compareTo(a.tradeNumber!));
            }
            _updateState();
            break;
          }
      }
    }
  }

  void sortSettledTrades(int titleIndex, bool increasingOrder) {
    if (settledTrade != null && settledTrade!.data!.isNotEmpty) {
      switch (titleIndex) {
        case 0:
          {
            if (increasingOrder) {
              settledTrade!.data!
                  .sort((a, b) => a.purchasePrice!.compareTo(b.purchasePrice!));
            } else {
              settledTrade!.data!
                  .sort((a, b) => b.purchasePrice!.compareTo(a.purchasePrice!));
            }
            _updateState();
            break;
          }
        case 1:
          {
            if (increasingOrder) {
              settledTrade!.data!.sort((a, b) => double.parse(a.salePrice!)
                  .compareTo(double.parse(b.salePrice!)));
            } else {
              settledTrade!.data!.sort((a, b) => double.parse(b.salePrice!)
                  .compareTo(double.parse(a.salePrice!)));
            }
            _updateState();
            break;
          }
        case 2:
          {
            if (increasingOrder) {
              settledTrade!.data!
                  .sort((a, b) => a.shares!.compareTo(b.shares!));
            } else {
              settledTrade!.data!
                  .sort((a, b) => b.shares!.compareTo(a.shares!));
            }
            _updateState();
            break;
          }
        case 3:
          {
            if (increasingOrder) {
              settledTrade!.data!.sort((a, b) =>
                  double.parse(a.profit!).compareTo(double.parse(b.profit!)));
            } else {
              settledTrade!.data!.sort((a, b) =>
                  double.parse(b.profit!).compareTo(double.parse(a.profit!)));
            }
            _updateState();
            break;
          }
        case 4:
          {
            if (increasingOrder) {
              settledTrade!.data!
                  .sort((a, b) => a.purchaseDate!.compareTo(b.purchaseDate!));
            } else {
              settledTrade!.data!
                  .sort((a, b) => b.purchaseDate!.compareTo(a.purchaseDate!));
            }
            _updateState();
            break;
          }
      }
    }
  }

  void sortSettledRecentTrades(int titleIndex, bool increasingOrder) {
    if (settledTradeRecent != null && settledTradeRecent!.data!.isNotEmpty) {
      switch (titleIndex) {
        case 0:
          {
            if (increasingOrder) {
              settledTradeRecent!.data!
                  .sort((a, b) => a.purchasePrice!.compareTo(b.purchasePrice!));
            } else {
              settledTradeRecent!.data!
                  .sort((a, b) => b.purchasePrice!.compareTo(a.purchasePrice!));
            }
            _updateState();
            break;
          }
        case 1:
          {
            if (increasingOrder) {
              settledTradeRecent!.data!.sort((a, b) =>
                  double.parse(a.salePrice!)
                      .compareTo(double.parse(b.salePrice!)));
            } else {
              settledTradeRecent!.data!.sort((a, b) =>
                  double.parse(b.salePrice!)
                      .compareTo(double.parse(a.salePrice!)));
            }
            _updateState();
            break;
          }
        case 2:
          {
            if (increasingOrder) {
              settledTradeRecent!.data!
                  .sort((a, b) => a.shares!.compareTo(b.shares!));
            } else {
              settledTradeRecent!.data!
                  .sort((a, b) => b.shares!.compareTo(a.shares!));
            }
            _updateState();
            break;
          }
        case 3:
          {
            if (increasingOrder) {
              settledTradeRecent!.data!.sort((a, b) =>
                  double.parse(a.profit!).compareTo(double.parse(b.profit!)));
            } else {
              settledTradeRecent!.data!.sort((a, b) =>
                  double.parse(b.profit!).compareTo(double.parse(a.profit!)));
            }
            _updateState();
            break;
          }
        case 4:
          {
            if (increasingOrder) {
              settledTradeRecent!.data!
                  .sort((a, b) => a.purchaseDate!.compareTo(b.purchaseDate!));
            } else {
              settledTradeRecent!.data!
                  .sort((a, b) => b.purchaseDate!.compareTo(a.purchaseDate!));
            }
            _updateState();
            break;
          }
      }
    }
  }
}
