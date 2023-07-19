import 'package:flutter/material.dart';

class HelpDialogBox extends StatefulWidget {
  const HelpDialogBox({Key? key}) : super(key: key);

  @override
  State<HelpDialogBox> createState() => _HelpDialogBoxState();
}

class _HelpDialogBoxState extends State<HelpDialogBox> {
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
                  "*Stock Performance means the Final Price of each Stock at each Anniversary Date relative to its Start Price, i.e. (Final Price – Start Price)/Start Price.",
                ),
              )
            ],
          )
        ]),
      ),
    );
  }
}
