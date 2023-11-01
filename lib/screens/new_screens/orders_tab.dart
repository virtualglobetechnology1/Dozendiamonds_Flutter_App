import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/close_order_request.dart';
import 'package:dozen_diamond/models/api_models/get_all_stock_order_list_reponse.dart';
import 'package:dozen_diamond/screens/new_screens/modify_orders.dart';
import 'package:dozen_diamond/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class OrdersTab extends StatefulWidget {
  const OrdersTab({super.key});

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
      setState(() {
        getAllStockOrderListResponse = res;
      });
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
                'Are you sure you want to modify open $orderType order ? \n Quantity: $quantity units \n $orderType entry: $entryPrice '),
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
                'Are you sure you want to close $orderType open order ? \nQuantity: $quantity units \n$orderType entry: $entryPrice'),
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
                            goToIndex: 1,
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
    if (orderActionVisible.length <
        getAllStockOrderListResponse!.data!.length) {
      orderActionVisible.add(false);
    }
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
        padding: index == 0
            ? const EdgeInsets.only(left: 20, right: 20, bottom: 5, top: 5)
            : const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 0),
        color: index == 0 ? Colors.blue : null,
        margin: index == 0
            ? EdgeInsets.only(left: 5, right: 5, bottom: 0, top: 0)
            : null,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (getAllStockOrderListResponse?.data?[index].orderType ==
                    "BUY")
                  Text(
                    "${getAllStockOrderListResponse?.data?[index].opoBuyStockName?.trim()} ${getAllStockOrderListResponse?.data?[index].opoBuyLadderName?.trim()} : ${getAllStockOrderListResponse?.data?[index].opoBuyUnit}UNITS",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                if (getAllStockOrderListResponse?.data?[index].orderType ==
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  getAllStockOrderListResponse?.data?[index].orderType == "BUY"
                      ? "Buy Entry@ : ${getAllStockOrderListResponse?.data?[index].opoBuyEntry}"
                      : "Sell Entry@ : ${getAllStockOrderListResponse?.data?[index].opoSellEntry}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                if (getAllStockOrderListResponse?.data?[index].orderType ==
                    "BUY")
                  Text(
                      "Order cost: ${getAllStockOrderListResponse?.data?[index].opoBuyOrderCost}\nCash after order: ${getAllStockOrderListResponse?.data?[index].opoBuyRemainingCash}\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoBuyTicketNum}")
                else
                  Text(
                      "Order return: ${getAllStockOrderListResponse?.data?[index].opoSellOrderReturn}\nCash after order: ${getAllStockOrderListResponse?.data?[index].opoSellRemainingCash}\nTicket# : ${getAllStockOrderListResponse?.data?[index].opoSellTicketNum}")
              ],
            ),
            Visibility(
              visible: orderActionVisible[index],
              child: Row(
                children: [
                  Expanded(
                      child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                            color: index == 0 ? Colors.white : Colors.blue,
                          )),
                          onPressed: () {
                            setState(() {
                              orderActionVisible[index] = false;
                            });

                            int? quantity;
                            String? stockName;
                            String? entryPrice;

                            if (getAllStockOrderListResponse
                                    ?.data?[index].orderType ==
                                'BUY') {
                              quantity = getAllStockOrderListResponse!
                                  .data![index].opoDefBuyQty;
                              stockName = getAllStockOrderListResponse!
                                  .data![index].opoBuyStockName;
                              entryPrice = getAllStockOrderListResponse
                                  ?.data?[index].opoBuyEntry;
                            } else {
                              quantity = getAllStockOrderListResponse
                                  ?.data?[index].opoDefSellQty;
                              stockName = getAllStockOrderListResponse
                                  ?.data?[index].opoSellStockName;
                              entryPrice = getAllStockOrderListResponse
                                  ?.data?[index].opoSellEntry;
                            }
                            modifyOrderDialog(
                                stockName,
                                getAllStockOrderListResponse
                                    ?.data?[index].orderType,
                                quantity,
                                entryPrice);
                          },
                          child: Text(
                            'Modify',
                            style: TextStyle(
                                color: index == 0 ? Colors.white : Colors.blue),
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
        : ListView.separated(
            itemBuilder: (context, index) {
              return orderUI(index);
            },
            separatorBuilder: (context, index) {
              return const Divider(
                thickness: 1,
                color: Colors.white54,
                indent: 15,
                endIndent: 15,
              );
            },
            itemCount: getAllStockOrderListResponse?.data?.length ?? 0,
          );
  }
}
