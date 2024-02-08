import 'package:dozen_diamond/screens/rebalance_page.dart';
import 'package:dozen_diamond/login/widgets/login_button.dart';
import 'package:flutter/material.dart';

import '../models/add_stocks_list_model.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/nav_drawer.dart';

class WatchListStaticPage extends StatefulWidget {
  const WatchListStaticPage({Key? key}) : super(key: key);

  @override
  State<WatchListStaticPage> createState() => _WatchListStaticPageState();
}

class _WatchListStaticPageState extends State<WatchListStaticPage> {
  final List<AddStockListModel> stocksList = [
    AddStockListModel(
      stockName: "HDFCBANK",
      subStockDetail: "HDFC BANK LTD",
      currentValue: "156.02",
      percentVariation: "01.50%",
      sectorName: "Banking Sector",
      isInProfit: true,
    ),
    AddStockListModel(
      stockName: "AXISBANK",
      percentVariation: "03.10%",
      subStockDetail: "AXIS BANK LTD",
      sectorName: "Banking Sector",
      currentValue: "176.52",
      isInProfit: true,
    ),
    AddStockListModel(
      stockName: "INDUSBANK",
      percentVariation: "03.57%",
      subStockDetail: "INDUS BANK LTD",
      currentValue: "186.12",
      sectorName: "IT Sector",
      isInProfit: true,
    ),
    // AddStockListModel(
    //   percentVariation: "06.32%",
    //   stockName: "WIPRO",
    //   subStockDetail: "WIPRO LIMITED",
    //   sectorName: "IT Sector",
    //   currentValue: "56.08",
    // ),
    // AddStockListModel(
    //   stockName: "Kaushalya Infra",
    //   percentVariation: "17.86%",
    //   subStockDetail: "Construction and Contracting Civil",
    //   currentValue: "06.60",
    //   sectorName: "Cement & Construction Sector",
    //   isInProfit: true,
    // ),
    // AddStockListModel(
    //   percentVariation: "06.21%",
    //   stockName: "Shree Digvijay",
    //   subStockDetail: "Cement-Major",
    //   sectorName: "Cement & Construction Sector",
    //   currentValue: "74.40",
    //   isInProfit: true,
    // ),
  ];

  void onAllStockPressedfun() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BottomNavigationbar(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      drawer: const NavigationDrawerWidget(),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF15181F),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(9.9),
                    child: Image.asset(
                      "lib/assets/logos/appBarLogo.png",
                      fit: BoxFit.contain,
                      height: MediaQuery.of(context).size.height * 0.055,
                      width: MediaQuery.of(context).size.width * 0.65,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    // chrome_reader_mode_outlined
                    icon: SizedBox(
                      width: 30,
                      height: 60,
                      child: Image.asset(
                        "lib/assets/icons/docs.png",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 0, 10),
              child: const Text(
                "Selected Stocks",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  stocksList[index].stockName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  stocksList[index].subStockDetail,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Flexible(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  " ${stocksList[index].currentValue}",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      stocksList[index].isInProfit
                                          ? Icons.trending_up
                                          : Icons.trending_down,
                                      color: stocksList[index].isInProfit
                                          ? Colors.green
                                          : Colors.red,
                                      size: 16,
                                    ),
                                    Text(
                                      " ${stocksList[index].percentVariation}",
                                      style: TextStyle(
                                        color: stocksList[index].isInProfit
                                            ? Colors.green
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                    const Icon(
                      Icons.remove_circle_outline,
                      color: Colors.white,
                    )
                  ],
                ),
              ),
              itemCount: stocksList.length,
              separatorBuilder: (context, index) => const Divider(
                color: Colors.white24,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: LoginButton(
                    switchIndex: 0,
                    buttonText: "Add Stocks",
                    fun: onAllStockPressedfun,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          // PlanBuy()
                          builder: (context) => const RebalancePage(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(
                        color: Color(0xFF0099CC),
                      ),
                    ),
                    child: const Text(
                      'Continue',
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
      ),
    );
  }
}
