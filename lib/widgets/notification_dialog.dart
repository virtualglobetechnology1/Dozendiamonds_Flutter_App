import 'package:dozen_diamond/widgets/line_chart_sample3.dart';
import 'package:flutter/material.dart';

import '../models/review_stock_model.dart';
import 'bottom_nav_bar.dart';

class NotificationDialog extends StatefulWidget {
  const NotificationDialog({super.key});

  @override
  State<NotificationDialog> createState() => _NotificationDialogState();
}

class _NotificationDialogState extends State<NotificationDialog> {
  final List<ReviewStocksModel> reviewStockList = [
    ReviewStocksModel(
      stockName: "Stock",
      currentPrice: "Market Price",
      noOfStocks: "Qty",
      intialPurchasePriceEditingController: TextEditingController(),
      targetPriceEditingController: TextEditingController(),
      investmentAmount: "Inv amt.",
      remainingAmount: "Rem amt.",
      stockUpperLimit: 32.5,
    ),
    ReviewStocksModel(
      stockName: "HDFC",
      currentPrice: "156",
      noOfStocks: "19",
      intialPurchasePriceEditingController: TextEditingController(),
      targetPriceEditingController: TextEditingController(),
      investmentAmount: "2964",
      remainingAmount: "6",
      stockUpperLimit: 32.5,
    ),
    ReviewStocksModel(
      stockName: "AXIS",
      currentPrice: "176",
      noOfStocks: "7",
      intialPurchasePriceEditingController: TextEditingController(),
      targetPriceEditingController: TextEditingController(),
      investmentAmount: "1232",
      remainingAmount: "18",
      stockUpperLimit: 32.5,
    ),
    ReviewStocksModel(
      stockName: "INDUS",
      currentPrice: "186",
      noOfStocks: "10",
      intialPurchasePriceEditingController: TextEditingController(),
      targetPriceEditingController: TextEditingController(),
      investmentAmount: "1860",
      remainingAmount: "140",
      stockUpperLimit: 32.5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(
          color: Colors.white,
          width: 1,
        ),
      ),
      actionsAlignment: MainAxisAlignment.start,
      backgroundColor: const Color(0xFF15181F),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "lib/assets/icons/notification_asset.png",
              height: 100,
              width: 100,
            ),
            Container(
              margin: const EdgeInsets.only(top: 20),
              child: const Text(
                "Success!!",
                style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 15, bottom: 25),
              child: const Text(
                "A trade is just been made through your account.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            SizedBox(
              height: 200,
              width: 300,
              child: ListView.separated(
                shrinkWrap: true,
                separatorBuilder: (context, index) => const SizedBox(
                  height: 20,
                ),
                itemCount: reviewStockList.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 0,
                  ),
                  child: IntrinsicHeight(
                    child: InkWell(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => const AllStockDetailPage(),
                      )),
                      child: Row(
                        children: [
                          Flexible(
                            child: SizedBox(
                              height: double.infinity,
                              width: double.infinity,
                              child: Text(
                                reviewStockList[index].stockName,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: SizedBox(
                              width: double.infinity,
                              height: double.infinity,
                              child: Text(
                                reviewStockList[index].currentPrice.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: SizedBox(
                              width: double.infinity,
                              height: double.infinity,
                              child: Text(
                                reviewStockList[index].noOfStocks.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: SizedBox(
                              width: double.infinity,
                              height: double.infinity,
                              child: Text(
                                reviewStockList[index]
                                    .investmentAmount
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                          Flexible(
                            child: SizedBox(
                              width: double.infinity,
                              height: double.infinity,
                              child: Text(
                                reviewStockList[index]
                                    .remainingAmount
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Column(
            //   children: [
            //     Container(
            //       color: Colors.amber,
            //       height: 200,
            //     ),
            //     SizedBox(
            //       height: 200,
            //     ),
            //     Container(
            //       color: Colors.red,
            //       height: 200,
            //     )
            //   ],
            // ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const BottomNavigationbar(switchIndex: 3),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "More Details",
                    style: TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 135, 225, 255)),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Icon(
                    Icons.double_arrow,
                    size: 18,
                    color: Color.fromARGB(255, 135, 225, 255),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
