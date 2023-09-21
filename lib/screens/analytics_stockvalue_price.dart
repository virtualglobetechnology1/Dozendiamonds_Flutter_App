import 'package:dozen_diamond/Provider/api_data_provider.dart';

import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_request.dart';
import 'package:dozen_diamond/models/api_models/trade_analytics_price_value_graph_response.dart';
import 'package:dozen_diamond/models/trade_analytics_time_dropdown._model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  List<Data> graphData = [];
  List<FlSpot> selectedGraphData = [];
  List<TradeAnalyticsTimeDropdown> timePeriodOptions = [
    TradeAnalyticsTimeDropdown("Duration", 0),
    TradeAnalyticsTimeDropdown("3 months", 3),
    TradeAnalyticsTimeDropdown("6 months", 6),
    TradeAnalyticsTimeDropdown("9 months", 9),
    TradeAnalyticsTimeDropdown("12 months", 12),
  ];
  List<String?> selectedStockList = [];
  TradeAnalyticsTimeDropdown? _selectedTimePeriod;
  String? _selectedStock;
  String? _selectedStockDropdownPlaceholder = "";
  bool _stockListApiCall = false;
  bool _graphDataAvailable = false;
  @override
  void initState() {
    super.initState();
    // selectedGraphData = mapOfGraphData[3]!;
    _selectedTimePeriod = timePeriodOptions[0];
    getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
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

  Future<void> getPriceStockValueGraphData() async {
    selectedGraphData.clear();
    graphData.clear();
    ApiDataProvider()
        .tradeAnalyticsPriceValueGraph(TradeAnalyticsPriceValueGraphRequest(
            month: _selectedTimePeriod!.timePeriodNumber,
            stockName: _selectedStock))
        .then((value) {
      if (value!.status!) {
        graphData = value.data!;
        for (var graphData in value.data!) {
          selectedGraphData.add(
            FlSpot(
              double.parse(graphData.price!),
              double.parse(graphData.stockValue!),
            ),
          );
        }
        _graphDataAvailable = selectedGraphData.length > 0;
        _updateState();
        print(
            " test ${_selectedTimePeriod!.timePeriodNumber} ${_selectedStock} $_graphDataAvailable");
      }
    });
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider().tradeAnalyticStockList().then((value) {
        _stockListApiCall = true;
        selectedStockList = value!.data!;
        selectedStockList.insert(0, 'Tickers');
        if (value.data!.isNotEmpty) {
          _selectedStock = value.data![0];
          getPriceStockValueGraphData();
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
          onChanged: _selectedStock == 'Tickers'
              ? null
              : (value) {
                  _selectedTimePeriod = value;
                  if (value!.timePeriodNumber != 0) {
                    getPriceStockValueGraphData();
                  } else {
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
      height: 35,
    );
  }

  Widget selectedStockListDropdown() {
    return _stockListApiCall
        ? selectedStockListDropdownButton()
        : CircularProgressIndicator();
  }

  Widget selectedStockListDropdownButton() {
    return Container(
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          iconSize: _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
          hint: Text(
            _selectedStockDropdownPlaceholder!,
            style: TextStyle(color: Colors.white),
          ),
          value: _selectedStock,
          onChanged: (value) {
            _selectedStock = value;
            if (value != 'Tickers') {
              getPriceStockValueGraphData();
            } else {
              _selectedTimePeriod = timePeriodOptions[0];
              graphData.clear();
              selectedGraphData.clear();
              _graphDataAvailable = false;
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
      height: 35,
    );
  }

  final formatter = NumberFormat.compact(locale: "en_US", explicitSign: false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      // drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
              backButton: true,
            ),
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
                  !_graphDataAvailable
                      ? Container(
                          child: Text(_selectedStock != 'Tickers'
                              ? _selectedTimePeriod!.timePeriodNumber != 0
                                  ? "No trade data available"
                                  : "Please Select Duration"
                              : "Please Select Ticker"),
                        )
                      : Container(
                          // aspectRatio: 4 / 3,
                          height: MediaQuery.of(context).size.height * 0.5,
                          width: MediaQuery.of(context).size.width,
                          margin: EdgeInsets.only(right: 50),
                          child: LineChart(
                            LineChartData(
                              lineBarsData: [
                                LineChartBarData(
                                  spots: selectedGraphData,
                                  color: Colors.blueAccent,
                                  dotData: FlDotData(
                                    getDotPainter: (p0, p1, p2, p3) {
                                      for (var i = 0;
                                          i < graphData.length;
                                          i++) {
                                        if (p0.x ==
                                                double.parse(
                                                    graphData[i].price!) &&
                                            p0.y ==
                                                double.parse(
                                                    graphData[i].stockValue!)) {
                                          if (graphData[i].type == 'BUY') {
                                            return FlDotCirclePainter(
                                                color: Colors.greenAccent);
                                          } else if (graphData[i].type ==
                                              'SELL') {
                                            return FlDotCirclePainter(
                                                color: Colors.redAccent);
                                          }
                                        }
                                      }
                                      return FlDotCirclePainter(
                                          color: Colors.cyan);
                                    },
                                  ),
                                ),
                                // LineChartBarData(
                                //     spots: [selectedGraphData[5]],
                                //     color: Colors.blueAccent,
                                //     dotData: FlDotData(
                                //       getDotPainter: (p0, p1, p2, p3) {
                                //         for (var i = 0;
                                //             i < graphData.length;
                                //             i++) {
                                //           if (p0.x ==
                                //                   double.parse(
                                //                       graphData[i].price!) &&
                                //               p0.y ==
                                //                   double.parse(graphData[i]
                                //                       .stockValue!)) {
                                //             if (graphData[i].type == 'BUY') {
                                //               return FlDotCirclePainter(
                                //                   color: Colors.greenAccent);
                                //             } else if (graphData[i].type ==
                                //                 'SELL') {
                                //               return FlDotCirclePainter(
                                //                   color: Colors.redAccent);
                                //             }
                                //           }
                                //         }
                                //         return FlDotCirclePainter(
                                //             color: Colors.cyan);
                                //       },
                                //     ))
                              ],
                              // clipData: FlClipData.all(),
                              // minX: 0,
                              // minY: 0,
                              // maxX: 500,
                              maxY: null,
                              lineTouchData: LineTouchData(
                                // handleBuiltInTouches: false,
                                touchTooltipData: LineTouchTooltipData(
                                  getTooltipItems: (value) {
                                    List<LineTooltipItem> tooltipData = [];
                                    for (var spotData in value) {
                                      tooltipData.add(LineTooltipItem(
                                          "Execution price: ${spotData.x}\nStock value: ${spotData.y}\nTrade Execution time: ${formatUtcToLocal(graphData[spotData.spotIndex].createdAt)}",
                                          TextStyle(color: Colors.white)));
                                    }
                                    return tooltipData;
                                  },
                                  fitInsideHorizontally: true,
                                  fitInsideVertically: true,
                                ),
                                touchSpotThreshold: 10,
                              ),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  axisNameWidget: Text("Price"),
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    // interval: 30,
                                    getTitlesWidget: (value, meta) {
                                      Widget axisTitle =
                                          Text(formatter.format(value));
                                      // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                                      if (value == meta.max) {
                                        final remainder =
                                            value % meta.appliedInterval;
                                        if (remainder != 0.0 &&
                                            remainder / meta.appliedInterval <
                                                0.5) {
                                          axisTitle = const SizedBox.shrink();
                                        }
                                      }

                                      return SideTitleWidget(
                                          axisSide: meta.axisSide,
                                          child: axisTitle);
                                    },
                                    reservedSize: 25,
                                  ),
                                  axisNameSize: 16,
                                ),
                                leftTitles: AxisTitles(
                                  axisNameWidget: Text("Account value"),
                                  axisNameSize: 16,
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 50,
                                    getTitlesWidget: (value, meta) {
                                      Widget axisTitle =
                                          Text(formatter.format(value));
                                      // A workaround to hide the max value title as FLChart is overlapping it on top of previous
                                      if (value == meta.max) {
                                        final remainder =
                                            value % meta.appliedInterval;
                                        if (remainder != 0.0 &&
                                            remainder / meta.appliedInterval <
                                                0.5) {
                                          axisTitle = const SizedBox.shrink();
                                        }
                                      }
                                      return SideTitleWidget(
                                          axisSide: meta.axisSide,
                                          child: axisTitle);
                                    },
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
