import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import '../../ZH_analysis/models/sort_toggle_button.dart';
import '../../global/services/num_formatting.dart';
import '../models/analytics_unsettled_closest_buy_table_request.dart';
import '../models/analytics_unsettled_closest_buy_table_response.dart'
    as unsettledBuyModel;
import '../services/analysis_unsettled_closest_buy_rest_api_service.dart';
import '../widgets/unsettled_closest_buys_csv_dialog.dart';

class AnalysisUnsettledClosestBuy extends StatefulWidget {
  final AnalysisType userSelectedAnalysis;
  final String userSelectedStock;
  const AnalysisUnsettledClosestBuy(
      {super.key,
      required this.userSelectedStock,
      required this.userSelectedAnalysis});

  @override
  State<AnalysisUnsettledClosestBuy> createState() =>
      _AnalysisUnsettledClosestBuyState();
}

class _AnalysisUnsettledClosestBuyState
    extends State<AnalysisUnsettledClosestBuy> {
  AnalysisType? _selectedAnalysisType;
  unsettledBuyModel.AnalyticsUnsettledClosestBuyTableResponse? unsettledBuy;
  String? _selectedStock;
  String? warningMessage = "";

  List<SortToggleButton> unsettledBuyTableTitle = [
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
    getUnsettledBuysData();
    // getSelectedStockList();
  }

  Future<void> getUnsettledBuysData() async {
    AnalysisUnsettledClosestBuyRestApiService()
        .analyticsUnsettledClosestBuyTable(
            AnalyticsUnsettledClosestBuyTableRequest(stockName: _selectedStock),
            false)
        .then((value) {
      if (value!.status!) {
        unsettledBuy = value;
        _updateState();
      } else {
        warningMessage = "No records available";
      }
    }).catchError((err) {
      print("Error from the getUnsettledBuyData $err");
    });
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void sortUnsettledClosestBuys(int titleIndex, bool increasingOrder) {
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

  Widget unsettledClosestBuyTableWidget() {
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
              child: Text(
                "Download CSV",
                style: TextStyle(
                  color: Color(0xFF0099CC),
                ),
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
                                        sortUnsettledClosestBuys(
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
                          ...unsettledBuy!.data!
                              .map(
                                (tableData) => TableRow(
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
                                        child: double.parse(tableData.gain!) > 0
                                            ? Text(
                                                amountToInrFormat(
                                                        context,
                                                        double.parse(
                                                            tableData.gain!)) ??
                                                    "N/A",
                                                textAlign: TextAlign.center,
                                              )
                                            : Text(
                                                amountToInrFormat(
                                                        context,
                                                        double.parse(
                                                            tableData.gain!)) ??
                                                    "N/A",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                    color: Colors.orange),
                                              )),
                                  ],
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              )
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
                '${double.parse(unsettledBuy!.settledBuyProfit!) > 0 ? "+" : ""} ${amountToInrFormat(context, double.parse(unsettledBuy!.settledBuyProfit!))}',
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
              Text('Unsettled stocks cost'),
              Text(amountToInrFormat(
                      context, double.parse(unsettledBuy!.unsettledCash!)) ??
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
              Text(amountToInrFormat(context,
                      double.parse(unsettledBuy!.averageUnsettledCost!)) ??
                  "N/A"),
            ],
          ),
          SizedBox(
            height: 7,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Current price '),
              Text(amountToInrFormat(context,
                      double.parse(unsettledBuy!.currentPrice ?? "0.0")) ??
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
                      _selectedAnalysisType!.itemId == 2
                          ? unsettledBuy != null
                              ? unsettledClosestBuyTableWidget()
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
                  _selectedAnalysisType!.itemId == 9 //2
                      ? unsettledBuy != null
                          ? unsettledClosestBuyTableWidget()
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
