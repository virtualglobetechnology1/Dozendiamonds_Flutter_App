import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:provider/provider.dart';

import '../../AC_trades/models/total_position_trade_action_request.dart';
import '../../AC_trades/widgets/close_trade_dialog.dart';

import '../../AC_trades/widgets/reduceTrade_dialog.dart';
import '../../AC_trades/widgets/replicate_trade_review_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import '../../global/services/num_formatting.dart';
import '../../AC_trades/models/get_all_executed_trade_list_response.dart';
import '../services/trades_rest_api_service.dart';

class TradesTab extends StatefulWidget {
  final bool toggleReturnPrice;
  final String? selectedTicker;
  TradesTab({super.key, required this.toggleReturnPrice, this.selectedTicker});

  @override
  State<TradesTab> createState() => _TradesTabState();
}

class _TradesTabState extends State<TradesTab> {
  // GetUserActivityResponse? getUserActivityResponse;
  GetAllExecutedTradeListResponse? getAllExecutedTradeListResponse;
  bool isError = false;
  List<bool> tradeActionVisible = [];
  final _replicateTradeFormKey = GlobalKey<FormState>();

  final _tradeExecutPriceController = TextEditingController();
  final _tradeUnitController = TextEditingController();

  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    TradesRestApiService().getAllExecutedTradeList().then((res) {
      if (res?.status == true && res?.data != null) {
        if (res!.data!.isEmpty) {
          if (mounted) {
            setState(() {
              isError = true;
            });
          }
          return;
        }
      }
      setState(() {
        getAllExecutedTradeListResponse = res;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  String? formatUtcToLocal(String? utcTime) {
    DateTime unFormatedUtcTime =
        new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(utcTime!, true);
    DateTime formatedUtcTime = DateTime.parse(unFormatedUtcTime.toString());
    DateFormat outputFormat = DateFormat('dd/MM/yyyy hh:mm a');
    String localTime =
        outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
    return localTime;
  }

  Future<void> reduceTradeDialog(Data? tradeData) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return ReduceTradeDialog(
            tradeData: tradeData!,
          );
        });
  }

  Future<void> modifyTradeDialog(Data tradeData) async {
    Navigator.popUntil(context, (route) {
      print(route.settings.name);
      return true;
    });
    // return showDialog(
    //     barrierDismissible: false,
    //     context: context,
    //     builder: (context) {
    //       return ModifyTradeDialog(
    //         tradeData: tradeData,
    //       );
    //     });
  }

  Future<void> closeTradeDialog(Data? tradeData) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return CloseTradeDialog(
            tradeData: tradeData!,
          );
        });
  }

  Future<void> replicateTradeDialog(String? stockName, String? tradeExecPrice,
      int? tradeUnit, int? tradeId, String? stockCurrentPrice) {
    _tradeExecutPriceController.text = stockCurrentPrice!;
    _tradeUnitController.text = tradeUnit.toString();
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Replicate trade for $stockName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
            content: Form(
              key: _replicateTradeFormKey,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Are you sure you want to replicate trade ?'),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text("Trade execution price"),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _tradeExecutPriceController,
                            keyboardType: TextInputType.numberWithOptions(
                              decimal: true,
                              signed: false,
                            ),
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (String? value) {
                              RegExp regex = RegExp(r'(\..*){2,}');
                              if (value == null || value.isEmpty) {
                                return 'Please enter valid value';
                              } else if (regex.hasMatch(value)) {
                                return 'More than one "." not allowed';
                              } else if (RegExp(r'\.').hasMatch(value) &&
                                  !RegExp(r'\.\d+').hasMatch(value)) {
                                return "Please enter valid value";
                              } else if (RegExp(r'^0+$').hasMatch(value)) {
                                return "Please enter value greater than zero";
                              } else if (double.parse(value) >
                                  double.parse(stockCurrentPrice)) {
                                return "Trade replicate price should be less than or equal to current price";
                              } else {
                                return null;
                              }
                            },
                            decoration: textFormFieldDecoration(),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'^[0-9\.]+$')),
                              // FilteringTextInputFormatter.digitsOnly
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text("Trade unit"),
                        ),
                        Expanded(
                          child: TextFormField(
                            controller: _tradeUnitController,
                            decoration: textFormFieldDecoration(),
                            keyboardType: TextInputType.number,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            onChanged: (value) {
                              Future.delayed(Duration(milliseconds: 500), () {
                                _scrollController.animateTo(
                                    _scrollController.position.maxScrollExtent,
                                    duration: Duration(milliseconds: 200),
                                    curve: Curves.ease);
                              });
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter valid value';
                              } else if (RegExp(r'^0+$').hasMatch(value)) {
                                return "Please enter value greater than zero";
                              } else {
                                return null;
                              }
                            },
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
                        if (_replicateTradeFormKey.currentState!.validate()) {
                          TradesRestApiService()
                              .totalPositionTradeAction(
                            TotalPositionTradeActionRequest(
                                tradeId: tradeId,
                                tradeType: "replicate",
                                tradeOrderPrice:
                                    _tradeExecutPriceController.text,
                                tradeUnit:
                                    int.parse(_tradeUnitController.text)),
                          )
                              .then((value) {
                            if (value.status!) {
                              Navigator.pop(context);
                              showDialog(
                                context: context,
                                builder: ((context) {
                                  return ReplicateTradeReviewDialog(
                                    stockName: stockName,
                                    tradeUnit:
                                        int.parse(_tradeUnitController.text),
                                    tradeExecutionPrice: double.parse(
                                        _tradeExecutPriceController.text),
                                    tradeId: tradeId,
                                    totalPositionAfterAction:
                                        value.data!.totalUnit,
                                    stockCurrentPosition:
                                        value.data!.curntPositionUnit,
                                    stockCurrentPrice: stockCurrentPrice,
                                    balanceAfterReplicate: double.tryParse(
                                        value.data!.futureBalance!),
                                    currentBalance: double.tryParse(
                                        value.data!.curntBalance!),
                                  );
                                }),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${value.msg}"),
                                ),
                              );
                            }
                          });
                        }
                      },
                      child: Text('Proceed', style: TextStyle(fontSize: 16)),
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
                      child: Text('Cancel', style: TextStyle(fontSize: 16)),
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
  }

  InputDecoration textFormFieldDecoration() {
    return InputDecoration(
      errorMaxLines: 8,
      errorStyle: TextStyle(color: Colors.yellow, fontSize: 16),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.red,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.red,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.white,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return
        // getAllExecutedTradeListResponse?.data?.length == 0 ||
        //         getAllExecutedTradeListResponse?.data == null
        getAllExecutedTradeListResponse?.data?.isEmpty ?? true
            ? Center(
                child: isError
                    ? const Text(
                        "No open trade",
                      )
                    : const CircularProgressIndicator(),
              )
            : ListView.builder(
                itemBuilder: (context, index) {
                  if (tradeActionVisible.length <
                      getAllExecutedTradeListResponse!.data!.length) {
                    tradeActionVisible.add(false);
                  }

                  return widget.selectedTicker == null ||
                          getAllExecutedTradeListResponse
                                  ?.data?[index].tradeStockName ==
                              widget.selectedTicker
                      ? InkWell(
                          splashColor: Colors.transparent,
                          onTap: () {
                            setState(() {
                              tradeActionVisible[index] =
                                  !tradeActionVisible[index];
                              for (var i = 0;
                                  i < tradeActionVisible.length;
                                  i++) {
                                if (i != index) {
                                  tradeActionVisible[i] = false;
                                }
                              }
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(
                                left: 20, bottom: 0, top: 5, right: 20),
                            padding: const EdgeInsets.only(
                                left: 0, bottom: 10, top: 0, right: 0),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 1,
                                  color: Colors.white54,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${getAllExecutedTradeListResponse?.data?[index].tradeStockName} ${getAllExecutedTradeListResponse?.data?[index].tradeLadderName}: ${getAllExecutedTradeListResponse?.data?[index].tradeUnit} UNITS",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              //fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              // bottom: 5,
                                              top: 10,
                                            ),
                                            child: Text(
                                              "LONG@ ${numToCurrency(double.parse(getAllExecutedTradeListResponse?.data?[index].tradeExePrice ?? "0.0"))}",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.normal,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              // bottom: 5,
                                            ),
                                            child: Text(
                                              "Buy cost: ${numToCurrency(double.parse(getAllExecutedTradeListResponse!.data![index].tradeExePrice!) * (getAllExecutedTradeListResponse?.data?[index].tradeUnit ?? 0.0))}",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.normal,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              // bottom: 5,
                                            ),
                                            child: Text(
                                              "Profit from trade: N/A",
                                              style: const TextStyle(
                                                fontWeight: FontWeight.normal,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              // bottom: 5,
                                            ),
                                            child: Text(
                                              'Ticket# : ${getAllExecutedTradeListResponse?.data?[index].tradeTicketNum}',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                              softWrap: true,
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              // bottom: 5,
                                            ),
                                            child: Text(
                                              'Trade exe. time: ${formatUtcToLocal(getAllExecutedTradeListResponse?.data?[index].createdAt)}',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                              softWrap: true,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Column(
                                        children: [
                                          widget.toggleReturnPrice
                                              ? FittedBox(
                                                  child: RichText(
                                                    textAlign: TextAlign.end,
                                                    text: TextSpan(
                                                        text:
                                                            "${getAllExecutedTradeListResponse?.data?[index].tradeRupeeAway}",
                                                        style: TextStyle(
                                                          color: double.parse(getAllExecutedTradeListResponse!
                                                                      .data![
                                                                          index]
                                                                      .tradeRupeeAway!) ==
                                                                  0
                                                              ? Colors.white
                                                              : double.parse(getAllExecutedTradeListResponse!
                                                                          .data![
                                                                              index]
                                                                          .tradeRupeeAway!) <
                                                                      0
                                                                  ? Colors.red
                                                                  : Colors
                                                                      .green,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                        children: [
                                                          TextSpan(
                                                              text:
                                                                  "\nPrice above",
                                                              style:
                                                                  TextStyle())
                                                        ]),
                                                  ),
                                                )
                                              : FittedBox(
                                                  child:
                                                      Consumer<ThemeProvider>(
                                                          builder: (context,
                                                              value, child) {
                                                    return RichText(
                                                      textAlign: TextAlign.end,
                                                      text: TextSpan(
                                                          text:
                                                              "${numToCurrency(double.parse(getAllExecutedTradeListResponse!.data![index].tradeRupeeAway ?? "0.0") * (getAllExecutedTradeListResponse!.data![index].tradeUnit ?? 0))}",
// <<<<<<< HEAD

                                                          // "${(double.parse(getAllExecutedTradeListResponse!.data![index].tradeRupeeAway!) * (getAllExecutedTradeListResponse!.data![index].tradeUnit!).toDouble()).toStringAsFixed(2)}",

// >>>>>>> main
                                                          style: TextStyle(
                                                            color: double.parse(getAllExecutedTradeListResponse!
                                                                        .data![
                                                                            index]
                                                                        .tradeRupeeAway!) ==
                                                                    0
                                                                ? value
                                                                        .defaultTheme
                                                                    ? Colors
                                                                        .black
                                                                    : Colors
                                                                        .white
                                                                : double.parse(getAllExecutedTradeListResponse!
                                                                            .data![
                                                                                index]
                                                                            .tradeRupeeAway!) <
                                                                        0
                                                                    ? Colors.red
                                                                    : Colors
                                                                        .green,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                          children: [
                                                            TextSpan(
                                                              text:
                                                                  "\nTrade return",
                                                              style: TextStyle(
                                                                  color: value.defaultTheme
                                                                      ? Colors
                                                                          .black
                                                                      : Colors
                                                                          .white),
                                                            )
                                                          ]),
                                                    );
                                                  }),
                                                ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                              left: 0,
                                              bottom: 5,
                                              top: 10,
                                            ),
                                            child: FittedBox(
                                              child: Text(
                                                "${numToCurrency(double.parse(getAllExecutedTradeListResponse?.data?[index].stockCurrentPrice ?? "0.0"))}\nCurrent price",
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                                textAlign: TextAlign.end,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                // SizedBox(
                                //   height: 5,
                                // ),
                                Visibility(
                                  visible: tradeActionVisible[index],
                                  child: Row(
                                    children: [
                                      // Expanded(
                                      //   child: OutlinedButton(
                                      //       style: OutlinedButton.styleFrom(
                                      //           padding: EdgeInsets.zero,
                                      //           side: BorderSide(color: Colors.blue)),
                                      //       onPressed: () {
                                      //         setState(() {
                                      //           tradeActionVisible[index] = false;
                                      //         });
                                      //         modifyTradeDialog(
                                      //             getAllExecutedTradeListResponse!
                                      //                 .data![index]);
                                      //       },
                                      //       child: Text('Modify')),
                                      // ),
                                      // SizedBox(
                                      //   width: 10,
                                      // ),
                                      // Expanded(
                                      //   child: ElevatedButton(
                                      //       style: ElevatedButton.styleFrom(
                                      //           padding: EdgeInsets.zero,
                                      //           backgroundColor: Colors.blue),
                                      //       onPressed: () {
                                      //         setState(() {
                                      //           tradeActionVisible[index] = false;
                                      //           reduceTradeDialog(
                                      //               getAllExecutedTradeListResponse!
                                      //                   .data![index]);
                                      //         });
                                      //       },
                                      //       child: Text(
                                      //         'Reduce',
                                      //       )),
                                      // ),
                                      // SizedBox(
                                      //   width: 10,
                                      // ),
                                      // Expanded(
                                      //   child: ElevatedButton(
                                      //       style: ElevatedButton.styleFrom(
                                      //         padding: EdgeInsets.zero,
                                      //         backgroundColor: Colors.red,
                                      //       ),
                                      //       onPressed: () {
                                      //         setState(() {
                                      //           tradeActionVisible[index] = false;
                                      //         });
                                      //         // Navigator.pop(context);
                                      //         closeTradeDialog(
                                      //             getAllExecutedTradeListResponse!
                                      //                 .data![index]);
                                      //       },
                                      //       child: Text(
                                      //         'Close',
                                      //       )),
                                      // ),
                                      // SizedBox(
                                      //   width: 10,
                                      // ),
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            backgroundColor:
                                                Colors.orangeAccent,
                                          ),
                                          onPressed: () {
                                            // setState(() {
                                            //   tradeActionVisible[index] = false;
                                            // });

                                            // replicateTradeDialog(
                                            //     getAllExecutedTradeListResponse
                                            //         ?.data![index]
                                            //         .tradeStockName,
                                            //     getAllExecutedTradeListResponse
                                            //         ?.data?[index]
                                            //         .tradeExePrice,
                                            //     getAllExecutedTradeListResponse
                                            //         ?.data?[index].tradeUnit,
                                            //     getAllExecutedTradeListResponse
                                            //         ?.data?[index].tradeId,
                                            //     getAllExecutedTradeListResponse
                                            //         ?.data?[index]
                                            //         .stockCurrentPrice);
                                            Fluttertoast.showToast(
                                                msg:
                                                    "This feature will unlock soon");
                                          },
                                          child: Text(
                                            'Replicate',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : Container();

                  //  ListTile(
                  //   title: Text(
                  //     "${getUserNewActivityResponse?.data?[index].actMessageTitle}",
                  //     style: const TextStyle(
                  //       color: Colors.white,
                  //     ),
                  //   ),
                  //   subtitle: Padding(
                  //     padding: const EdgeInsets.only(top: 8.0),
                  //     child: Text(
                  //       "${getUserNewActivityResponse?.data?[index].actMessageSubtitle} ${DateFormat().format(DateTime.parse("${getUserNewActivityResponse?.data?[index].createdAt}"))}",
                  //       style: const TextStyle(
                  //         color: Colors.white54,
                  //       ),
                  //     ),
                  //   ),
                  // );
                },
                // separatorBuilder: (context, index) {
                //   return const Divider(
                //     height: 0,
                //     thickness: 1,
                //     color: Colors.white54,
                //     indent: 15,
                //     endIndent: 15,
                //   );
                // },
                itemCount: getAllExecutedTradeListResponse?.data?.length ?? 0,
              );
  }
}
