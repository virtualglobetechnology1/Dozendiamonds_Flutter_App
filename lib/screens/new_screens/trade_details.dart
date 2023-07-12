import 'package:flutter/material.dart';

class TradeDetails extends StatefulWidget {
  const TradeDetails({super.key});

  @override
  State<TradeDetails> createState() => _TradeDetailsState();
}

class _TradeDetailsState extends State<TradeDetails> {
  Widget header() {
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 5),
      child: Column(
        children: [
          const Text(
            "INR",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: const BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(
                Radius.circular(5),
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("SELL"),
            ),
          ),
          const SizedBox(
            height: 5,
          ),
          const Text("Close Trigger: Close Trade",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18)),
          const Text("Jan 10, 2023 at 7:54:18 PM",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18)),
          const Text("Ticket:5941",
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 18)),
        ],
      ),
    );
  }

  Widget content(String title, String txt1, String txt2, String txt3,
      String txt4, String v1, String v2, String v3, String v4) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(left: 20),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  txt1,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                ),
                Text(
                  v1,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  txt2,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                ),
                Text(
                  v2,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  txt3,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                ),
                Text(
                  v3,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  txt4,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                ),
                Text(
                  v4,
                  style: const TextStyle(
                      fontWeight: FontWeight.normal, fontSize: 18),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Activity",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            SizedBox(
              width: 20,
            ),
            Text(
              "Trade Details",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                header(),
                const Divider(
                  color: Colors.white,
                ),
                content(
                    "Trading Revenue",
                    "Close Price",
                    "Units",
                    "Spread Cost",
                    "Trade P/L (INR)",
                    "132.335",
                    "2,979",
                    "0.19",
                    "+5.29"),
                const Divider(
                  color: Colors.white,
                ),
                content("Fees", "Financing", "GSL Premium", "Commission",
                    "Total Fees", "0.00", "0.00", "0.00", "0.00"),
                const Divider(
                  color: Colors.white,
                ),
                content("Trading Profit", "NET P/L (INR)", "Balance", "", "",
                    "+5.29", "6,156.74", "", ""),
              ],
            ),
            SizedBox(
              width: 150,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent),
                onPressed: () {
                  // Navigator.of(context).pop();
                },
                child: const Text("Replicate"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
