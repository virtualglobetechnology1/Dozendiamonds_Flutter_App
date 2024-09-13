import 'package:flutter/material.dart';

class ParticularStockDetailPage extends StatefulWidget {
  const ParticularStockDetailPage({super.key});

  @override
  State<ParticularStockDetailPage> createState() =>
      _ParticularStockDetailPageState();
}

class _ParticularStockDetailPageState extends State<ParticularStockDetailPage> {
  @override
  Widget build(BuildContext context) {
    Widget details(String title, String description) {
      return Container(
        margin: const EdgeInsets.fromLTRB(30, 20, 0, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title,
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                description,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF15181F),
        title: Container(
          margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(9.9),
                child: Image.asset(
                  "lib/global/assets/logos/appBarLogo.png",
                  fit: BoxFit.contain,
                  height: MediaQuery.of(context).size.height * 0.055,
                  width: MediaQuery.of(context).size.width * 0.65,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.topLeft,
              margin: const EdgeInsets.fromLTRB(30, 20, 0, 20),
              child: const Text(
                "Details",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
            details("Trademark", "HDFC BANK Trademark of HDFC BANK LTD"),
            details("Shares owned", "15.0"),
            details("Market Value", "${CurrencyConstants().currency}1,373.92"),
            details("CEO", "Sashidhar Jagdishan"),
            details("Founded", "August 1994, Mumbai"),
            details("Employees", "1,41,579 (2022)"),
            details("Headquaters", "Mumbai, India"),
            Container(
              margin: const EdgeInsets.fromLTRB(15, 40, 0, 10),
              child: const ListTile(
                title: Text(
                  "About",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.0),
                  child: Text(
                    "HDFC Bank Limited is an Indian banking and financial services company headquartered in Mumbai. It is India's largest private sector bank by assets and world's 10th largest bank by market capitalisation as of April 2021. It is the third largest company by market capitalisation of \$122.50 billion on the Indian stock exchanges. It is also the fifteenth largest employer in India with nearly 150,000 employees.",
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
