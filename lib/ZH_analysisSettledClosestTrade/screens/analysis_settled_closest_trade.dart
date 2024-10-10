import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZH_analysis/models/analysis_type.dart';
import '../../ZH_analysis/models/sort_toggle_button.dart';
import '../../global/services/num_formatting.dart';
import '../models/settled_closest_trade_table_request.dart';
import '../models/settled_closest_trade_table_response.dart'
    as settledTradeModel;
import '../services/analysis_settled_closest_trade_rest_api_service.dart';
import '../widgets/settled_closest_trade_csv_dialog.dart';

class AnalysisSettledClosestTrade extends StatefulWidget {
  final AnalysisType userSelectedAnalysis;
  final String userSelectedStock;
  const AnalysisSettledClosestTrade(
      {super.key,
      required this.userSelectedAnalysis,
      required this.userSelectedStock});

  @override
  State<AnalysisSettledClosestTrade> createState() =>
      _AnalysisSettledClosestTradeState();
}

class _AnalysisSettledClosestTradeState
    extends State<AnalysisSettledClosestTrade> {
  settledTradeModel.SettledClosestTradeTableResponse? settledTrade;
  AnalysisType? _selectedAnalysisType;
  String? _selectedStock;
  String? warningMessage = "";

  List<SortToggleButton> settledTradeTableTitle = [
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
    getSettledClosestTradeData();
    // getSelectedStockList();
  }

  _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Widget settledTradeWidget() {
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
                    ...settledTrade!.data!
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
                                      child: double.parse(tableData.profit!) >=
                                              0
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
                '+ ${amountToInrFormat(context, double.parse(settledTrade!.totalProfit!))}',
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

  Future<void> getSettledClosestTradeData() async {
    AnalysisSettledClosestTradeRestApiService()
        .settledClosestTradeTable(
            SettledClosestTradeTableRequest(stockName: _selectedStock), false)
        .then((value) {
      if (value!.data!.isNotEmpty) {
        settledTrade = value;
      } else {
        warningMessage = "No records available";
      }
      _updateState();
    }).catchError((err) {
      print("getSettledClosestTradeData error as $err");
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
                      _selectedAnalysisType!.itemId == 3
                          ? settledTrade != null
                              ? settledTradeWidget()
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
                  _selectedAnalysisType!.itemId == 10 //3
                      ? settledTrade != null
                          ? settledTradeWidget()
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
              isForPop:
                  true, //these leadingAction button is not working, I have tired making it work, but it isn't.
            )
          ],
        ),
      ),
    );
  }
}
