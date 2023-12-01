import 'package:dozen_diamond/models/analysis_type.dart';
import 'package:dozen_diamond/screens/analytics.dart';
import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Provider/api_data_provider.dart';
import '../widgets/background_image.dart';
import 'dart:html' as html;

class SelectAnalysisType extends StatefulWidget {
  const SelectAnalysisType({super.key});

  @override
  State<SelectAnalysisType> createState() => _SelectAnalysisTypeState();
}

class _SelectAnalysisTypeState extends State<SelectAnalysisType> {
  List<AnalysisType> _analysisTypes = [
    AnalysisType(itemId: 1, itemString: 'Profit vs Price (Chart)'),
    AnalysisType(itemId: 2, itemString: 'Unsettled (Table) Closest buys'),
    AnalysisType(itemId: 3, itemString: 'Settled (Table) Closest buys'),
    AnalysisType(itemId: 4, itemString: 'Unsettled (Table) Recent buys'),
    AnalysisType(itemId: 5, itemString: 'Settled (Table) Recent buys'),
    AnalysisType(itemId: 6, itemString: 'All trade (Table)'),
    AnalysisType(itemId: 7, itemString: 'Actual vs Computed Alpha (Chart)'),
    AnalysisType(itemId: 8, itemString: 'Alpha gain (Chart)'),
  ];

  bool _stockListApiCall = false;
  List<String?> selectedStockList = [];
  String? _selectedStock;
  String? _selectedStockDropdownPlaceholder = "";
  String? warningMessage = "";

  @override
  void initState() {
    super.initState();
    warningMessage = "Please select ticker";
    getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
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

  Widget stockListDropdown() {
    return _stockListApiCall
        ? stockListDropdownButton()
        : Container(
            child: CircularProgressIndicator(),
            margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          );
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
            if (value == "Tickers") {
              warningMessage = "Please select ticker for analysis";
            } else {
              warningMessage = "";
            }
            _updateState();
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
      margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    html.window.localStorage['initialRoute'] = "/select-analytics";
    final GlobalKey<ScaffoldState> _key = GlobalKey();
    void _triggerDrawer() {
      _key.currentState!.openDrawer();
    }

    Widget analysisButton(AnalysisType analysisType) {
      return InkWell(
        onTap: () {
          if (_selectedStock == "Tickers") {
            Fluttertoast.showToast(msg: "Please select ticker for analysis");
          } else if (_selectedStockDropdownPlaceholder ==
              "No stocks available") {
            Fluttertoast.showToast(msg: "No stock available for analysis");
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return Analytics(
                userSelectedStock: _selectedStock!,
              );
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
                  style: TextStyle(fontSize: 18, color: Colors.white),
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

    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundImage(),
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7),
                    color: Colors.black,
                    border: Border.all(
                      width: 1,
                      color: Colors.white,
                    )),
                child: SingleChildScrollView(
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      // SizedBox(
                      //   height: AppBar().preferredSize.height * 1.5,
                      // ),
                      Container(
                        margin: EdgeInsets.fromLTRB(20, 0, 5, 0),
                        child: Text(
                          warningMessage!,
                          style: TextStyle(fontSize: 18, color: Colors.blue),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      stockListDropdown(),
                      // ..._analysisTypes
                      //     .map((analysisType) => analysisButton(analysisType))
                      //     .toList(),
                      SizedBox(
                        height: 25,
                      ),
                      OutlinedButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return Analytics(
                                // userSelectedAnalysis: _analysisTypes[0],
                                userSelectedStock: _selectedStock!,
                              );
                            }));
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Analytics",
                                style: TextStyle(fontSize: 18),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Icon(Icons.navigate_next)
                            ],
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(width: 1, color: Colors.blue),
                              padding: EdgeInsets.symmetric(
                                  vertical: 15, horizontal: 10)))
                    ],
                  ),
                ),
              ),
            ),
            // CustomHomePageAppBar(
            //   leadingAction: _triggerDrawer,
            //   backButton: true,
            // ),
          ],
        ),
      ),
    );
  }
}
