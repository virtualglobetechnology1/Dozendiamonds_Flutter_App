import 'package:flutter/material.dart';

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

  @override
  Widget build(BuildContext context) {
    return
        // getAllExecutedTradeListResponse?.data?.length == 0 ||
        //         getAllExecutedTradeListResponse?.data == null
        getAllExecutedTradeListResponse?.data?.isEmpty ?? true
            ? Center(
                child: isError
                    ? const Text(
                        "No Data Available",
                        style: TextStyle(color: Colors.white),
                      )
                    : const CircularProgressIndicator(),
              )
            : ListView.separated(
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(
                        left: 20, bottom: 0, top: 5, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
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
                            if (getAllExecutedTradeListResponse
                                    ?.data?[index].tradeExePrice ==
                                {})
                              const Text("data")
                            else
                              Container(
                                margin: const EdgeInsets.only(
                                  left: 0,
                                  bottom: 5,
                                ),
                                child: Text(
                                  "LONG@ ₹${getAllExecutedTradeListResponse?.data?[index].tradeExePrice}",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              )
                          ],
                        ),
                        Text(
                          "${getAllExecutedTradeListResponse?.data?[index].tradeRupeeAway}\nRupee Away",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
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
