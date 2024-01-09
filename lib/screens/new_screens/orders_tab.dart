import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/functions/num_formatting.dart';
import 'package:dozen_diamond/models/api_models/close_order_request.dart';
import 'package:dozen_diamond/models/api_models/get_all_stock_order_list_reponse.dart';
import 'package:dozen_diamond/screens/new_screens/modify_orders.dart';
import 'package:dozen_diamond/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class OrdersTab extends StatefulWidget {
  final String? selectedTicker;
  const OrdersTab({super.key, this.selectedTicker});

  @override
  State<OrdersTab> createState() => _OrdersTabState();
}

class _OrdersTabState extends State<OrdersTab> {
  List<bool> orderActionVisible = [];
  bool isError = false;
  GetAllStockOrderListResponse? getAllStockOrderListResponse;

  @override
  void initState() {
    super.initState();
    getAll();
  }

  void getAll() async {
    await ApiDataProvider().getAllStockOrderList().then((res) {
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
      getAllStockOrderListResponse = res;
      setState(() {});
    });
  }

  Future<void> modifyOrderDialog(String? stockName, String? orderType1,
      int? quantity, String? entryPrice) {
    String orderType = orderType1 == 'BUY' ? 'Buy' : 'Sell';
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Modify order for $stockName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
            content: Text(
                'Are you sure you want to modify open $orderType order ? \n Quantity: $quantity units \n $orderType entry: ${numToCurrency(double.parse(entryPrice!))} '),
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
                          await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ModifyOrdersPage()));
                        },
                        child: Text('Proceed')),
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
                          side: BorderSide(
                        color: Colors.blue,
                      )),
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

  Future<void> closeOrderDialog(String? stockName, String? orderType1,
      int? quantity, String? entryPrice, CloseOrderRequest? closeOrderReq) {
    String orderType = orderType1 == 'BUY' ? 'Buy' : 'Sell';
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Cancel order for $stockName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
            content: Text(
                'Are you sure you want to close $orderType open order ? \nQuantity: $quantity units \n$orderType entry: ${numToComma(double.parse(entryPrice!))}'),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await ApiDataProvider()
                            .closeOrder(closeOrderReq!)
                            .then((res) {
                          if (res.status!) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: Text(
                                      "$stockName ${orderType.toLowerCase()} order closed successfully!")));
                            }
                          }
                          Navigator.pop(context);
                        });
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => BottomNavigationbar(
                            enableBackButton: false,
                            enableMenuButton: true,
                            switchIndex: 3,
                            goToIndex: 2,
                          ),
                        ));
                      },
                      child: Text('Cancel order'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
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
                          side: BorderSide(
                        color: Colors.blue,
                      )),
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

  Widget orderUI(int index) {
    return InkWell(
      onTap: () {
        setState(() {
          orderActionVisible[index] = !orderActionVisible[index];
          for (var i = 0; i < orderActionVisible.length; i++) {
            if (i != index) {
              orderActionVisible[i] = false;
            }
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.only(left: 0, right: 0, bottom: 10, top: 0),
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 5),
        decoration: BoxDecoration(
            border: Border(
          bottom: BorderSide(
            width: 1,
            color: Colors.white54,
          ),
        )),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (getAllStockOrderListResponse
                                  ?.data?[index].orderType ==
                              "BUY")
                            Text(
                              "${getAllStockOrderListResponse?.data?[index].opoBuyStockName?.trim()} ${getAllStockOrderListResponse?.data?[index].opoBuyLadderName?.trim()} : ${getAllStockOrderListResponse?.data?[index].opoBuyUnit}UNITS",
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          if (getAllStockOrderListResponse
                                  ?.data?[index].orderType ==
                              "SELL")
                            Text(
                              "${getAllStockOrderListResponse?.data?[index].opoSellStockName?.trim()} ${getAllStockOrderListResponse?.data?[index].opoSellLadName?.trim()} : ${getAllStockOrderListResponse?.data?[index].opoSellUnit}UNITS",
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            getAllStockOrderListResponse
                                        ?.data?[index].orderType ==
                                    "BUY"
                                ? "Buy Entry@ : ${numToCurrency(double.parse((getAllStockOrderListResponse?.data?[index].opoBuyEntry)!))}"
                                : "Sell Entry@ : ${numToCurrency(double.parse((getAllStockOrderListResponse?.data?[index].opoSellEntry)!))}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.normal,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          if (getAllStockOrderListResponse
                                  ?.data?[index].orderType ==
                              "BUY")
                            Text(
// <<<<<<< main
//                               "Order cost: ${getAllStockOrderListResponse?.data?[index].opoCashGainAfterOrder}\nProfit after order: N/A\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoBuyTicketNum}",
// =======
//                               "Order cost: ${numToCurrency(double.parse(((getAllStockOrderListResponse?.data?[index].opoBuyOrderCost))!))}\nProfit after order: N/A\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoBuyTicketNum}",
// >>>>>>> Saif
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            )
                          else
                            Text(
// <<<<<<< main
//                               "Order return: ${getAllStockOrderListResponse?.data?[index].opoCashGainAfterOrder}\nProfit after order: ${getAllStockOrderListResponse?.data?[index].opoSellRemainingCash}\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoSellTicketNum}",
// =======
//                               "Order return: ${numToCurrency(double.parse((getAllStockOrderListResponse?.data?[index].opoSellOrderReturn)!))}\nProfit after order: ${numToCurrency(double.parse((getAllStockOrderListResponse?.data?[index].opoSellRemainingCash)!))}\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoSellTicketNum}",
// >>>>>>> Saif
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            )
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(
                      left: 0,
                      bottom: 5,
                      top: 10,
                    ),
                    child: Text(
                      "0.0\nCurrent price",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                )
              ],
            ),
            Visibility(
              visible: orderActionVisible[index],
              child: Row(
                children: [
                  Expanded(
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                          ),
                          onPressed: () {
                            // setState(() {
                            //   orderActionVisible[index] = false;
                            // });
                            Fluttertoast.showToast(
                                msg: "This feature will unlock soon!");
                            // int? quantity;
                            // String? stockName;
                            // String? entryPrice;

                            // if (getAllStockOrderListResponse
                            //         ?.data?[index].orderType ==
                            //     'BUY') {
                            //   quantity = getAllStockOrderListResponse!
                            //       .data![index].opoDefBuyQty;
                            //   stockName = getAllStockOrderListResponse!
                            //       .data![index].opoBuyStockName;
                            //   entryPrice = getAllStockOrderListResponse
                            //       ?.data?[index].opoBuyEntry;
                            // } else {
                            //   quantity = getAllStockOrderListResponse
                            //       ?.data?[index].opoDefSellQty;
                            //   stockName = getAllStockOrderListResponse
                            //       ?.data?[index].opoSellStockName;
                            //   entryPrice = getAllStockOrderListResponse
                            //       ?.data?[index].opoSellEntry;
                            // }
                            // modifyOrderDialog(
                            //     stockName,
                            //     getAllStockOrderListResponse
                            //         ?.data?[index].orderType,
                            //     quantity,
                            //     entryPrice);
                          },
                          child: Text(
                            'Modify',
                            style: TextStyle(color: Colors.white),
                          ))),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                          ),
                          onPressed: () {
                            Fluttertoast.showToast(
                                msg: "This feature will unlock soon!");
                          },
                          child: Text(
                            getAllStockOrderListResponse
                                        ?.data?[index].orderType ==
                                    'BUY'
                                ? 'Partial buy'
                                : 'Partial sell',
                            style: TextStyle(color: Colors.white),
                          ))),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          setState(() {
                            orderActionVisible[index] = false;
                          });

                          int? quantity;
                          String? stockName;
                          String? entryPrice;
                          CloseOrderRequest? closeOrderReq;
                          if (getAllStockOrderListResponse
                                  ?.data?[index].orderType ==
                              'BUY') {
                            quantity = getAllStockOrderListResponse!
                                .data![index].opoDefBuyQty;
                            stockName = getAllStockOrderListResponse!
                                .data![index].opoBuyStockName;
                            entryPrice = getAllStockOrderListResponse
                                ?.data?[index].opoBuyEntry;
                            closeOrderReq = CloseOrderRequest(
                                orderId: getAllStockOrderListResponse
                                    ?.data?[index].opoBuyId
                                    .toString(),
                                orderType: 'BUY');
                          } else {
                            quantity = getAllStockOrderListResponse
                                ?.data?[index].opoDefSellQty;
                            stockName = getAllStockOrderListResponse
                                ?.data?[index].opoSellStockName;
                            entryPrice = getAllStockOrderListResponse
                                ?.data?[index].opoSellEntry;
                            closeOrderReq = CloseOrderRequest(
                                orderId: getAllStockOrderListResponse
                                    ?.data?[index].opoSellId
                                    .toString(),
                                orderType: 'SELL');
                          }
                          closeOrderDialog(
                              stockName,
                              getAllStockOrderListResponse
                                  ?.data?[index].orderType,
                              quantity,
                              entryPrice,
                              closeOrderReq);
                        },
                        child: Text('Cancel order')),
                  )
                ],
              ),
            )
          ],
        ),
      ),
      splashColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) {
    return getAllStockOrderListResponse?.data?.isEmpty ?? true
        ? Center(
            child: isError
                ? const Text("No open order")
                : const CircularProgressIndicator(),
          )
        : ListView.builder(
            itemBuilder: (context, index) {
              if (orderActionVisible.length <
                  getAllStockOrderListResponse!.data!.length) {
                orderActionVisible.add(false);
              }

              return widget.selectedTicker == null ||
                      (getAllStockOrderListResponse?.data?[index].orderType ==
                              "BUY" &&
                          getAllStockOrderListResponse
                                  ?.data?[index].opoBuyStockName ==
                              widget.selectedTicker) ||
                      (getAllStockOrderListResponse?.data?[index].orderType ==
                              "SELL" &&
                          getAllStockOrderListResponse
                                  ?.data?[index].opoSellStockName ==
                              widget.selectedTicker)
                  ? orderUI(index)
                  : Container();
            },
            // separatorBuilder: (context, index) {
            //   return const Divider(
            //     thickness: 1,
            //     color: Colors.white54,
            //     indent: 15,
            //     endIndent: 15,
            //   );
            // },
            itemCount: getAllStockOrderListResponse?.data?.length ?? 0,
          );
  }
}
