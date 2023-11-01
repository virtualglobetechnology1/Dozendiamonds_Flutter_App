// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../core/custom_colors_light.dart';
import '../models/review_stock_model.dart';

class AutoWithdrawDialog extends StatefulWidget {
  const AutoWithdrawDialog({
    Key? key,
  }) : super(key: key);

  @override
  State<AutoWithdrawDialog> createState() => _AutoWithdrawDialogState();
}

class _AutoWithdrawDialogState extends State<AutoWithdrawDialog> {
  final editingController = TextEditingController();
  final editingController1 = TextEditingController();
  final editingController2 = TextEditingController();
  var total = 0;

  final List<ReviewStocksModel> reviewStockList = [
    ReviewStocksModel(
        stockName: "HDFC",
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        currentPrice: "156",
        noOfStocks: "19",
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
        laddersData: [],
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        investmentAmount: "1232",
        remainingAmount: "18",
        ladderExist: false,
        stockUpperLimit: 32.5,
        isEditable: true),
    ReviewStocksModel(
        stockName: "INDUS",
        currentPrice: "186",
        noOfStocks: "10",
        laddersData: [],
        intialPurchasePriceEditingController: TextEditingController(),
        targetPriceEditingController: TextEditingController(),
        investmentAmount: "1860",
        ladderExist: false,
        remainingAmount: "140",
        stockUpperLimit: 32.5,
        isEditable: true),
  ];
  bool yesOpted = false;
  bool noOpted = false;
  bool firstStep = false;
  bool secondStep = false;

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
            if (noOpted && secondStep)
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
            if (yesOpted && secondStep)
              Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: const Text(
                      "How much money you want to withdraw ?",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                    decoration: BoxDecoration(
                      color: Colors.transparent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.white,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 0.7,
                            color: Colors.white,
                          ),
                        ),
                        hintText: 'Enter Amount',
                        hintStyle: TextStyle(color: Colors.white),
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                        border: InputBorder.none,
                        prefixIcon: Padding(
                          padding: EdgeInsets.all(5.0),
                          child: Icon(
                            Icons.currency_rupee_outlined,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      style: kBodyText,
                    ),
                  ),
                  if (yesOpted = true && firstStep == true)
                    Column(
                      children: [
                        ListTile(
                          onTap: () {
                            setState(() {
                              firstStep = false;
                              secondStep = true;
                            });
                          },
                          leading: const Icon(Icons.wallet_rounded,
                              color: Colors.white),
                          title: const Text(
                            "Total amount withdrawal",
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
                            setState(() {
                              firstStep = false;
                              secondStep = true;
                            });
                          },
                          leading:
                              const Icon(Icons.area_chart, color: Colors.white),
                          title: const Text(
                            "Withdrawal by stocks",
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
                  if (noOpted && secondStep)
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
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 30,
                                    child: TextFormField(
                                      onFieldSubmitted: (value) {
                                        setState(() {
                                          total += int.tryParse(value) ?? 0;
                                        });
                                      },
                                      controller: editingController,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        errorStyle: TextStyle(
                                          color: Colors.white,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 0.7,
                                            color: Colors.white,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 1,
                                            color: Colors.white,
                                          ),
                                        ),
                                        hintStyle:
                                            TextStyle(color: Colors.white),
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 0,
                                        ),
                                        border: InputBorder.none,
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
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 30,
                                    child: TextFormField(
                                      onFieldSubmitted: (value) {
                                        setState(() {
                                          total += int.tryParse(value) ?? 0;
                                        });
                                      },
                                      controller: editingController1,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        errorStyle: TextStyle(
                                          color: Colors.white,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 0.7,
                                            color: Colors.white,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 1,
                                            color: Colors.white,
                                          ),
                                        ),
                                        hintStyle:
                                            TextStyle(color: Colors.white),
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 0,
                                        ),
                                        border: InputBorder.none,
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
                                    child: TextFormField(
                                      onFieldSubmitted: (value) {
                                        setState(() {
                                          total += int.tryParse(value) ?? 0;
                                        });
                                      },
                                      controller: editingController2,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        errorStyle: TextStyle(
                                          color: Colors.white,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 0.7,
                                            color: Colors.white,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 1,
                                            color: Colors.white,
                                          ),
                                        ),
                                        hintStyle:
                                            TextStyle(color: Colors.white),
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 0,
                                        ),
                                        border: InputBorder.none,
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
                                margin:
                                    const EdgeInsets.only(top: 20, left: 45),
                                width: double.infinity,
                                height: 30,
                                child: Text(
                                  "₹ $total",
                                  style: const TextStyle(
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
            if (!yesOpted && !noOpted)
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
                              setState(() {
                                yesOpted = true;
                                noOpted = false;
                                firstStep = true;
                                secondStep = false;
                              });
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
                              setState(() {
                                noOpted = true;
                                firstStep = true;
                                secondStep = false;
                                yesOpted = false;
                              });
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
