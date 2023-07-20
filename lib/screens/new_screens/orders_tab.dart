import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/get_all_stock_order_list_reponse.dart';
import 'package:flutter/material.dart';

class OrdersTab extends StatefulWidget {
  const OrdersTab({super.key});

  @override
  State<OrdersTab> createState() => _OrdersTabState();
}

class _OrdersTabState extends State<OrdersTab> {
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

  Widget orderUI(int index) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (getAllStockOrderListResponse?.data?[index].orderType == "BUY")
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
              if (getAllStockOrderListResponse?.data?[index].orderType == "BUY")
                Text(
                    "Order return: ${getAllStockOrderListResponse?.data?[index].opoBuyOrderCost}\nRemaining Cash: ${getAllStockOrderListResponse?.data?[index].opoBuyRemainingCash}\nTicket Number: ${getAllStockOrderListResponse?.data?[index].opoBuyTicketNum}")
              else
                Text(
                    "Order return: ${getAllStockOrderListResponse?.data?[index].opoSellOrderReturn}\nRemaining Cash: ${getAllStockOrderListResponse?.data?[index].opoSellRemainingCash}\nTicket Number: ${getAllStockOrderListResponse?.data?[index].opoSellTicketNum}")
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return getAllStockOrderListResponse?.data?.isEmpty ?? true
        ? Center(
            child: isError
                ? const Text("No Data Available")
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
