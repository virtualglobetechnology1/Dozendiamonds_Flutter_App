import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import '../../ZH_analysis/models/sort_toggle_button.dart';
import '../../global/services/num_formatting.dart';
import '../models/analytics_unsettled_recent_buy_table_request.dart';
import '../models/analytics_unsettled_recent_buy_table_response.dart'
    as unsettledBuyModel;
import '../services/analysis_unsettled_recent_buy_rest_api_service.dart';
import '../widgets/unsettled_recent_buys_csv_dialog.dart';

class AnalysisUnsettledRecentBuy extends StatefulWidget {
  final AnalysisType userSelectedAnalysis;
  final String userSelectedStock;
  const AnalysisUnsettledRecentBuy(
      {super.key,
      required this.userSelectedAnalysis,
      required this.userSelectedStock});

  @override
  State<AnalysisUnsettledRecentBuy> createState() =>
      _AnalysisUnsettledRecentBuyState();
}

class _AnalysisUnsettledRecentBuyState
    extends State<AnalysisUnsettledRecentBuy> {
  AnalysisType? _selectedAnalysisType;
  String? _selectedStock;
  String? warningMessage = "";
  List<SortToggleButton> unsettledBuyRecentTableTitle = [
    SortToggleButton(0, '#', true, true),
    SortToggleButton(1, 'Price', false, false),
    SortToggleButton(2, '#Buy', false, false),
    SortToggleButton(3, 'Gain', false, false),
  ];
  @override
  void initState() {
    super.initState();
    _selectedAnalysisType = widget.userSelectedAnalysis;
    _selectedStock = widget.userSelectedStock;
    getUnsettledBuysRecentData();
    // getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  unsettledBuyModel.AnalyticsUnsettledRecentBuyTableResponse?
      unsettledBuyRecent;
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
                      return UnsettledRecentBuysCsvDialog(
                          stockName: _selectedStock);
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
                  height: MediaQuery.of(context).size.height * 0.36,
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
                                              amountToInrFormat(
                                                      context,
                                                      double.parse(
                                                          tableData.price!)) ??
                                                  "N/A",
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
                                                            context,
                                                            double.parse(
                                                                tableData
                                                                    .gain!)) ??
                                                        "N/A",
                                                    textAlign: TextAlign.center,
                                                  )
                                                : Text(
                                                    "{ ${amountToInrFormat(context, double.parse(tableData.gain!))} }",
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
              Text('Settled trades profit'),
              Text(
                '${double.parse(unsettledBuyRecent!.settledBuyProfit!) > 0 ? "+" : ""} ${amountToInrFormat(context, double.parse(unsettledBuyRecent!.settledBuyProfit!))}',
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
              Text('Unsettled stocks cost'),
              Text(amountToInrFormat(context,
                      double.parse(unsettledBuyRecent!.unsettledCash!)) ??
                  "N/A"),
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
                      context,
                      double.parse(
                          unsettledBuyRecent!.averageUnsettledCost!)) ??
                  "N/A"),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Current price'),
              Text(amountToInrFormat(
                      context,
                      double.parse(
                          unsettledBuyRecent!.currentPrice ?? "0.0")) ??
                  "N/A"),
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

  Future<void> getUnsettledBuysRecentData() async {
    AnalysisUnsettledRecentBuyRestApiService()
        .analyticsUnsettledRecentBuyTable(
            AnalyticsUnsettledRecentBuyTableRequest(stockName: _selectedStock),
            true)
        .then((value) {
      if (value!.status!) {
        unsettledBuyRecent = value;
        _updateState();
      } else {
        warningMessage = "No records available";
      }
    }).catchError((err) {
      print("error in getUnsetteledRecentBuy $err");
    });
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
                          ],
                        ),
                      ),
                      _selectedAnalysisType!.itemId == 4
                          ? unsettledBuyRecent != null
                              ? unsettledBuyRecentTableWidget()
                              : Container(
                                  margin: EdgeInsets.only(top: 10, left: 40),
                                  child: Text(warningMessage!),
                                )
                          : Container(),
                    ],
                  ),
<<<<<<< HEAD
                ),
=======
                  _selectedAnalysisType!.itemId == 11 // 4
                      ? unsettledBuyRecent != null
                          ? unsettledBuyRecentTableWidget()
                          : Container(
                              margin: EdgeInsets.only(top: 10, left: 40),
                              child: Text(warningMessage!),
                            )
                      : Container(),
                ],
>>>>>>> 247497c24907aaa04b742352abab60e9cc24112b
              ),
            ),
            CustomHomeAppBarWithProvider(
              backButton: true,
              widthOfWidget: screenWidth,
              isForPop: true,
            ),
          ],
        ),
      ),
    );
  }
}
