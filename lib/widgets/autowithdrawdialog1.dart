// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../models/review_stock_model.dart';
import 'autowithdrawdialog3.dart';
import 'autowithdrawdialog4.dart';

class AutoWithdrawDialog1 extends StatefulWidget {
  const AutoWithdrawDialog1({
    Key? key,
  }) : super(key: key);

  @override
  State<AutoWithdrawDialog1> createState() => _AutoWithdrawDialog1State();
}

class _AutoWithdrawDialog1State extends State<AutoWithdrawDialog1> {
  final editingController = TextEditingController();
  final editingController1 = TextEditingController();
  final editingController2 = TextEditingController();
  var total = 0;

  final List<ReviewStocksModel> reviewStockList = [
    ReviewStocksModel(
        stockName: "HDFC",
        currentPrice: "156",
        noOfStocks: "19",
        laddersData: [],
        investmentAmount: "2964",
        remainingAmount: "6",
        ladderExist: false,
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        stockUpperLimit: 32.5,
        isEditable: true),
    ReviewStocksModel(
        stockName: "AXIS",
        currentPrice: "176",
        noOfStocks: "7",
        laddersData: [],
        investmentAmount: "1232",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        remainingAmount: "18",
        ladderExist: false,
        stockUpperLimit: 32.5,
        isEditable: true),
    ReviewStocksModel(
        stockName: "INDUS",
        currentPrice: "186",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        noOfStocks: "10",
        ladderExist: false,
        laddersData: [],
        investmentAmount: "1860",
        remainingAmount: "140",
        stockUpperLimit: 32.5,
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
            const SizedBox(
              height: 20,
            ),
            Column(
              children: [
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      builder: (context) => const AutoWithdrawDialog3(),
                    );
                  },
                  leading:
                      const Icon(Icons.wallet_rounded, color: Colors.white),
                  title: const Text(
                    "Withdraw amount",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    showDialog(
                      context: context,
                      builder: (context) => const AutoWithdrawDialog4(),
                    );
                  },
                  leading: const Icon(Icons.area_chart, color: Colors.white),
                  title: const Text(
                    "Withdraw by stocks",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
