import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZH_analysisAlpha/screens/analysis_alpha.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/analysisDifferentialCostVsNOS.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/analysisPriceVsNOS.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/analysisPriceVsValue.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/analysisValueVsNOS.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/averageCostVsNOS.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/averageCostVsPrice.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/screens/extraCashVsPrice.dart';
import 'package:dozen_diamond/ZH_analysisProfitVsPrice/screens/analysis_profit_vs_price.dart';
import 'package:dozen_diamond/ZH_analysisSettledClosestTrade/screens/analysis_settled_closest_trade.dart';
import 'package:dozen_diamond/ZH_analysisSettledRecentTrade/screens/analysis_settled_recent_trade.dart';
import 'package:dozen_diamond/ZH_analysisTradeAnalytics/screens/analysis_trade_analytics.dart';
import 'package:dozen_diamond/ZH_analysisUnsettledClosestBuy/screens/analysis_unsettled_closest_buy.dart';
import 'package:dozen_diamond/ZH_analysisUnsettledRecentBuy/screens/analysis_unsettled_recent_buy.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:provider/provider.dart';

import '../../DD_Navigation/widgets/nav_drawer.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/analytics_rest_api_service.dart';

class SelectAnalysisType extends StatefulWidget {
  const SelectAnalysisType({super.key});

  @override
  State<SelectAnalysisType> createState() => _SelectAnalysisTypeState();
}

class _SelectAnalysisTypeState extends State<SelectAnalysisType> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<AnalysisType> _analysisTypes = [
    AnalysisType(
      itemId: 1,
      itemString: 'Profit vs Price (Chart)',
    ),
    AnalysisType(itemId: 2, itemString: 'Price vs Number of stocks'),
    AnalysisType(itemId: 3, itemString: 'Price vs Value'),
    AnalysisType(itemId: 4, itemString: 'Value vs Number of stocks'),
    AnalysisType(itemId: 5, itemString: 'Extra Cash vs Price'),
    AnalysisType(itemId: 6, itemString: 'Average Cost vs Price'),
    AnalysisType(itemId: 7, itemString: 'Average Cost vs Number of stocks'),
    AnalysisType(
        itemId: 8, itemString: 'Differential Cost vs Number of stocks'),
    AnalysisType(itemId: 9, itemString: 'Unsettled (Table) Closest buys'),
    AnalysisType(itemId: 10, itemString: 'Settled (Table) Closest buys'),
    AnalysisType(itemId: 11, itemString: 'Unsettled (Table) Recent buys'),
    AnalysisType(itemId: 12, itemString: 'Settled (Table) Recent buys'),
    AnalysisType(itemId: 13, itemString: 'All trade (Table)'),
    AnalysisType(itemId: 14, itemString: 'Actual vs Computed Alpha (Chart)'),
    AnalysisType(itemId: 15, itemString: 'Alpha gain (Chart)'),
  ];

  bool _stockListApiCall = false;
  List<String?> selectedStockList = [];
  String? _selectedStock;
  String? _selectedStockDropdownPlaceholder = "";
  String? warningMessage = "";
  ApiStateProvider? _apiStateProvider;

  @override
  void initState() {
    super.initState();
    warningMessage = "Please select ticker";
    getSelectedStockList();
    _apiStateProvider = Provider.of<ApiStateProvider>(context, listen: false);
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      AnalyticsRestApiService().tradeAnalyticStockList().then((value) {
        ApiStateProvider().resetApiRetry();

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
      }).catchError((err) {
        restApiErrorDialog(context,
            error: err,
            action: getSelectedStockList,
            apiState: _apiStateProvider!);
      });
    });
  }

  Widget stockListDropdown() {
    return _stockListApiCall
        ? stockListDropdownButton()
        : Container(
            child: CircularProgressIndicator(),
            margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          );
  }

  Widget stockListDropdownButton() {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            padding: EdgeInsets.zero,
            iconSize:
                _stockListApiCall && selectedStockList.isEmpty ? 0.0 : 24.0,
            hint: Text(
              _selectedStockDropdownPlaceholder!,
              style: TextStyle(color: Colors.white),
            ),
            value: _selectedStock,
            onChanged: (value) {
              _selectedStock = value;
              if (value == "Tickers") {
                warningMessage = "Please select ticker for analysis";
              } else {
                warningMessage = "Please select analysis type";
              }
              _updateState();
            },
            dropdownColor: value.defaultTheme ? Colors.white : Colors.black,
            items: selectedStockList
                .map(
                  (String? stock) => DropdownMenuItem<String>(
                    child: Text(
                      stock!,
                    ),
                    value: stock,
                  ),
                )
                .toList(),
          ),
        ),
        decoration: BoxDecoration(
            border: Border.all(
                color: value.defaultTheme ? Colors.black : Colors.white),
            borderRadius: BorderRadius.circular(5)),
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 45,
        margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      );
    });
  }

  Widget analysisButton(AnalysisType analysisType) {
    return InkWell(
      onTap: () {
        if (_selectedStock == "Tickers" || !_stockListApiCall) {
          Fluttertoast.showToast(msg: "Please select ticker for analysis");
        } else if (_selectedStockDropdownPlaceholder == "No stocks available") {
          Fluttertoast.showToast(msg: "No stock available for analysis");
        } else {
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            switch (analysisType.itemId) {
              case 1:
                return AnalysisProfitVsPrice(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 2:
                return AnalysisPriceVsNumberOfStocks(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 3:
                return AnalysisPriceVsValue(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 4:
                return AnalysisValueVsNumberOfStocks(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 5:
                return ExtraCashVsPrice();
              case 6:
                return AverageCostVsPrice();
              case 7:
                return AverageCostVsNOS();
              case 8:
                return DifferentialCostVsNOS();
              case 9:
                return AnalysisUnsettledClosestBuy(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 10:
                return AnalysisSettledClosestTrade(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 11:
                return AnalysisUnsettledRecentBuy(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 12:
                return AnalysisSettledRecentTrade(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 14:
                return AnalysisTradeAnalytics(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 15:
                return AnalysisAlpha(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
              case 16:
                return AnalysisAlpha(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );

              default:
                return AnalysisProfitVsPrice(
                  userSelectedAnalysis: analysisType,
                  userSelectedStock: _selectedStock!,
                );
            }
          }));
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                analysisType.itemString!,
                style: TextStyle(fontSize: 18),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.blue,
              size: 15,
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      key: _key,
      drawer: NavigationDrawerWidget(),
      resizeToAvoidBottomInset: false,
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
                        height: AppBar().preferredSize.height * 1.5,
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(20, 0, 5, 0),
                        child: Text(
                          warningMessage!,
                          style:
                              TextStyle(fontSize: 18, color: Color(0xFF0099CC)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      stockListDropdown(),
                      ..._analysisTypes
                          .map((analysisType) => analysisButton(analysisType))
                          .toList(),
                    ],
                  ),
                ),
              ),
            ),
            MediaQuery.of(context).size.width < 768
                ? CustomHomeAppBarWithProvider(
                    backButton: false,
                    leadingAction: _triggerDrawer,
                    widthOfWidget:
                        screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                    )
                : CustomHomeAppBarWithProvider(
                    backButton: false,
                    leadingAction: _triggerDrawer,
                    widthOfWidget:
                        screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                    ),
          ],
        ),
      ),
    );
  }
}
