import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/functions/num_formatting.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/api_models/get_new_user_activity_response.dart';

class ActivityTab extends StatefulWidget {
  const ActivityTab({super.key});

  @override
  State<ActivityTab> createState() => _ActivityTabState();
}

class _ActivityTabState extends State<ActivityTab> {
  // GetUserActivityResponse? getUserActivityResponse;
  GetNewUserActivityResponse? getUserNewActivityResponse;

  bool isError = false;

  @override
  void initState() {
    super.initState();
    // ApiDataProvider().getUserActivity().then((res) {
    //   setState(() {
    //     getUserActivityResponse = res;
    //   });
    // });
    ApiDataProvider().getNewUserActivity().then((res) {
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
        getUserNewActivityResponse = res;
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

  Widget activityUI(int index) {
    String createdAt = getUserNewActivityResponse?.data?[index].createdAt ?? "";
    String? formattedDateTime = formatUtcToLocal(createdAt);
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Create Ladder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle?.trim()}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Target Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice)} \nInitial Purchase Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.initialPurchasePrice)} \nMinimum Purchase Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice)} \nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Created at: $formattedDateTime".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            )
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Delete Ladder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle?.trim()}",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Deleted At: ${formattedDateTime?.trim()}".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            )
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Ladder Active") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Target Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice)}\nMinimum Purchase Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice)}\nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Ladder activated at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            )
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Ladder Inactive") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Target Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice)} \nMinimum Purchase Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice)} \nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Ladder inactivated at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Execute") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "Following Ladder Executed".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}\nTrade Execution Price: ${numToComma(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice)} \nBuy Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Trading Started At: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "sellAllTrade") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "Position closed".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}\nClosing Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.currentPrice)} \nTotal Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.totalQuantity}\nTotal Return: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.totalReturn)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Ladder Closed At: ${formattedDateTime!.trim()}".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "closedOrder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Orders closed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Open Order") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Current Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.currentPrice)} \nSell Entry: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.sellEntry)}\nBuy Entry: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyEntry)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Open order placed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "BUY Trade Execute") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Trade Execution Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice)}\nBuy Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}\nTicket# : ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Buy order executed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "buyOrderClosed") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Buy order closed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "sellOrderClosed") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Sell order closed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "replicateOrder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Open order place at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "reduceLimitOrder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Sell order place at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "reduceMarketOrderSold") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Quantity sold: ${numToComma(getUserNewActivityResponse?.data?[index].actMessageSubtitle!.totalQuantity)} units"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Sell execution price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle!.currentPrice)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Ticket# : ${getUserNewActivityResponse?.data?[index].actMessageSubtitle!.ticketNumber}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Sell order executed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "SELL Trade Execute") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Trade Execution Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice)}\nSell Qty: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.sellQuantity}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            RichText(
                text: TextSpan(
                    text: "Profit:".trim(),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.normal,
                    ),
                    children: [
                  TextSpan(
                    text:
                        " +${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.profit)}",
                    style: TextStyle(
                      color: Colors.green,
                    ),
                  )
                ])),
            Text(
              "Ticket# : ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Sell order executed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          if (getUserNewActivityResponse?.data?[index].actType ==
              "Buy Trade") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Trade Execution Price: ${numToCurrency(getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice)}\nSell Qty: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}\nTicket#:${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Buy trade closed at: ${formatUtcToLocal(getUserNewActivityResponse?.data?[index].createdAt)}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ]
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return
        // getUserNewActivityResponse?.data?.length == 0 ||
        //         getUserNewActivityResponse?.data == null

        getUserNewActivityResponse?.data?.isEmpty ?? true
            ? Center(
                child: isError
                    ? const Text("No activities")
                    : const CircularProgressIndicator(),
              )
            : ListView.separated(
                itemBuilder: (context, index) {
                  return activityUI(index);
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
                itemCount: getUserNewActivityResponse?.data?.length ?? 0,
              );
  }
}
