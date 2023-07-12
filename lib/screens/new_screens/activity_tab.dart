import 'package:dozen_diamond/Provider/api_data_provider.dart';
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
      setState(() {
        getUserNewActivityResponse = res;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  String formatDateTime(String createdAt) {
    // Format the string as a DateTime object
    DateTime dateTime = DateTime.parse(createdAt);

    // Format the DateTime object as per your desired format
    String formattedDateTime =
        DateFormat('MMM d, yyyy HH:mm a').format(dateTime);

    // Return the formattedDateTime
    return formattedDateTime;
  }

  Widget activityUI(int index) {
    String createdAt = getUserNewActivityResponse?.data?[index].createdAt ?? "";
    String formattedDateTime = formatDateTime(createdAt);

    if (getUserNewActivityResponse?.data?[index].actType == "Buy Trade") {
      print(
          "qty : ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}");
    }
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
              "Target Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice}\nInitial Purchase Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.initialPurchasePrice}\nMinimum Purchase Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice}\nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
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
              "Deleted At: ${getUserNewActivityResponse?.data?[index].createdAt?.trim()}"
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
              "Target Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice}\nMinimum Purchase Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice}\nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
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
              "Target Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.targetPrice}\nMinimum Purchase Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.minimumPrice}\nStep Size: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.stepSize}"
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
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}\nTrade Execution Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice}\nBuy Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Trading Started At: ${getUserNewActivityResponse?.data?[index].createdAt}"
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
              "Following Ladder Closed".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "${getUserNewActivityResponse?.data?[index].actMessageTitle}\nCurrent Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.currentPrice}\nTotal Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.totalQuantity}\nTotal Return: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.totalReturn}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Trading Started At: ${getUserNewActivityResponse?.data?[index].createdAt}"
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
              "closedOrder") ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              "All Open Order Closed".trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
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
              "Current Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.currentPrice}\nSell Entry: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.sellEntry}\nBuy Entry: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyEntry}"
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
              "Trade Execution Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice}\nBuy Quantity: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}\nTicket Number: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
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
              "Trade Execution Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice}\nSell Qty: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.sellQuantity}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Profit: +${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.profit}"
                  .trim(),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.green,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Ticket Number: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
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
              "Trade Execution Price: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.tradeExePrice}\nSell Qty: ${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.buyQuantity}\nTicket Number:${getUserNewActivityResponse?.data?[index].actMessageSubtitle?.ticketNumber}"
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

        getUserNewActivityResponse?.data?.isEmpty ?? false
            ? Center(
                child: !isError
                    ? const Text(
                        "No Data Available",
                        style: TextStyle(color: Colors.white),
                      )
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
