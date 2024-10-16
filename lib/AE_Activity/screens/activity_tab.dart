import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../global/widgets/custom_container.dart';
import '../models/get_new_user_activity_response.dart';

class ActivityTab extends StatefulWidget {
  const ActivityTab({super.key});

  @override
  State<ActivityTab> createState() => _ActivityTabState();
}

class _ActivityTabState extends State<ActivityTab> {
  // GetUserActivityResponse? getUserActivityResponse;
  GetNewUserActivityResponse? getUserNewActivityResponse;
  ActivityProvider? _activityProvider;
  bool isError = false;

  @override
  void initState() {
    super.initState();
    _activityProvider = Provider.of(context, listen: false);
    callInitialApi();
  }

  Future<void> callInitialApi() async {
    try {
      await _activityProvider!.fetchActivities();
    } on HttpApiException catch (err) {
      print(err);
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

  Widget activityUI(Data activity, int indexTemp) {
    int index = indexTemp + 1;
    String createdAt = activity.createdAt ?? "";
    String? formattedDateTime = formatUtcToLocal(createdAt);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (activity.actType == "Create Ladder") ...[
              Row(
                children: [
                  // Text("$index"),
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          " ${activity.actMessageTitle?.trim()}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Target Price: ${activity.actMessageSubtitle?.targetPrice} \nInitial Purchase Price: ${activity.actMessageSubtitle?.initialPurchasePrice} \nMinimum Purchase Price: ${activity.actMessageSubtitle?.minimumPrice} \nStep Size: ${activity.actMessageSubtitle?.stepSize}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200],
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Created at: $formattedDateTime".trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Delete Ladder") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle?.trim()}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Deleted At: ${formattedDateTime?.trim()}".trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Ladder Active") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(
                    width: 5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Target Price: ${activity.actMessageSubtitle?.targetPrice}\nMinimum Purchase Price: ${activity.actMessageSubtitle?.minimumPrice}\nStep Size: ${activity.actMessageSubtitle?.stepSize}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Ladder activated at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Ladder Inactive") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Target Price: ${activity.actMessageSubtitle?.targetPrice} \nMinimum Purchase Price: ${activity.actMessageSubtitle?.minimumPrice} \nStep Size: ${activity.actMessageSubtitle?.stepSize}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Ladder inactivated at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Execute") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Buy trade executed".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}\nTrade Execution Price: ${activity.actMessageSubtitle?.tradeExePrice} \nBuy Quantity: ${activity.actMessageSubtitle?.buyQuantity}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Trading Started At: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "sellAllTrade") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Position closed".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}\nClosing Price: ${activity.actMessageSubtitle?.currentPrice} \nTotal Quantity: ${activity.actMessageSubtitle?.totalQuantity}\nTotal Return: ${activity.actMessageSubtitle?.totalReturn}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Ladder Closed At: ${formattedDateTime!.trim()}".trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "closedOrder") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Orders closed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Open Order") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Buy/Sell Price:"
                                      .trim(),
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.yellow[200]
                                  ),
                                ),

                                Text(
                                  "${activity.actMessageSubtitle?.buyEntry}/${activity.actMessageSubtitle?.sellEntry}"
                                      .trim(),
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.yellow[200]
                                  ),
                                )
                              ],
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Buy/Sell Quantity:"
                                      .trim(),
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.yellow[200]
                                  ),
                                ),

                                Text(
                                  "${activity.actMessageSubtitle?.newBuyEntry}/${activity.actMessageSubtitle?.sellQuantity ?? "0"}"
                                      .trim(),
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.yellow[200]
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 5),
                      // Container(
                      //   width: MediaQuery.of(context).size.width * 0.8,
                      //   child:
                      //       Provider.of<TradeMainProvider>(context, listen: false)
                      //                   .tradingOptions ==
                      //               TradingOptions
                      //                   .simulationTradingWithSimulatedPrices
                      //           ? Text(
                      //               "Simulated Price: ${activity.actMessageSubtitle?.currentPrice} \nSell Entry: ${activity.actMessageSubtitle?.sellEntry}\nBuy Entry: ${activity.actMessageSubtitle?.buyEntry}"
                      //                   .trim(),
                      //               style: TextStyle(
                      //                 fontSize: 16,
                      //                 fontWeight: FontWeight.normal,
                      //                   color: Colors.yellow[200]
                      //               ),
                      //             )
                      //           : Text(
                      //               "Current Price: ${activity.actMessageSubtitle?.currentPrice} \nSell Entry: ${activity.actMessageSubtitle?.sellEntry}\nBuy Entry: ${activity.actMessageSubtitle?.buyEntry}"
                      //                   .trim(),
                      //               style: TextStyle(
                      //                 fontSize: 16,
                      //                 fontWeight: FontWeight.normal,
                      //                   color: Colors.yellow[200]
                      //               ),
                      //             ),
                      // ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Open order placed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "BUY Trade Execute") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Trade Execution Price: ${activity.actMessageSubtitle?.tradeExePrice}\nBuy Quantity: ${activity.actMessageSubtitle?.buyQuantity}\nTicket# : ${activity.actMessageSubtitle?.ticketNumber}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Buy order executed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "buyOrderClosed") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Buy order closed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "sellOrderClosed") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell order closed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "replicateOrder") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Open order placed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "reduceLimitOrder") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell order placed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "reduceMarketOrderSold") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Quantity sold: ${activity.actMessageSubtitle!.totalQuantity} units"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell execution price: ${activity.actMessageSubtitle!.currentPrice}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Ticket# : ${activity.actMessageSubtitle!.ticketNumber}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell order executed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "SELL Trade Execute") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Trade Execution Price: ${activity.actMessageSubtitle?.tradeExePrice}\nSell Qty: ${activity.actMessageSubtitle?.sellQuantity}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: RichText(
                          text: TextSpan(
                            text: "Profit on close order: ".trim(),
                            // text: "Profit: ".trim(),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: Colors.yellow[200]
                            ),
                            children: [
                              TextSpan(
                                text: "+${activity.actMessageSubtitle?.profit}",
                                style: TextStyle(
                                  color: Colors.yellow[200]
                                    // Customize profit style here if needed
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Ticket# : ${activity.actMessageSubtitle?.ticketNumber}"
                              .trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell order executed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "Buy Trade") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Trade Execution Price: ${activity.actMessageSubtitle?.tradeExePrice}\nSell Qty: ${activity.actMessageSubtitle?.buyQuantity}\nTicket#: ${activity.actMessageSubtitle?.ticketNumber}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Buy trade closed at: ${formatUtcToLocal(activity.createdAt)}"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                              color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ],
              )
            ],
            if (activity.actType == "newLimitOrder") ...[
              Row(
                children: [
                  CustomContainer(
                    margin: EdgeInsets.zero,
                    padding: 0,
                    paddingEdge: EdgeInsets.zero,
                    borderColor: Colors.white,
                    borderWidth: 0,
                    borderRadius: 50,
                    backgroundColor: Colors.white,
                    height: 15,
                    width: 15,
                    child: Center(
                      child: Text(
                        "$index",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                  // Text("$index"),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "${activity.actMessageTitle}".trim(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.green
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Sell Entry Generated: ${activity.actMessageSubtitle?.newSellEntry}\nSell Qty: ${activity.actMessageSubtitle?.newSellQty}\n"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.yellow[200]
                          ),
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        child: Text(
                          "Buy Entry Generated: ${activity.actMessageSubtitle?.newBuyEntry}\nBuy Qty: ${activity.actMessageSubtitle?.newBuyQty}\n"
                              .trim(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                             color: Colors.indigo[200]
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ],
              )
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ActivityProvider>(builder: (_, state, __) {
      return state.isLoading
          ? Center(child: Text("N/A"))
          : state.activities!.data!.isEmpty
              ? Center(
                  child: Text(
                    "No activities",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.separated(
                  itemBuilder: (context, index) {
                    return activityUI(state.activities!.data![index], index);
                  },
                  separatorBuilder: (context, index) {
                    return Consumer<ThemeProvider>(
                        builder: (context, value, child) {
                      return Divider(
                        height: 0,
                        thickness: 1,
                        color:
                            value.defaultTheme ? Colors.black : Colors.white54,
                        indent: 15,
                        endIndent: 15,
                      );
                    });
                  },
                  itemCount: state.activities!.data!.length,
                );
    });
  }
}
