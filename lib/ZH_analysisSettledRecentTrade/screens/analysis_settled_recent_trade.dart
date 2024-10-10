import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import '../../ZH_analysis/models/sort_toggle_button.dart';
import '../../global/services/num_formatting.dart';
import '../models/settled_recent_trade_table_request.dart';
import '../models/settled_recent_trade_table_response.dart'
    as settledTradeModel;
import '../services/analysis_settled_recent_trade_rest_api_service.dart';
import '../widgets/settled_recent_trade_csv_dialog.dart';

class AnalysisSettledRecentTrade extends StatefulWidget {
  final AnalysisType userSelectedAnalysis;
  final String userSelectedStock;
  const AnalysisSettledRecentTrade(
      {super.key,
      required this.userSelectedAnalysis,
      required this.userSelectedStock});

  @override
  State<AnalysisSettledRecentTrade> createState() =>
      _AnalysisSettledRecentTradeState();
}

class _AnalysisSettledRecentTradeState
    extends State<AnalysisSettledRecentTrade> {
  AnalysisType? _selectedAnalysisType;
  String? _selectedStock;
  String? warningMessage = "";
  settledTradeModel.SettledRecentTradeTableResponse? settledTradeRecent;
  List<SortToggleButton> settledTradeRecentTableTitle = [
    SortToggleButton(0, 'Purchase pr', true, true),
    SortToggleButton(1, 'Sell pr', false, false),
    SortToggleButton(2, '#Shares', false, false),
    SortToggleButton(3, 'Profit', false, false),
    SortToggleButton(4, 'Date', false, false),
  ];
  @override
  void initState() {
    super.initState();
    _selectedAnalysisType = widget.userSelectedAnalysis;
    _selectedStock = widget.userSelectedStock;
    getSettledTradeRecentData();
    // getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getSettledTradeRecentData() async {
    AnalysisSettledRecentTradeRestApiService()
        .settledRecentTradeTable(
            SettledRecentTradeTableRequest(stockName: _selectedStock), true)
        .then((value) {
      if (value!.data!.isNotEmpty) {
        settledTradeRecent = value;
      } else {
        settledTradeRecent = null;
        warningMessage = "No records available";
      }
      _updateState();
    }).catchError((err) {
      print("Error from getSettledTradeRecentData $err");
    });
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
                      return SettledRecentTradeCsvDialog(
                        stockName: _selectedStock,
                      );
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
            height: MediaQuery.of(context).size.height * 0.425,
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
                                        amountToInrFormat(
                                                context,
                                                double.parse(tableData
                                                    .purchasePrice!)) ??
                                            "N/A",
                                        textAlign: TextAlign.center,
                                      )),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 5),
                                      child: Text(
                                        amountToInrFormat(
                                                context,
                                                double.parse(
                                                    tableData.salePrice!)) ??
                                            "N/A",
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
                                              amountToInrFormat(
                                                      context,
                                                      double.parse(
                                                          tableData.profit!)) ??
                                                  "N/A",
                                              textAlign: TextAlign.center,
                                            )
                                          : Text(
                                              "{ ${amountToInrFormat(context, double.parse(tableData.profit!))} }",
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
                '+ ${amountToInrFormat(context, double.parse(settledTradeRecent!.totalProfit!))}',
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
                      _selectedAnalysisType!.itemId == 5
                          ? settledTradeRecent != null
                              ? settledTradeRecentWidget()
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
                  SizedBox(
                    height: 10,
                  ),
                  _selectedAnalysisType!.itemId == 12 //5
                      ? settledTradeRecent != null
                          ? settledTradeRecentWidget()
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
              isForPop: true,
              widthOfWidget: screenWidth,
            ),
          ],
        ),
      ),
    );
  }
}
