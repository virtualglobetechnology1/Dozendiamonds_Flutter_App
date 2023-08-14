import 'package:dozen_diamond/screens/new_screens/modify_orders.dart';
import 'package:dozen_diamond/screens/new_screens/replicate_trade.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../Provider/api_data_provider.dart';
import '../../models/api_models/get_all_executed_trade_list_response.dart';

class TradesTab extends StatefulWidget {
  const TradesTab({super.key});

  @override
  State<TradesTab> createState() => _TradesTabState();
}

class _TradesTabState extends State<TradesTab> {
  // GetUserActivityResponse? getUserActivityResponse;
  GetAllExecutedTradeListResponse? getAllExecutedTradeListResponse;
  bool isError = false;
  List<bool> tradeActionVisible = [];
  @override
  void initState() {
    super.initState();
    ApiDataProvider().getAllExecutedTradeList().then((res) {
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
    DateFormat outputFormat = DateFormat('dd/MM/yyyy hh:mm:ss a');
    String localTime =
        outputFormat.format(formatedUtcTime.toLocal()); // UTC to local time
    return localTime;
  }

  Future<void> reduceTradeDialog() {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              "Reduce Trade",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Enter the number of units to reduce"),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ],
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
                        Navigator.pop(context);
                      },
                      child: Text('Submit'),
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
                      child: Text('Cancel'),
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

  Future<void> modifyTradeDialog() {
    print("git test");
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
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

  Future<void> closeTradeDialog() {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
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

  Future<void> replicateTradeDialog(
      String? stockName, String? tradeExecPrice, int? tradeUnit) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Replicate trade for $stockName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.deepPurpleAccent,
                fontWeight: FontWeight.w500,
              ),
            ),
            content: Text(
                'Are you sure you want to replicate trade ? \n Trade execution price: $tradeExecPrice \n Trade unit: $tradeUnit'),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return ReplicateTrade();
                        }));
                      },
                      child: Text('Proceed'),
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
                      child: Text('Cancel'),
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
                        style: TextStyle(color: Colors.white),
                      )
                    : const CircularProgressIndicator(),
              )
            : ListView.separated(
                itemBuilder: (context, index) {
                  tradeActionVisible.add(false);
                  return InkWell(
                    splashColor: Colors.transparent,
                    onTap: () {
                      setState(() {
                        tradeActionVisible[index] = !tradeActionVisible[index];
                        for (var i = 0; i < tradeActionVisible.length; i++) {
                          if (i != index) {
                            tradeActionVisible[i] = false;
                          }
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(
                          left: 20, bottom: 0, top: 5, right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "BSE: ${getAllExecutedTradeListResponse?.data?[index].tradeStockName}: ${getAllExecutedTradeListResponse?.data?[index].tradeUnit} UNITS",
                                      style: const TextStyle(
                                        fontSize: 20,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                        left: 0,
                                        bottom: 5,
                                      ),
                                      child: Text(
                                        "LONG@ ${getAllExecutedTradeListResponse?.data?[index].tradeExePrice}",
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Colors.white,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                        left: 0,
                                        bottom: 5,
                                      ),
                                      child: Text(
                                        "Current price: ${getAllExecutedTradeListResponse?.data?[index].stockCurrentPrice}",
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Colors.white,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                        left: 0,
                                        bottom: 5,
                                      ),
                                      child: Text(
                                        'Ticket number:${getAllExecutedTradeListResponse?.data?[index].tradeTicketNum}',
                                        softWrap: true,
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(
                                        left: 0,
                                        bottom: 5,
                                      ),
                                      child: Text(
                                        'Trade execution time: ${formatUtcToLocal(getAllExecutedTradeListResponse?.data?[index].createdAt)}',
                                        softWrap: true,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Expanded(
                                  flex: 1,
                                  child: RichText(
                                    textAlign: TextAlign.end,
                                    text: TextSpan(
                                        text:
                                            "${getAllExecutedTradeListResponse?.data?[index].tradeRupeeAway}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: double.parse(
                                                      getAllExecutedTradeListResponse!
                                                          .data![index]
                                                          .tradeRupeeAway!) ==
                                                  0
                                              ? Colors.white
                                              : double.parse(
                                                          getAllExecutedTradeListResponse!
                                                              .data![index]
                                                              .tradeRupeeAway!) <
                                                      0
                                                  ? Colors.red
                                                  : Colors.green,
                                          fontWeight: FontWeight.normal,
                                        ),
                                        children: [
                                          TextSpan(
                                              text: "\nRupee Away",
                                              style: TextStyle(
                                                  color: Colors.white))
                                        ]),
                                  )),
                            ],
                          ),
                          // SizedBox(
                          //   height: 5,
                          // ),
                          ToggleSwitch(
                            borderColor: [Colors.black],
                            activeBgColor: [Colors.blue],
                            // inactiveBgColor: Colors.white,
                            // inactiveFgColor: Colors.black,
                            minWidth: 100,
                            multiLineText: true,
                            initialLabelIndex: 0,
                            totalSwitches: 2,
                            labels: ['Rupee away', 'Trade return'],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Visibility(
                            visible: tradeActionVisible[index],
                            child: Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                      style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          side: BorderSide(color: Colors.blue)),
                                      onPressed: () {
                                        setState(() {
                                          tradeActionVisible[index] = false;
                                        });
                                      },
                                      child: Text('Modify')),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          backgroundColor: Colors.blue),
                                      onPressed: () {
                                        setState(() {
                                          tradeActionVisible[index] = false;
                                          reduceTradeDialog();
                                        });
                                      },
                                      child: Text('Reduce')),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        backgroundColor: Colors.red,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          tradeActionVisible[index] = false;
                                        });
                                      },
                                      child: Text('Close')),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                    child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                            padding: EdgeInsets.zero,
                                            backgroundColor: Colors.deepPurple),
                                        onPressed: () {
                                          setState(() {
                                            tradeActionVisible[index] = false;
                                          });
                                          replicateTradeDialog(
                                              getAllExecutedTradeListResponse
                                                  ?.data![index].tradeStockName,
                                              getAllExecutedTradeListResponse
                                                  ?.data?[index].tradeExePrice,
                                              getAllExecutedTradeListResponse
                                                  ?.data?[index].tradeUnit);
                                        },
                                        child: Text('Replicate'))),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                        ],
                      ),
                    ),
                  );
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
                separatorBuilder: (context, index) {
                  return const Divider(
                    height: 0,
                    thickness: 1,
                    color: Colors.white54,
                    indent: 15,
                    endIndent: 15,
                  );
                },
                itemCount: getAllExecutedTradeListResponse?.data?.length ?? 0,
              );
  }
}
