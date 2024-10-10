import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_Analysis/models/trade_analytics_time_dropdown_model.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import '../models/analytics_profit_vs_price_graph_request.dart';
import '../models/analytics_profit_vs_price_graph_response.dart';
import '../services/analysis_profit_vs_price_rest_api_service.dart';
import '../widgets/profit_vs_price_csv_dialog.dart';

class AnalysisProfitVsPrice extends StatefulWidget {
  final AnalysisType userSelectedAnalysis;
  final String userSelectedStock;
  const AnalysisProfitVsPrice(
      {super.key,
      required this.userSelectedAnalysis,
      required this.userSelectedStock});

  @override
  State<AnalysisProfitVsPrice> createState() => _AnalysisProfitVsPriceState();
}

class _AnalysisProfitVsPriceState extends State<AnalysisProfitVsPrice> {
  String? warningMessage = "";
  String? _selectedStock;
  TradeAnalyticsTimeDropdown? _selectedTimePeriod;
  AnalysisType? _selectedAnalysisType;
  AnalyticsProfitVsPriceGraphResponse? graphData;
  List<LineChartBarData> selectedGraphData = [];
  List<FlSpot> hiddenGraphData = [];
  List<TradeAnalyticsTimeDropdown> timePeriodOptions = [
    TradeAnalyticsTimeDropdown("Time", 0),
    TradeAnalyticsTimeDropdown("3 mos", 3),
    TradeAnalyticsTimeDropdown("6 mos", 6),
    TradeAnalyticsTimeDropdown("9 mos", 9),
    TradeAnalyticsTimeDropdown("12 mos", 12),
    TradeAnalyticsTimeDropdown("All", 100),
  ];
  final formatter = NumberFormat.compact(locale: "en_US", explicitSign: false);
  bool _graphDataAvailable = false;

  @override
  void initState() {
    super.initState();
    _selectedAnalysisType = widget.userSelectedAnalysis;
    _selectedStock = widget.userSelectedStock;
    _selectedTimePeriod = timePeriodOptions[timePeriodOptions.length - 1];
    getProfitVsPriceGraphData();
    // getSelectedStockList();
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
                        getProfitVsPriceGraphData();
                      } else {
                        graphData!.data!.clear();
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
                        graphData!.data!.clear();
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
        child: Text(
          "Download CSV",
          style: TextStyle(
            color: Color(0xFF0099CC),
          ),
        ),
        style: TextButton.styleFrom(padding: EdgeInsets.zero),
      ),
      margin: EdgeInsets.fromLTRB(0, 0, 18, 0),
    );
  }

  Future<void> getProfitVsPriceGraphData() async {
    try {
      graphData = await AnalysisProfitVsPriceRestApiService()
          .analyticsProfitVsPriceGraph(AnalyticsProfitVsPriceGraphRequest(
              month: _selectedTimePeriod!.timePeriodNumber,
              stockName: _selectedStock));

      if (graphData!.status!) {
        for (var i = 0; i < graphData!.data!.length; i++) {
          hiddenGraphData.add(FlSpot(double.parse(graphData!.data![i].price!),
              double.parse(graphData!.data![i].profit!)));
          selectedGraphData.add(LineChartBarData(
            spots: [
              FlSpot(double.parse(graphData!.data![i].price!),
                  double.parse(graphData!.data![i].profit!))
            ],
            // color: Color.fromARGB(255, 0, 145, 255),
            barWidth: 10,
            color: Colors.white,
            dotData: FlDotData(
              getDotPainter: (p0, p1, p2, p3) {
                if (graphData!.data![i].type == 'BUY') {
                  if (i == 0) {
                    return FlDotCrossPainter(
                        color: Color.fromARGB(255, 0, 255, 34), size: 12);
                  } else if (i == graphData!.data!.length - 1) {
                    return FlDotSquarePainter(
                        color: Color.fromARGB(255, 0, 255, 34), size: 8);
                  } else {
                    return FlDotCirclePainter(
                        color: Color.fromARGB(255, 0, 255, 34));
                  }
                } else if (graphData!.data![i].type == 'SELL') {
                  if (i == 0) {
                    return FlDotCrossPainter(
                        color: const Color.fromARGB(255, 255, 0, 0), size: 12);
                  } else if (i == graphData!.data!.length - 1) {
                    return FlDotSquarePainter(
                        color: const Color.fromARGB(255, 255, 0, 0), size: 8);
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

          // color: Color.fromARGB(255, 0, 145, 255),
          color: Colors.white,
          barWidth: 3,
          dotData: FlDotData(
            getDotPainter: (p0, p1, p2, p3) {
              for (var i = 0; i < graphData!.data!.length; i++) {
                if (p0.x == double.parse(graphData!.data![i].price!) &&
                    p0.y == double.parse(graphData!.data![i].profit!)) {
                  if (graphData!.data![i].type == 'BUY') {
                    if (i == 0) {
                      return FlDotCrossPainter(
                          color: Color.fromARGB(255, 0, 255, 34), size: 12);
                    } else if (i == graphData!.data!.length - 1) {
                      return FlDotSquarePainter(
                          color: Color.fromARGB(255, 0, 255, 34), size: 8);
                    } else {
                      return FlDotCirclePainter(
                          color: Color.fromARGB(255, 0, 255, 34));
                    }
                  } else if (graphData!.data![i].type == 'SELL') {
                    if (i == 0) {
                      return FlDotCrossPainter(
                          color: const Color.fromARGB(255, 255, 0, 0),
                          size: 12);
                    } else if (i == graphData!.data!.length - 1) {
                      return FlDotSquarePainter(
                          color: const Color.fromARGB(255, 255, 0, 0), size: 8);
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
      }
    } on HttpApiException catch (err) {
      print("getProfitVsPriceGraphData function $err");
    }

    _updateState();
  }

  Widget profitVsPriceLineChart() {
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
                    axisTitle = const SizedBox(
                      width: 20,
                    );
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
      // duration: Duration(milliseconds: 150),
      // curve: Curves.linear,
      swapAnimationDuration: Duration(milliseconds: 150), // Optional
      swapAnimationCurve: Curves.linear, // Optional
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Center(
                child: Container(
                  width: screenWidth == 0 ? null : screenWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppBar().preferredSize.height * 1.2,
                      ),
                      Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                "${widget.userSelectedStock}  ${widget.userSelectedAnalysis.itemString!}",
                                style: TextStyle(
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
<<<<<<< HEAD
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 18),
                        child: Wrap(
                          children: [
                            // stockListDropdown(),
                            SizedBox(
                              width: 10,
                              // height: 50,
                            ),
                            // analysisDropdown(),
                            SizedBox(
                              width: 10,
                              // height: 50,
                            ),
                            filterDataByTime(),
                          ],
                        ),
                      ),
                      _selectedAnalysisType!.itemId == 1
                          ? !_graphDataAvailable
                              ? Container(
                                  margin: EdgeInsets.only(top: 10, left: 40),
                                  child: Text(warningMessage!),
=======
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 18),
                    child: Wrap(
                      children: [
                        // stockListDropdown(),

                        filterDataByTime(),
                      ],
                    ),
                  ),
                  _selectedAnalysisType!.itemId == 1 ||
                          _selectedAnalysisType!.itemId == 13
                      ? !_graphDataAvailable
                          ? Container(
                              margin: EdgeInsets.only(top: 10, left: 40),
                              child: Text(warningMessage!),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                profitVsPriceCsvDialog(),
                                Container(
                                    height: MediaQuery.of(context).size.height *
                                        0.5,
                                    width: MediaQuery.of(context).size.width,
                                    margin: EdgeInsets.only(
                                        right: 50, top: 5, bottom: 10),
                                    child: profitVsPriceLineChart()),
                                Container(
                                  alignment: Alignment.centerRight,
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.fiber_manual_record,
                                        color: const Color.fromARGB(
                                            255, 255, 0, 0),
                                        size: 15,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Sell"),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Icon(
                                        Icons.fiber_manual_record,
                                        color: Color.fromARGB(255, 0, 255, 34),
                                        size: 15,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Buy"),
                                      SizedBox(
                                        width: 35,
                                      ),
                                    ],
                                    mainAxisSize: MainAxisSize.min,
                                  ),
>>>>>>> 247497c24907aaa04b742352abab60e9cc24112b
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    profitVsPriceCsvDialog(),
                                    Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.5,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        margin: EdgeInsets.only(
                                            right: 50, top: 5, bottom: 10),
                                        child: profitVsPriceLineChart()),
                                    Container(
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.fiber_manual_record,
                                            color: const Color.fromARGB(
                                                255, 255, 0, 0),
                                            size: 15,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text("Sell"),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Icon(
                                            Icons.fiber_manual_record,
                                            color:
                                                Color.fromARGB(255, 0, 255, 34),
                                            size: 15,
                                          ),
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text("Buy"),
                                          SizedBox(
                                            width: 35,
                                          ),
                                        ],
                                        mainAxisSize: MainAxisSize.min,
                                      ),
                                    )
                                  ],
                                )
                          : Container(),
                    ],
                  ),
                ),
              ),
            ),
            CustomHomeAppBarWithProvider(
              backButton: true,
              widthOfWidget: screenWidth,
              isForPop:
                  true, //these leadingAction button is not working, I have tired making it work, but it isn't.
            )
          ],
        ),
      ),
    );
  }
}
