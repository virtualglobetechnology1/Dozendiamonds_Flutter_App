import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/get_user_stock_draft_request.dart';
import 'package:dozen_diamond/models/trade_analytics_time_dropdown._model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/api_models/get_user_stock_draft_response.dart';
import '../widgets/custom_home_app_bar.dart';

class AnalyticsStockValuePrice extends StatefulWidget {
  const AnalyticsStockValuePrice({super.key});

  @override
  State<AnalyticsStockValuePrice> createState() =>
      _AnalyticsStockValuePriceState();
}

class _AnalyticsStockValuePriceState extends State<AnalyticsStockValuePrice> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  Map<int, List<FlSpot>> mapOfGraphData = {
    3: [
      FlSpot(50, 10000),
      FlSpot(48, 10000),
      FlSpot(47, 9990),
      FlSpot(46, 9970),
      FlSpot(45, 9940),
      FlSpot(46.5, 10000),
      FlSpot(47.5, 10030),
      FlSpot(46.25, 10005),
      FlSpot(45.25, 9975),
      FlSpot(44, 9925),
      FlSpot(45.2, 9985),
      FlSpot(46.4, 10033),
      FlSpot(47.6, 10069),
      FlSpot(48.8, 10093),
      FlSpot(50, 10105),
    ],
    6: [
      FlSpot(50, 200000),
      FlSpot(60, 230000),
      FlSpot(70, 240000),
      FlSpot(80, 250000),
      FlSpot(90, 220000),
      FlSpot(100, 235000),
      FlSpot(110, 250000),
      FlSpot(120, 260000),
      FlSpot(150, 280000),
      FlSpot(160, 230000),
      FlSpot(170, 235000),
      FlSpot(180, 250000),
      FlSpot(190, 240000),
      FlSpot(200, 250000),
      FlSpot(230, 280000),
    ],
    9: [
      FlSpot(50, 200000),
      FlSpot(50, 200000),
      FlSpot(60, 230000),
      FlSpot(70, 240000),
      FlSpot(80, 250000),
      FlSpot(80, 0000),
      FlSpot(100, 235000),
      FlSpot(80, 250000),
      FlSpot(120, 260000),
      FlSpot(150, 280000),
      FlSpot(160, 230000),
      FlSpot(170, 240000),
      FlSpot(180, 250000),
      FlSpot(190, 240000),
      FlSpot(200, 250000),
      FlSpot(210, 220000),
      FlSpot(220, 250000),
      FlSpot(230, 220000),
      FlSpot(250, 235000),
      FlSpot(260, 250000),
      FlSpot(270, 260000),
      FlSpot(280, 280000),
      FlSpot(290, 230000),
    ],
    12: [
      FlSpot(50, 200000),
      FlSpot(60, 300000),
      FlSpot(70, 100000),
      FlSpot(80, 400000),
      FlSpot(90, 500000),
      FlSpot(100, 800000),
      FlSpot(110, 100000),
      FlSpot(120, 300000),
      FlSpot(150, 200000),
    ]
  };
  List<FlSpot> selectedGraphData = [];
  List<TradeAnalyticsTimeDropdown> timePeriodOptions = [
    TradeAnalyticsTimeDropdown("3 months", 3),
    TradeAnalyticsTimeDropdown("6 months", 6),
    TradeAnalyticsTimeDropdown("9 months", 9),
    TradeAnalyticsTimeDropdown("12 months", 12),
  ];
  List<GetUserStockDraftResponse> selectedStockList = [];
  TradeAnalyticsTimeDropdown? _selectedTimePeriod;
  GetUserStockDraftResponse? _selectedStock;
  String? _selectedStockDropdownPlaceholder = "";
  bool _selectedApiCall = false;
  @override
  void initState() {
    super.initState();
    selectedGraphData = mapOfGraphData[3]!;
    _selectedTimePeriod = timePeriodOptions[0];
    getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getUserStocksDraftList(
              GetUserStockDraftRequest(regId: pref.getInt('reg_id').toString()))
          .then((value) {
        _selectedApiCall = true;
        selectedStockList = value!;
        if (value.isNotEmpty) {
          _selectedStock = value[0];
        } else {
          _selectedStockDropdownPlaceholder = "No stocks available";
        }
        _updateState();
      });
    });
  }

  Widget filterDataByTime() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TradeAnalyticsTimeDropdown>(
          value: _selectedTimePeriod,
          onChanged: (value) {
            _selectedTimePeriod = value;
            selectedGraphData =
                mapOfGraphData[_selectedTimePeriod!.timePeriodNumber]!;
            _updateState();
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
      padding: EdgeInsets.symmetric(horizontal: 10),
    );
  }

  Widget selectedStockListDropdown() {
    return _selectedApiCall
        ? selectedStockListDropdownButton()
        : CircularProgressIndicator();
  }

  Widget selectedStockListDropdownButton() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<GetUserStockDraftResponse>(
          hint: Text(
            _selectedStockDropdownPlaceholder!,
            style: TextStyle(color: Colors.white),
          ),
          value: _selectedStock,
          onChanged: (value) {
            _selectedStock = value;
            _updateState();
          },
          dropdownColor: Colors.black,
          items: selectedStockList
              .map(
                (GetUserStockDraftResponse stock) =>
                    DropdownMenuItem<GetUserStockDraftResponse>(
                  child: Text(
                    stock.symSecurityId!,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      // drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: AppBar().preferredSize.height * 1.5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      selectedStockListDropdown(),
                      filterDataByTime(),
                    ],
                  ),
                  SizedBox(
                    height: 45,
                  ),
                  Container(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.only(right: 50),
                    child: LineChart(
                      LineChartData(
                        lineBarsData: [
                          LineChartBarData(spots: selectedGraphData)
                        ],
                        // minX: 0,
                        // minY: 0,
                        // maxX: 280,
                        // maxY: 1000000,
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            axisNameWidget: Text("Price"),
                            sideTitles: SideTitles(
                              showTitles: true,
                              // interval: 30,
                              reservedSize: 25,
                            ),
                            axisNameSize: 16,
                          ),
                          leftTitles: AxisTitles(
                            axisNameWidget: Text("Stock value"),
                            axisNameSize: 16,
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 45,
                            ),
                          ),
                          topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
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
                      swapAnimationDuration:
                          Duration(milliseconds: 150), // Optional
                      swapAnimationCurve: Curves.linear, // Optional
                    ),
                  ),
                ],
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
              backButton: true,
            ),
          ],
        ),
      ),
    );
  }
}
