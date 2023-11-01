// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../models/review_stock_model.dart';
import 'autowithdrawdialog1.dart';
import 'autowithdrawdialog3.dart';

class AutoWithdrawDialog2 extends StatefulWidget {
  const AutoWithdrawDialog2({
    Key? key,
  }) : super(key: key);

  @override
  State<AutoWithdrawDialog2> createState() => _AutoWithdrawDialog2State();
}

class _AutoWithdrawDialog2State extends State<AutoWithdrawDialog2> {
  final editingController = TextEditingController();
  final editingController1 = TextEditingController();
  final editingController2 = TextEditingController();
  var total = 0;

  final List<ReviewStocksModel> reviewStockList = [
    ReviewStocksModel(
        stockName: "HDFC",
        currentPrice: "156",
        noOfStocks: "19",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        investmentAmount: "2964",
        remainingAmount: "6",
        stockUpperLimit: 32.5,
        laddersData: [],
        ladderExist: false,
        isEditable: true),
    ReviewStocksModel(
        stockName: "AXIS",
        currentPrice: "176",
        noOfStocks: "7",
        investmentAmount: "1232",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        laddersData: [],
        remainingAmount: "18",
        ladderExist: false,
        stockUpperLimit: 32.5,
        isEditable: true),
    ReviewStocksModel(
        stockName: "INDUS",
        currentPrice: "186",
        noOfStocks: "10",
        investmentAmount: "1860",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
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
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 20, 0, 20),
                  child: const Text(
                    "Do you want to affect the ladder?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            showDialog(
                              context: context,
                              builder: (context) => const AutoWithdrawDialog1(),
                            );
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
                            'Yes',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(left: 10),
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            showDialog(
                              context: context,
                              builder: (context) => const AutoWithdrawDialog3(),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 0),
                            side: const BorderSide(
                              color: Color(0xFF0099CC),
                            ),
                          ),
                          child: const Text(
                            'No',
                            style: TextStyle(
                              color: Color(0xFF0099CC),
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
