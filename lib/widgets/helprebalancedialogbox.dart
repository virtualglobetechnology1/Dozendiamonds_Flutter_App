import 'package:flutter/material.dart';

class HelpRebalanceDialogBox extends StatefulWidget {
  const HelpRebalanceDialogBox({Key? key}) : super(key: key);

  @override
  State<HelpRebalanceDialogBox> createState() => _HelpRebalanceDialogBoxState();
}

class _HelpRebalanceDialogBoxState extends State<HelpRebalanceDialogBox> {
  final List<String> filterList = [
    "Sector Wise Stocks",
    "Top Gainers",
    "Top Losers"
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xff1c1c1c),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xff1c1c1c),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white54,
          ),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            margin: const EdgeInsets.symmetric(
              vertical: 20,
              horizontal: 10,
            ),
            child: const Text(
              "Help",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(
            thickness: 1,
            color: Colors.white70,
            endIndent: 20,
            indent: 20,
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: const Text(
                  "*Rebalancing frequencies is the most common and most disciplined    rebalancing method.An investor chooses a rate of recurrence to rebalance,such as quarterly, semiannually or annually. ",
                ),
              )
            ],
          )
        ]),
      ),
    );
  }
}
