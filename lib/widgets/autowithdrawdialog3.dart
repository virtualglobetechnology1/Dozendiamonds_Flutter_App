// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../models/review_stock_model.dart';

class AutoWithdrawDialog3 extends StatefulWidget {
  const AutoWithdrawDialog3({
    Key? key,
  }) : super(key: key);

  @override
  State<AutoWithdrawDialog3> createState() => _AutoWithdrawDialog3State();
}

class _AutoWithdrawDialog3State extends State<AutoWithdrawDialog3> {
  final editingController = TextEditingController();
  final editingController1 = TextEditingController();
  final editingController2 = TextEditingController();
  var total = 0;

  final List<ReviewStocksModel> reviewStockList = [
    ReviewStocksModel(
        stockName: "HDFC",
        currentPrice: "156",
        noOfStocks: "19",
        investmentAmount: "2964",
        ladderExist: false,
        remainingAmount: "6",
        stockUpperLimit: 32.5,
        laddersData: [],
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        isEditable: true),
    ReviewStocksModel(
        stockName: "AXIS",
        currentPrice: "176",
        noOfStocks: "7",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        investmentAmount: "1232",
        remainingAmount: "18",
        laddersData: [],
        stockUpperLimit: 32.5,
        ladderExist: false,
        isEditable: true),
    ReviewStocksModel(
        stockName: "INDUS",
        currentPrice: "186",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        noOfStocks: "10",
        investmentAmount: "1860",
        laddersData: [],
        remainingAmount: "140",
        stockUpperLimit: 32.5,
        ladderExist: false,
        isEditable: true),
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
            Container(
              margin: const EdgeInsets.fromLTRB(0, 5, 20, 0),
              child: Row(
                children: [
                  Icon(
                    Icons.account_balance_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    "Periodic Settlement",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Total Cash Available:",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "₹ 10,000",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffd6e998),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.black,
              ),
              child: const Text(
                "Dear user, It's been more than a month you haven't made any investment, As per the govt's norm, your unutilized cash balance has to be withdrawn, we recommend you to make an investment now to continue keeping your cash balance safe with us.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
            ),
            Column(
              children: [
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            Flexible(
                              child: SizedBox(
                                height: double.infinity,
                                width: double.infinity,
                                child: Text(
                                  "Stock Name",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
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
                                  "Current Cash Available to Withdraw",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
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
                                  "Amount to Withdraw",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(
                      color: Colors.white38,
                      height: 1,
                      thickness: 1,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            const Flexible(
                              child: SizedBox(
                                height: double.infinity,
                                width: double.infinity,
                                child: Text(
                                  "HDFC",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const Flexible(
                              child: SizedBox(
                                width: double.infinity,
                                height: double.infinity,
                                child: Text(
                                  "6,000",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: Container(
                                margin: const EdgeInsets.only(left: 20),
                                width: double.infinity,
                                height: 30,
                                child: const Text(
                                  "6,000",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(
                      color: Colors.white38,
                      height: 1,
                      thickness: 1,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            const Flexible(
                              child: SizedBox(
                                height: double.infinity,
                                width: double.infinity,
                                child: Text(
                                  "AXIS",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const Flexible(
                              child: SizedBox(
                                width: double.infinity,
                                height: double.infinity,
                                child: Text(
                                  "8,000",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: Container(
                                margin: const EdgeInsets.only(left: 20),
                                width: double.infinity,
                                height: 30,
                                child: const Text(
                                  "8,000",
                                  style: TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(
                      color: Colors.white38,
                      height: 1,
                      thickness: 1,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            const Flexible(
                              child: SizedBox(
                                height: double.infinity,
                                width: double.infinity,
                                child: Text(
                                  "INDUS",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const Flexible(
                              child: SizedBox(
                                width: double.infinity,
                                height: double.infinity,
                                child: Text(
                                  "10,000",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: SizedBox(
                                width: double.infinity,
                                height: 30,
                                child: Container(
                                  margin: const EdgeInsets.only(left: 20),
                                  width: double.infinity,
                                  height: 30,
                                  child: const Text(
                                    "10,000",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(
                      color: Colors.white38,
                      height: 1,
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Flexible(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                            child: const Text(
                              "Amount to be withdrawn",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        // const SizedBox(
                        //   width: 140,
                        // ),
                        Flexible(
                          child: Container(
                            margin: const EdgeInsets.only(top: 20, left: 45),
                            width: double.infinity,
                            height: 30,
                            child: const Text(
                              "₹ 24,000",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 0),
                            side: const BorderSide(
                              color: Color(0xFF0099CC),
                            ),
                          ),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              color: Color(0xFF0099CC),
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: ElevatedButton(
                          onPressed: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     // PlanBuy()
                            //     builder: (context) => const RebalancePage(),
                            //   ),
                            // );
                          },
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            side: const BorderSide(
                              color: Color(0xFF0099CC),
                            ),
                          ),
                          child: const Text(
                            'Continue',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
