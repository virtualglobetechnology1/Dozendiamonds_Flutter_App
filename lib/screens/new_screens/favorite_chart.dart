import 'dart:convert';
import 'package:dozen_diamond/models/add_favorites_chart_model_list.dart';
import 'package:flutter/gestures.dart';
import 'package:http/http.dart' as http;
import 'package:candlesticks/candlesticks.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import '../../models/add_stock_model.dart';
import '../../models/api_models/add_stock_chart_model.dart';
import '../../widgets/custom_search_delegate.dart';

class FavoriteChartPage extends StatefulWidget {
  const FavoriteChartPage({super.key});

  @override
  State<FavoriteChartPage> createState() => _FavoriteChartPageState();
}

class _FavoriteChartPageState extends State<FavoriteChartPage>
    with SingleTickerProviderStateMixin {
  List<Candle> candles = [];
  // bool themeIsDark = true;

  final List<Tab> _tabs = [
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("FAVORITES"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("STOCKS"))),
  ];

  late TabController _tabController;

  @override
  void initState() {
    fetchCandles().then((value) {
      setState(() {
        candles = value;
      });
    });
    super.initState();

    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<List<Candle>> fetchCandles() async {
    final uri = Uri.parse(
        "https://api.binance.com/api/v3/klines?symbol=BTCUSDT&interval=1h");
    final res = await http.get(uri);
    return (jsonDecode(res.body) as List<dynamic>)
        .map((e) => Candle.fromJson(e))
        .toList()
        .reversed
        .toList();
  }

  Widget sellContainer(ExpVal1 val) {
    return Container(
      // width: MediaQuery.of(context).size.width * 0.5,
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 3, 76, 135),
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Column(
        children: [
          Text(
            val.title,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            val.value,
            style: const TextStyle(color: Colors.white),
          )
        ],
      ),
    );
  }

  Widget buyContainer(ExpVal2 val) {
    return Container(
      // width: MediaQuery.of(context).size.width * 0.20,
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 10),
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 3, 76, 135),
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      child: Column(
        children: [
          Text(
            val.title,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            val.value,
            style: const TextStyle(color: Colors.white),
          )
        ],
      ),
    );
  }

  // final List<AddRemoveStock> addRemoveStockList = [
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.add_circle,
  //       color: Colors.green,
  //       size: 45,
  //     ),
  //     text1: 'HDFCBANK',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.add_circle,
  //       color: Colors.green,
  //       size: 45,
  //     ),
  //     text1: 'INDUSBANK',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.remove_circle,
  //       color: Colors.red,
  //       size: 45,
  //     ),
  //     text1: 'TCS LTD',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.remove_circle,
  //       color: Colors.red,
  //       size: 45,
  //     ),
  //     text1: 'Nippon India Mutual Fund',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.remove_circle,
  //       color: Colors.red,
  //       size: 45,
  //     ),
  //     text1: 'Saven Technologies Ltd',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.add_circle,
  //       color: Colors.green,
  //       size: 45,
  //     ),
  //     text1: 'AXISBANK',
  //   ),
  //   AddRemoveStock(
  //     icon: const Icon(
  //       Icons.add_circle,
  //       color: Colors.green,
  //       size: 45,
  //     ),
  //     text1: 'INFOSYS',
  //   ),
  // ];

  final List<AddStockModelList> addStockList = [
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.8559",
      icon: const Icon(
        Icons.arrow_drop_up_sharp,
        color: Colors.green,
        size: 45,
      ),
      percentVal: 0.05,
      stockName: "HDFCBANK",
      val: 4.1,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.6373",
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "1.3429",
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.8559",
      icon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: Colors.red,
        size: 45,
      ),
      percentVal: -0.05,
      stockName: "INFOSYS",
      val: -4.1,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.8559",
      icon: const Icon(
        Icons.arrow_drop_up_sharp,
        color: Colors.green,
        size: 45,
      ),
      percentVal: 0.05,
      stockName: "HDFCBANK",
      val: 4.1,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.6373",
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "1.3429",
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.8559",
      icon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: Colors.red,
        size: 45,
      ),
      percentVal: -0.05,
      stockName: "INFOSYS",
      val: -4.1,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.6373",
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "1.3429",
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddStockModelList(
      expval1: "0.8555",
      expval2: "0.8559",
      icon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: Colors.red,
        size: 45,
      ),
      percentVal: -0.05,
      stockName: "INFOSYS",
      val: -4.1,
    ),
  ];

  final List<AddFavoritesModelList> addFavoriteStockList = [
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "0.8555", backgrounded: true),
      expval2: ExpVal2(title: "Buy", value: "0.8559", backgrounded: true),
      icon: const Icon(
        Icons.arrow_drop_up_sharp,
        color: Colors.green,
        size: 45,
      ),
      percentVal: 0.05,
      stockName: "HDFCBANK",
      val: 4.1,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "0.8555", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "0.6373", backgrounded: false),
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "0.8555", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "1.3429", backgrounded: false),
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "3.4563", backgrounded: true),
      expval2: ExpVal2(title: "Buy", value: "3.8559", backgrounded: true),
      percentVal: -0.05,
      icon: const Icon(
        Icons.arrow_drop_down_sharp,
        color: Colors.red,
        size: 45,
      ),
      stockName: "INFOSYS",
      val: -4.1,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "4.5567", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "0.6373", backgrounded: false),
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "1.3427", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "1.3429", backgrounded: false),
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "0.8555", backgrounded: true),
      expval2: ExpVal2(title: "Buy", value: "0.8559", backgrounded: true),
      icon: const Icon(
        Icons.arrow_drop_up_sharp,
        color: Colors.green,
        size: 45,
      ),
      percentVal: 0.05,
      stockName: "HDFCBANK",
      val: 4.1,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "0.6371", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "0.6373", backgrounded: false),
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "1.3427", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "1.3429", backgrounded: false),
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "Sell", value: "0.8555", backgrounded: true),
      expval2: ExpVal2(title: "Buy", value: "0.8559", backgrounded: true),
      icon: const Icon(
        Icons.arrow_drop_up_sharp,
        color: Colors.green,
        size: 45,
      ),
      percentVal: 0.05,
      stockName: "HDFCBANK",
      val: 4.1,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "0.6371", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "0.6373", backgrounded: false),
      percentVal: 0.04,
      stockName: "INDUSBANK",
      val: 2.5,
    ),
    AddFavoritesModelList(
      expval1: ExpVal1(title: "title", value: "1.3427", backgrounded: false),
      expval2: ExpVal2(title: "title", value: "1.3429", backgrounded: false),
      percentVal: 0.05,
      stockName: "AXISBANK",
      val: 3.2,
    ),
  ];

  // Widget addRemoveStock(int index) => Row(
  //       children: [
  //         addRemoveStockList[index].icon,
  //         const SizedBox(
  //           width: 20,
  //         ),
  //         Text(addRemoveStockList[index].text1)
  //       ],
  //     );

  Widget favouriteStockRow(bool isBackgrounded, int index) => Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        addFavoriteStockList[index].stockName,
                        style: const TextStyle(color: Colors.white),
                      ),
                      Text(
                        "${addFavoriteStockList[index].percentVal}%",
                        style: TextStyle(
                          color: addFavoriteStockList[index].percentVal < 0
                              ? Colors.red
                              : Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                addFavoriteStockList[index].icon
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (isBackgrounded)
                  Flexible(
                      child: sellContainer(addFavoriteStockList[index].expval1))
                else
                  Text(
                    addFavoriteStockList[index].expval1.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "${addFavoriteStockList[index].val}",
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(
                  width: 10,
                ),
                if (isBackgrounded)
                  Flexible(
                      child: buyContainer(addFavoriteStockList[index].expval2))
                else
                  Text(
                    addFavoriteStockList[index].expval2.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
              ],
            ),
          )
        ],
      );

  Widget addStockRow(int index) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      addStockList[index].stockName,
                      style: const TextStyle(color: Colors.white),
                    ),
                    Text(
                      "${addStockList[index].percentVal}%",
                      style: TextStyle(
                        color: addStockList[index].percentVal < 0
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 5,
                ),
                addStockList[index].icon
              ],
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  addStockList[index].expval1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: addStockList[index].percentVal < 0
                        ? Colors.red
                        : Colors.green,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "${addStockList[index].val}",
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  addStockList[index].expval2,
                  style: TextStyle(
                    color: addStockList[index].percentVal < 0
                        ? Colors.red
                        : Colors.green,
                  ),
                ),
              ],
            ),
          )
        ],
      );

  Widget favoritesStock() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: ListView.separated(
          itemBuilder: (context, index) => favouriteStockRow(
              addFavoriteStockList[index].expval1.backgrounded, index),
          separatorBuilder: (context, index) => const Divider(
                color: Colors.white,
                thickness: 1,
              ),
          itemCount: addFavoriteStockList.length),
    );
  }

  List<AddStockModel> addStockModelList = [
    AddStockModel(stockName: "HDFCBANK"),
    AddStockModel(stockName: "INDUSBANK"),
    AddStockModel(stockName: "AXISBANK"),
    AddStockModel(stockName: "INFOSYS"),
    AddStockModel(stockName: "HDFCBANK"),
    AddStockModel(stockName: "INDUSBANK"),
    AddStockModel(stockName: "AXISBANK"),
    AddStockModel(stockName: "HDFCBANK"),
    AddStockModel(stockName: "INDUSBANK"),
    AddStockModel(stockName: "AXISBANK"),
  ];

  Widget stock() {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: isEditable
            ? ListView.separated(
                itemBuilder: (context, index) => addStockRow(index),
                separatorBuilder: (context, index) => const Divider(
                      color: Colors.white,
                      thickness: 1,
                    ),
                itemCount: addStockList.length)
            : ListView.separated(
                itemBuilder: (context, index) => Row(
                      children: [
                        if (addStockModelList[index].isAdded)
                          InkWell(
                            onTap: () {
                              setState(() {
                                addStockModelList[index].isAdded =
                                    !addStockModelList[index].isAdded;
                              });
                            },
                            child: const Icon(
                              Icons.remove_circle,
                              color: Colors.red,
                              size: 45,
                            ),
                          )
                        else
                          InkWell(
                            onTap: () {
                              setState(() {
                                addStockModelList[index].isAdded =
                                    !addStockModelList[index].isAdded;
                              });
                            },
                            child: const Icon(
                              Icons.add_circle,
                              color: Colors.green,
                              size: 45,
                            ),
                          ),
                        const SizedBox(
                          width: 20,
                        ),
                        Text(
                          addStockModelList[index].stockName,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 18),
                        )
                      ],
                    ),
                // addRemoveStock(index),
                separatorBuilder: (context, index) => const Divider(
                      color: Colors.white,
                      thickness: 1,
                    ),
                itemCount: addStockModelList.length));
  }

  List<Widget> get _tabViews => [favoritesStock(), stock()];

  bool isEditable = true;

  changeList() {
    setState(() {
      isEditable = !isEditable;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(),
      child: Scaffold(
        backgroundColor: const Color(0xFF15181F),
        body: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(),
              Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 20),
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {
                        showSearch(
                            context: context, delegate: CustomSearchDelegate());
                      },
                      icon: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TabBar(
                      onTap: (value) {
                        setState(() {
                          _tabController.index = value;
                        });
                      },
                      isScrollable: true,
                      controller: _tabController,
                      tabs: _tabs,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 20),
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      onPressed: () {
                        changeList();
                      },
                      icon: const Icon(
                        Icons.edit,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  physics: const BouncingScrollPhysics(),
                  dragStartBehavior: DragStartBehavior.down,
                  children: _tabViews,
                ),
              ),
              Container(
                height: MediaQuery.of(context).size.height * 0.35,
                color: Colors.transparent,
                child: Stack(
                  children: [
                    Candlesticks(
                      candles: candles,
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              alignment: Alignment.centerRight,
                              color: Colors.blue,
                              child: const Text("HDFCBANK"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
