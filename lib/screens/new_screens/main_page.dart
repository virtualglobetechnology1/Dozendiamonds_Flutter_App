import 'dart:async';

import 'package:dozen_diamond/components/helper.dart';
import 'package:dozen_diamond/models/ladder_list_model.dart';
import 'package:dozen_diamond/models/main_page_models.dart';
import 'package:dozen_diamond/screens/new_screens/modify_trades.dart';
import 'package:dozen_diamond/widgets/custom_alert_dialog.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Provider/api_data_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../Provider/global_state_provider.dart';
import '../../models/api_models/simulate_stock_request.dart';
import '../../models/api_models/start_trading_request.dart';
import '../../widgets/bottom_nav_bar.dart';
import '../../widgets/custom_alert_dialog1.dart';
import '../../widgets/custom_home_app_bar.dart';
import '../../widgets/ladder_tab.dart';
import '../../widgets/nav_drawer.dart';
import '../../widgets/replicate_trade_custom_dialog.dart';

import 'activity_tab.dart';
import 'orders_tab.dart';

import 'position_tab.dart';
import 'trade_tab.dart';

class MainPage extends StatefulWidget {
  final bool initiallyExpanded;
  final bool goT0LadderTab;
  final bool enableBackButton;
  final double stepSize;
  final bool enableMenuButton;
  final Function? updateIndex;
  final int goToIndex;

  const MainPage(
      {super.key,
      this.data,
      this.initiallyExpanded = true,
      this.goT0LadderTab = false,
      this.updateIndex,
      this.enableBackButton = true,
      this.enableMenuButton = true,
      this.stepSize = 0,
      this.goToIndex = 0});

  final dynamic data;
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  GLobalStateProvider? globalStateProvider;

  bool isError = false;
  bool isColor = false;
  VoidCallback? _getLadderDataRequest;
  String dropdownvalue = 'Sort by Date';
  List<String> list = <String>[
    'Sort by Date',
    'Sort by Alphabet',
  ];
  final List<Color> gradientColors = [
    Colors.white,
    Colors.black38,
  ];

  late final MainPageModels data;
  Timer? simulationTimmer;
  // bool? tradingStatus;
  void getLadderDataRequest(VoidCallback fun) {
    _getLadderDataRequest = fun;
  }

  void _triggerDrawer() {
    print("object786");
    _key.currentState!.openDrawer();
    // Scaffold.of(context).openDrawer();
    // if (Scaffold.of(context).isDrawerOpen) {
    //   print("object786687");
    //   Scaffold.of(context).closeDrawer();
    // } else {
    //   print("object123");
    //   Scaffold.of(context).openDrawer();
    // }
  }

  // IO.Socket socket =
  //     IO.io('wss://dduat.virtualglobetechnology.com', <String, dynamic>{
  //   'transports': ['websocket'],
  //   'autoConnect': true
  // });

  // void listenSocketData() {
  //   socket.on(
  //     "loginResponse",
  //     (data) {
  //       print("objecttest:${data}");
  //       // final temp = json.decode(data);
  //       print("fronea:${data["message"]}");
  //       if (data["error"] == false) {
  //         for (var i = 0; i < ladderlist.length; i++) {
  //           for (var j = 0;
  //               j < (ladderlist[i]["Data"] as List<LadderListModel>).length;
  //               j++) {
  //             socket.on(ladderlist[i]["Title"], (stockData3) {
  //               try {
  //                 print("parasdn${stockData3}");
  //                 // var tempPrice = json.decode(stockData3);
  //                 if (mounted) {
  //                   setState(() {
  //                     (ladderlist[i]["Data"] as List<LadderListModel>)[j]
  //                         .currentPrice = double.tryParse(
  //                             stockData3["currentPrice"].toString()) ??
  //                         0.0;
  //                   });
  //                 }
  //               } catch (e) {
  //                 print(e.toString());
  //               }
  //             });
  //           }
  //         }
  //       }
  //     },
  //   );
  // }

  // Future<void> initSocket() async {
  //   print("mvakns");
  //   try {
  //     print("hjgvuvjvo1:");
  //     socket.connect();
  //     print("hjgvuvjvo2:");
  //     socket.onConnect((data) {
  //       print("hjgvuvjvo3:");
  //       listenSocketData();
  //       print("hjgvuvjvo4:");
  //       Future.delayed(Duration(seconds: 1)).then((value) {
  //         print("hjgvuvjvo5:");
  //         startSimulation();
  //       });
  //     });
  //   } catch (e) {
  //     print("don3${e.toString()}");
  //   }
  // }

  // void incrementPrice() {
  //   for (var i = 0; i < ladderlist.length; i++) {
  //     for (var j = 0;
  //         j < (ladderlist[i]["Data"] as List<LadderListModel>).length;
  //         j++) {
  //       socket
  //           .emit("incrManualStockPrice", {"stockId": ladderlist[i]["Title"]});
  //     }
  //   }
  // }

  // void decrementPrice() {
  //   for (var i = 0; i < ladderlist.length; i++) {
  //     for (var j = 0;
  //         j < (ladderlist[i]["Data"] as List<LadderListModel>).length;
  //         j++) {
  //       socket
  //           .emit("decrManualStockPrice", {"stockId": ladderlist[i]["Title"]});
  //     }
  //   }
  // }

  // Future<void> startSimulation() async {
  //   print("object");
  //   try {
  //     final pref = await SharedPreferences.getInstance();
  //     print("grfeasd${pref.getInt("reg_id")}");
  //     socket.emit("userLogin", {"userId": "35"});
  //     socket.emit("startTrading");
  //     // for (var i = 0; i < ladderlist.length; i++) {
  //     //   for (var j = 0;
  //     //       j < (ladderlist[i]["Data"] as List<LadderListModel>).length;
  //     //       j++) {
  //     //     socket
  //     //         .emit("getStockPriceManual", {"stockId": ladderlist[i]["Title"]});
  //     //   }
  //     // }
  //   } catch (e) {
  //     print("don1${e.toString()}");
  //   }
  // }

  Future<void> simulation(
      bool increment, String stockId, BuildContext context) async {
    try {
      await ApiDataProvider()
          .simulateStock(SimulateStockRequest(
        increment: increment,
        stockId: stockId,
      ))
          .then((res) {
        if (res?.status == false) {
          return showCustomAlertDialogFromHelper(context, res?.msg ?? "");
        }
      });
    } catch (e) {
      showCustomAlertDialogFromHelper(context, e.toString());
    }
  }

  Widget rebalanceFrequency() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 0,
      ),
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 0.8),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(
            width: 5,
          ),
          Center(
            child: Theme(
              data: Theme.of(context).copyWith(
                canvasColor: Colors.black87,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  alignment: Alignment.center,
                  value: dropdownvalue,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                  ),
                  menuMaxHeight: 150,
                  autofocus: true,
                  isDense: false,
                  borderRadius: BorderRadius.circular(12),
                  elevation: 5,
                  items: list.map((String items) {
                    return DropdownMenuItem(
                      value: items,
                      child: Text(
                        items,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      dropdownvalue = newValue!;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List mainPageList = [];

  static List<MainPageModels> ordersPageList = [
    MainPageModels(
        title: "HDFCBANK",
        units: 25,
        value1: "0.96",
        value2: " 334.75",
        subtitle: "Buy Entry@131.900->132.253",
        description1: "TP:- SL:- TS:-",
        description2: "Expires: 17-Jan_2023 10:18:05 AM",
        description3: "Ticket Number 5904",
        trailingcolor: Colors.white),
    MainPageModels(
        title: "AXISBANK",
        units: 12,
        value1: "0.66",
        value2: " 234.75",
        subtitle: "Buy Entry@131.900->132.253",
        description1: "TP:- SL:- TS:-",
        description2: "Expires: 17-Jan_2023 10:18:05 AM",
        description3: "Ticket Number 5904",
        trailingcolor: Colors.white),
    MainPageModels(
        title: "INDUSBANK",
        value1: "0.96",
        units: 12,
        value2: " 334.75",
        subtitle: "Buy Entry@131.900->132.253",
        description1: "TP:- SL:- TS:-",
        description2: "Expires: 17-Jan_2023 10:18:05 AM",
        description3: "Ticket Number 5904",
        trailingcolor: Colors.white),
  ];

  void confirmReplicateTrade(MainPageModels mainPageModels) {
    setState(() {
      ordersPageList.insert(0, mainPageModels);
      (mainPageList[0]["Data"] as List).insert(0, mainPageModels);
      _tabController.index = 1;
    });
  }

  final List<Tab> _tabs = [
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Trades"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Orders"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Positions"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Activities"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Ladders"))),
  ];

  late TabController _tabController;

  List ladderlist = [];
  List ladderlist1 = [];

  void getLadderData(void Function(void Function()) updateDialogUi) {
    if (mounted) {
      updateDialogUi(() {
        ladderlist.clear();
      });
    }
    ApiDataProvider().getLadder().then((res) {
      if (mounted) {
        updateDialogUi(() {
          if (res?.status == true && res?.data != null) {
            for (var i in res!.data!) {
              List<LadderListModel> ladderListData = [];
              if (i.ladderData != null) {
                for (var j in i.ladderData!) {
                  ladderListData.add(LadderListModel(
                    initialPurchasePrice: j.ladInitialPurchasePrice ?? 0.0,
                    ladCostForAllStock: j.ladCostForAllStock ?? 0.0,
                    ladCostForNewStock: j.ladCostForNewStock ?? 0.0,
                    ladName: j.ladLadderName.toString(),
                    ladStockName: j.ladStockName.toString(),
                    stockBoughtAfterInitialPurchase:
                        j.ladStocksBoughtAfterInitalPurchase ?? 0.0,
                    ladderId: j.ladId ?? 0,
                    title: j.ladStockName.toString(),
                    status: j.ladStatus.toString() == "INACTIVE"
                        ? "Inactive Ladder"
                        : "Active Ladder",
                    subTitle: j.ladLadderName.toString(),
                    trailingcolor: Colors.green,
                    allocatedCash: j.ladAllowcatedCash ?? 0.0,
                    cashForladder: j.ladCash ?? 0.0,
                    currentPrice: j.ladInitialPurchasePrice ?? 0.0,
                    defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                    iBq: j.ladInitialBuyQuantity ?? 0,
                    initialPurchaseCost: j.ladInitialPurchaseCost ?? 0.0,
                    maxPurchaseCost: j.ladMaxPurchaseCost ?? 0.0,
                    minimumPrice: j.ladMinimumPrice ?? 0.0,
                    targetPrice: j.ladTargetPrice ?? 0.0,
                    stepSize: j.ladStepSize ?? 0.0,
                    reinvestProfit: j.ladReinvestProfit ?? false,
                    isVisible: false,
                    marketOrder: j.ladMarketOrder ?? false,
                    tradePrice: j.ladInitialPurchasePrice ?? 0.0,
                  ));
                }
              }
              ladderlist.add(
                {
                  "Title": i.stockName,
                  "SelectedFilterOption": "both",
                  "Data": ladderListData,
                },
              );
            }
          }
        });
      }
    });
  }

  Future<bool> initialGetLadderData() async {
    if (mounted) {
      setState(() {
        ladderlist.clear();
      });

      ApiDataProvider().getLadder().then((res) {
        if (mounted) {
          if (res?.status == true && res?.data != null) {
            for (var i in res!.data!) {
              List<LadderListModel> ladderListData = [];
              if (i.ladderData != null) {
                for (var j in i.ladderData!) {
                  ladderListData.add(LadderListModel(
                    initialPurchasePrice: j.ladInitialPurchasePrice ?? 0.0,
                    ladCostForAllStock: j.ladCostForAllStock ?? 0.0,
                    ladCostForNewStock: j.ladCostForNewStock ?? 0.0,
                    ladName: j.ladLadderName.toString(),
                    ladStockName: j.ladStockName.toString(),
                    stockBoughtAfterInitialPurchase:
                        j.ladStocksBoughtAfterInitalPurchase ?? 0.0,
                    ladderId: j.ladId ?? 0,
                    title: j.ladStockName.toString(),
                    status: j.ladStatus.toString() == "INACTIVE"
                        ? "Inactive Ladder"
                        : "Active Ladder",
                    subTitle: j.ladLadderName.toString(),
                    trailingcolor: Colors.green,
                    allocatedCash: j.ladAllowcatedCash ?? 0.0,
                    cashForladder: j.ladCash ?? 0.0,
                    currentPrice: j.ladInitialPurchasePrice ?? 0.0,
                    defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                    iBq: j.ladInitialBuyQuantity ?? 0,
                    initialPurchaseCost: j.ladInitialPurchaseCost ?? 0.0,
                    maxPurchaseCost: j.ladMaxPurchaseCost ?? 0.0,
                    minimumPrice: j.ladMinimumPrice ?? 0.0,
                    targetPrice: j.ladTargetPrice ?? 0.0,
                    stepSize: j.ladStepSize ?? 0.0,
                    reinvestProfit: j.ladReinvestProfit ?? false,
                    isVisible: false,
                    marketOrder: j.ladMarketOrder ?? false,
                    tradePrice: j.ladInitialPurchasePrice ?? 0.0,
                  ));
                }
              }
              setState(() {
                ladderlist.add(
                  {
                    "Title": i.stockName,
                    "SelectedFilterOption": "both",
                    "Data": ladderListData,
                  },
                );
              });
            }
            return true;
          } else {
            return false;
          }
        }
      });
    }
    return false;
  }

  Future<void> getSimulationLadderData() async {
    if (mounted) {
      setState(() {
        ladderlist.clear();
      });
    }
    await ApiDataProvider().getLadder().then((res) {
      if (res?.status == true && res?.data != null) {
        if (res!.data!.isEmpty) {
          if (mounted) {
            setState(() {
              isError = true;
            });
          }
          return;
        }
        for (var i in res.data!) {
          List<LadderListModel> ladderListData = [];
          if (i.ladderData != null) {
            for (var j in i.ladderData!) {
              ladderListData.add(LadderListModel(
                initialPurchasePrice: j.ladInitialPurchasePrice ?? 0.0,
                ladCostForAllStock: j.ladCostForAllStock ?? 0.0,
                ladCostForNewStock: j.ladCostForNewStock ?? 0.0,
                ladName: j.ladLadderName.toString(),
                ladStockName: j.ladStockName.toString(),
                stockBoughtAfterInitialPurchase:
                    j.ladStocksBoughtAfterInitalPurchase ?? 0.0,
                ladderId: j.ladId ?? 0,
                title: j.ladStockName.toString(),
                status: j.ladStatus.toString() == "INACTIVE"
                    ? "Inactive Ladder"
                    : "Active Ladder",
                subTitle: j.ladLadderName.toString(),
                trailingcolor: Colors.green,
                allocatedCash: j.ladAllowcatedCash ?? 0.0,
                cashForladder: j.ladCash ?? 0.0,
                currentPrice: j.ladInitialPurchasePrice ?? 0.0,
                defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                iBq: j.ladInitialBuyQuantity ?? 0,
                initialPurchaseCost: j.ladInitialPurchaseCost ?? 0.0,
                maxPurchaseCost: j.ladMaxPurchaseCost ?? 0.0,
                minimumPrice: j.ladMinimumPrice ?? 0.0,
                targetPrice: j.ladTargetPrice ?? 0.0,
                stepSize: j.ladStepSize ?? 0.0,
                reinvestProfit: j.ladReinvestProfit ?? false,
                isVisible: false,
                marketOrder: j.ladMarketOrder ?? false,
                tradePrice: j.ladInitialPurchasePrice ?? 0.0,
              ));
            }
          }
          if (mounted) {
            setState(() {
              ladderlist.add(
                {
                  "Title": i.stockName,
                  "SelectedFilterOption": "both",
                  "Data": ladderListData,
                },
              );
            });
          }
        }
        // widget.initSocket();
      }
    });
  }

  Future<void> getTradingStatus() async {
    setState(() {
      globalStateProvider?.updateTradingStatus(null);
    });
    final res = await ApiDataProvider().getStartTrading();
    if (res?.status == true) {
      print("terse ${res?.data?.regTradingStatus}");
      if (mounted) {
        setState(() {
          globalStateProvider?.updateTradingStatus(res?.data?.regTradingStatus);
          globalStateProvider
              ?.updateSimulationVisibility(res!.data!.regTradingStatus!);
        });
      }
      globalStateProvider
          ?.updateSimulationVisibility(res!.data!.regTradingStatus!);
    }
    final tempIndex = _tabController.index;
    setState(() {
      _tabController.index = 0;
      _tabController.index = tempIndex;
    });
    // for (var i = 0; i < 2000000000000; i++) {
    //   setState(() {});
    // }
    print("count");
    // await Future.delayed(Duration(seconds: 3));
    // setState(() {
    //   tradingStatus = false;
    // });
    // await Future.delayed(Duration(seconds: 1));
    // setState(() {});
    // await Future.delayed(Duration(seconds: 3));
    // setState(() {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("nitship is");
  }

  @override
  void initState() {
    print("khauf");
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    customInitState();
  }

  Future<void> customInitState() async {
    await getTradingStatus();
    bool ladderLoaded = await initialGetLadderData();
    if (ladderLoaded) {
      setState(() {
        ladderDataNotLoaded = false;
      });
    }
    _onItemTapped(widget.goToIndex);
    if (widget.goT0LadderTab) {
      _onItemTapped(4);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    simulationTimmer?.cancel();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _tabController.index = index;
    });
  }

  Widget firstTab() {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Theme(
                data: ThemeData(unselectedWidgetColor: Colors.white),
                child: ExpansionTile(
                  initiallyExpanded: widget.initiallyExpanded,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        mainPageList[index]["Title"] as String,
                        style: const TextStyle(color: Colors.white),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            if (mainPageList[index]["SelectedFilterOption"] ==
                                "both") {
                              mainPageList[index]["SelectedFilterOption"] =
                                  "automated";
                            } else if (mainPageList[index]
                                    ["SelectedFilterOption"] ==
                                "automated") {
                              mainPageList[index]["SelectedFilterOption"] =
                                  "manual";
                            } else {
                              mainPageList[index]["SelectedFilterOption"] =
                                  "both";
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 10),
                          decoration: BoxDecoration(
                              border: Border.all(
                                color: mainPageList[index]
                                            ["SelectedFilterOption"] ==
                                        "both"
                                    ? Colors.green
                                    : mainPageList[index]
                                                ["SelectedFilterOption"] ==
                                            "automated"
                                        ? Colors.orange
                                        : Colors.blue,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20))),
                          child: Text(
                            mainPageList[index]["SelectedFilterOption"] ==
                                    "both"
                                ? "Both"
                                : mainPageList[index]["SelectedFilterOption"] ==
                                        "automated"
                                    ? "Auto"
                                    : "Manual",
                            style: TextStyle(
                              color: mainPageList[index]
                                          ["SelectedFilterOption"] ==
                                      "both"
                                  ? Colors.green
                                  : mainPageList[index]
                                              ["SelectedFilterOption"] ==
                                          "automated"
                                      ? Colors.orange
                                      : Colors.blue,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  children: [
                    for (var i = 0;
                        i < (mainPageList[index]["Data"]).length;
                        i++)
                      if (mainPageList[index]["SelectedFilterOption"] ==
                              "both" ||
                          mainPageList[index]["SelectedFilterOption"] ==
                              (mainPageList[index]["Data"]
                                      as List<MainPageModels>)[i]
                                  .tradeModes)
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (mounted) {
                                  setState(() {
                                    ((mainPageList[index]["Data"] as List)[i]
                                            as MainPageModels)
                                        .isVisible = !((mainPageList[index]
                                                ["Data"] as List)[i]
                                            as MainPageModels)
                                        .isVisible;
                                  });
                                }
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.only(left: 20, right: 20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Row(
                                            children: [
                                              Text(
                                                "${((mainPageList[index]["Data"] as List)[i] as MainPageModels).title}  ${((mainPageList[index]["Data"] as List)[i] as MainPageModels).units} UNITS",
                                                style: const TextStyle(
                                                  fontSize: 20,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              // const SizedBox(
                                              //   width: 5,
                                              // ),
                                              Text(
                                                ((mainPageList[index]["Data"]
                                                                    as List)[i]
                                                                as MainPageModels)
                                                            .tradeModes ==
                                                        "automated"
                                                    ? "(A)"
                                                    : "(M)",
                                                style: TextStyle(
                                                  color: mainPageList[index][
                                                              "SelectedFilterOption"] ==
                                                          "automated"
                                                      ? Colors.orange
                                                      : mainPageList[index][
                                                                  "SelectedFilterOption"] ==
                                                              "manual"
                                                          ? Colors.blue
                                                          : Colors.green,
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            ((mainPageList[index]["Data"]
                                                        as List)[i]
                                                    as MainPageModels)
                                                .value1,
                                            style: TextStyle(
                                              fontSize: 20,
                                              color: ((mainPageList[index]
                                                          ["Data"] as List)[i]
                                                      as MainPageModels)
                                                  .trailingcolor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        ((mainPageList[index]["Data"]
                                                as List)[i] as MainPageModels)
                                            .subtitle,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            ((mainPageList[index]["Data"]
                                                        as List)[i]
                                                    as MainPageModels)
                                                .description2,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white70,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            ((mainPageList[index]["Data"]
                                                        as List)[i]
                                                    as MainPageModels)
                                                .value2,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white70,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (((mainPageList[index]["Data"]
                                            as List)[i] as MainPageModels)
                                        .isVisible)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              side: const BorderSide(
                                                color: Color(0xFF0099CC),
                                              ),
                                            ),
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        ModifyTradesPage(
                                                      mainPageModels:
                                                          ((mainPageList[index]
                                                                      ["Data"]
                                                                  as List)[i]
                                                              as MainPageModels),
                                                    ),
                                                  ));
                                            },
                                            child: const Text("Modify"),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    const CustomAlertDialog(),
                                              );
                                            },
                                            child: const Text("Reduce"),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.red),
                                            onPressed: () {
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    CustomAlertDialog1(
                                                  mainPageModels:
                                                      ((mainPageList[index]
                                                                  ["Data"]
                                                              as List)[i]
                                                          as MainPageModels),
                                                ),
                                              );
                                            },
                                            child: const Text("Close"),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    Colors.deepPurpleAccent),
                                            onPressed: () async {
                                              final temp = (mainPageList[index]
                                                      ["Data"] as List)[i]
                                                  as MainPageModels;
                                              final temp1 = MainPageModels(
                                                title: temp.title,
                                                units: temp.units,
                                                trailingcolor:
                                                    temp.trailingcolor,
                                                description1: temp.description1,
                                                description2: temp.description2,
                                                description3: temp.description3,
                                                subtitle: temp.subtitle,
                                                isVisible: temp.isVisible,
                                                routes: temp.routes,
                                                tradeModes: temp.tradeModes,
                                                type: temp.type,
                                                value1: temp.value1,
                                                value2: temp.value2,
                                              );
                                              final result = await showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    ReplicateTradeCustomDialog(
                                                  data: temp1,
                                                  replicateFunction:
                                                      confirmReplicateTrade,
                                                ),
                                              );
                                              setState(() {
                                                data = result as MainPageModels;
                                              });
                                            },
                                            child: const Text("Replicate"),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            const Divider(
                              height: 20,
                              thickness: 1,
                              color: Colors.white54,
                              indent: 15,
                              endIndent: 15,
                            )
                          ],
                        ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) => const Divider(
              color: Colors.white70,
            ),
            itemCount: mainPageList.length,
          ),
        ),
      ],
    );
  }

  Widget sellBuyContainer(String info, String text) {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(right: 5),
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          decoration: BoxDecoration(
            color: (info == "SELL")
                ? const Color.fromARGB(255, 228, 40, 27)
                : const Color.fromARGB(255, 1, 182, 7),
            borderRadius: const BorderRadius.all(
              Radius.circular(5),
            ),
          ),
          child: Text(
            info,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  bool ladderDataNotLoaded = true;
  List<MainPageModels> tempList = [];
  void getTradesData() {
    ApiDataProvider().getAllTempExecutedTrad().then((res) {
      if (res?.status == true) {
        for (var i = 0; i < res!.data!.length; i++) {
          final stockName = res.data?[i].tradStockName;
          final tradList = [];
          for (var j = 0; j < res.data![i].trads!.length; j++) {
            print("decku$res.data?[i].trads?[j].tradStatus");
            tradList.add(
              MainPageModels(
                // symSecuiritySymbol: res.data![i].trads[j].s,
                title: "BSE ${res.data![i].trads![j].tradLadStockName}",
                tradeModes: "manual",
                units: res.data![i].trads![j].tradIbq! +
                    res.data![i].trads![j].tradDefaultBuySellQty!,
                value2: res.data![i].trads![j].tradCurrentPrice.toString(),
                value1: (res.data![i].trads![j].tradStepSize! *
                        res.data![i].trads![j].tradCurrentPrice!)
                    .toStringAsFixed(2),
                subtitle: "LONG@ ₹${res.data![i].trads![j].tradCurrentPrice}",
                description1: "BSE:${res.data![i].tradStockName}",
                description2: "TP:- SL:- TS:-",
                trailingcolor: Colors.greenAccent,
              ),
            );
          }
          mainPageList.add({
            "Title": stockName,
            "SelectedFilterOption": "both",
            "Data": tradList
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    globalStateProvider ??= Provider.of<GLobalStateProvider>(context);
    print("context12: ");
    // customInitState();
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        key: _key,
        drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
        // floatingActionButton: _tabController.index == 4
        //     ? FloatingActionButton.extended(
        //         backgroundColor: const Color(0xff2596be),
        //         elevation: 20,
        //         onPressed: () {
        //           if (widget.enableBackButton == false &&
        //               widget.enableMenuButton == true) {
        //             Navigator.pushReplacement(
        //                 context,
        //                 MaterialPageRoute(
        //                   builder: (context) => const BottomNavigationbar(
        //                     switchIndex: 1,
        //                   ),
        //                 ));
        //           }
        //           if (widget.enableBackButton == true &&
        //               widget.enableMenuButton == false) {
        //             Navigator.of(context).pop("Home");
        //           }
        //         },
        //         label: const Text("Add New Ladder"),
        //       )
        //     : null,
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60.0),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                          left: 20, right: 20, top: 0, bottom: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton.icon(
                            icon: const Icon(Icons.edit_document,
                                color: Colors.cyan),
                            onPressed: () {
                              ladderDataNotLoaded = true;
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return StatefulBuilder(
                                      builder: (context, localSetState) {
                                        if (ladderDataNotLoaded) {
                                          ladderDataNotLoaded = false;
                                          getLadderData(localSetState);
                                        }
                                        return AlertDialog(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(7),
                                            side: const BorderSide(
                                              color: Colors.white,
                                              width: 1,
                                            ),
                                          ),
                                          actionsAlignment:
                                              MainAxisAlignment.center,
                                          backgroundColor:
                                              const Color(0xFF15181F),
                                          title: const Text(
                                            "Download As CSV",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          content: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Text(
                                                "Dear user you will recieve a CSV file in your email with detailed information of the following data:\n",
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                              const SizedBox(height: 5),
                                              if (ladderlist.isEmpty)
                                                const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                )
                                              else
                                                for (var i = 0;
                                                    i < ladderlist.length;
                                                    i++) ...[
                                                  Text(
                                                    ladderlist[i]["Title"]
                                                        .toString(),
                                                    style: const TextStyle(
                                                        color:
                                                            Colors.cyanAccent,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  for (var j in ladderlist[i]
                                                          ["Data"]
                                                      as List<
                                                          LadderListModel>) ...[
                                                    Text(
                                                      "${ladderlist[i]["Title"]} ${j.subTitle}",
                                                      style: const TextStyle(
                                                          color: Colors.white),
                                                    ),
                                                    const SizedBox(height: 5),
                                                  ],
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                ],
                                            ],
                                          ),
                                          actions: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    margin:
                                                        const EdgeInsets.all(5),
                                                    child: ElevatedButton(
                                                      style: OutlinedButton
                                                          .styleFrom(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                        ),
                                                        side: const BorderSide(
                                                          color:
                                                              Color(0xFF0099CC),
                                                        ),
                                                      ),
                                                      onPressed: () async {
                                                        await ApiDataProvider()
                                                            .downloadAsCSV()
                                                            .then((res) {
                                                          if (res?.status ==
                                                              true) {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            Fluttertoast.showToast(
                                                                msg:
                                                                    "${res?.msg}",
                                                                toastLength: Toast
                                                                    .LENGTH_SHORT,
                                                                backgroundColor:
                                                                    Colors
                                                                        .green,
                                                                textColor:
                                                                    Colors
                                                                        .white,
                                                                fontSize: 16.0);
                                                          }
                                                        });
                                                      },
                                                      child: const Text('Ok'),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Container(
                                                    margin:
                                                        const EdgeInsets.all(5),
                                                    child: OutlinedButton(
                                                      style: OutlinedButton
                                                          .styleFrom(
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(5),
                                                        ),
                                                        side: const BorderSide(
                                                          color:
                                                              Color(0xFF0099CC),
                                                        ),
                                                      ),
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: const Text(
                                                        'Cancel',
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFF0099CC)),
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            )
                                          ],
                                        );
                                      },
                                    );
                                  }

                                  // }
                                  );
                            },
                            label: const Text(
                              "Download CSV",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.cyanAccent,
                              ),
                            ),
                          ),
                          TextButton.icon(
                            icon: const Icon(
                              Icons.expand,
                              color: Colors.cyan,
                              size: 21,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                              Future.delayed(Duration.zero).then((value) {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => BottomNavigationbar(
                                      enableBackButton: false,
                                      enableMenuButton: true,
                                      updateIndex: widget.updateIndex,
                                      switchIndex: 3,
                                      goToIndex: _tabController.index,
                                      initiallyExpanded:
                                          !widget.initiallyExpanded,
                                    ),
                                  ),
                                );
                              });
                            },
                            label: Text(
                              widget.initiallyExpanded
                                  ? "Collapse All"
                                  : "Expand All",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.cyanAccent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                          left: 20, right: 10, top: 0, bottom: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (globalStateProvider?.simulationVisibility ==
                              true) ...[
                            Expanded(
                              child: Row(
                                children: [
                                  const Text(
                                    "Tick By Tick Simulation",
                                    style: TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.amber,
                                    onTap: () async {
                                      await getSimulationLadderData();
                                      await simulation(
                                          true,
                                          ((ladderlist.first["Data"] as List)
                                                  .first as LadderListModel)
                                              .ladStockName,
                                          context);
                                      Navigator.of(context)
                                          .pushReplacement(MaterialPageRoute(
                                        builder: (context) {
                                          return BottomNavigationbar(
                                            enableBackButton: false,
                                            enableMenuButton: true,
                                            switchIndex: 3,
                                            goToIndex: _tabController.index,
                                          );
                                        },
                                      ));
                                    },
                                    child: Icon(
                                      Icons.arrow_upward,
                                      color: isColor == true
                                          ? Colors.cyan
                                          : Colors.cyan,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.amber,
                                    onTap: () async {
                                      await getSimulationLadderData();
                                      await simulation(
                                          false,
                                          ((ladderlist.first["Data"] as List)
                                                  .first as LadderListModel)
                                              .ladStockName,
                                          context);
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return BottomNavigationbar(
                                              enableBackButton: false,
                                              enableMenuButton: true,
                                              switchIndex: 3,
                                              goToIndex: _tabController.index,
                                            );
                                          },
                                        ),
                                      );
                                    },
                                    child: Icon(Icons.arrow_downward,
                                        color: Colors.cyan),
                                  )
                                ],
                              ),
                            ),
                          ],
                          _tabController.index == 4
                              ? Expanded(
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 20),
                                    child: Align(
                                      alignment: Alignment.topRight,
                                      child: globalStateProvider
                                                  ?.tradingStatus ==
                                              null
                                          ? const SizedBox(
                                              height: 15,
                                              width: 15,
                                              child:
                                                  CircularProgressIndicator(),
                                            )
                                          : globalStateProvider
                                                      ?.tradingStatus ==
                                                  true
                                              ? ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                    backgroundColor: Colors.red,
                                                    textStyle: const TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      globalStateProvider
                                                          ?.updateTradingStatus(
                                                              null);
                                                    });
                                                    ApiDataProvider()
                                                        .startTrading(
                                                      StartTradingRequest(
                                                        actTradingStatus: false,
                                                      ),
                                                    )
                                                        .then((res) {
                                                      globalStateProvider
                                                          ?.updateSimulationVisibility(
                                                              false);
                                                      getTradingStatus();
                                                    });
                                                  },
                                                  child: const Text(
                                                    "Stop Trading",
                                                  ),
                                                )
                                              : ladderlist.isEmpty
                                                  ? const SizedBox()
                                                  : ElevatedButton(
                                                      onPressed: () {
                                                        setState(() {
                                                          globalStateProvider
                                                              ?.updateTradingStatus(
                                                                  null);
                                                        });
                                                        ApiDataProvider()
                                                            .startTrading(
                                                          StartTradingRequest(
                                                            actTradingStatus:
                                                                true,
                                                          ),
                                                        )
                                                            .then((res) {
                                                          setState(() {
                                                            // _tabController.index = 3;
                                                            globalStateProvider
                                                                ?.updateSimulationVisibility(
                                                                    true);
                                                          });
                                                          if (res?.status ==
                                                              false) {
                                                            showCustomAlertDialogFromHelper(
                                                                context,
                                                                res?.msg ?? "");
                                                            getTradingStatus();
                                                          } else {
                                                            getTradingStatus();
                                                          }
                                                        });
                                                      },
                                                      child: const Text(
                                                        "Start Trading",
                                                      ),
                                                    ),
                                    ),
                                  ),
                                )
                              : Container(),
                        ],
                      ),
                    ),
                    TabBar(
                      isScrollable: true,
                      indicatorPadding: EdgeInsets.zero,
                      labelPadding: const EdgeInsets.symmetric(horizontal: 0),
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      onTap: (value) {
                        setState(() {
                          _tabController.index = value;
                        });
                        if (value == 4) {
                          print('Value: $value');
                          if (_getLadderDataRequest != null) {
                            print("get ladder data");
                            _getLadderDataRequest!();
                            Future.delayed(const Duration(milliseconds: 100))
                                .then((value) =>
                                    setState(_getLadderDataRequest!));
                          }
                        }
                      },
                      // isScrollable: true,
                      controller: _tabController,
                      tabs: _tabs,
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _tabController,
                        physics: NeverScrollableScrollPhysics(),
                        dragStartBehavior: DragStartBehavior.down,
                        children: [
                          const TradesTab(),
                          const OrdersTab(),
                          const PositionsTab(),
                          const ActivityTab(),
                          LadderTab(
                              initiallyExpanded: widget.initiallyExpanded,
                              ladderlist: ladderlist1,
                              ladderDataRequest: getLadderDataRequest),
                          // const FavoriteTab()
                        ],
                      ),
                    ),
                    Container(
                        margin: EdgeInsets.only(right: 10, top: 10, bottom: 5),
                        alignment: Alignment.bottomRight,
                        child: _tabController.index == 4
                            ? FloatingActionButton.extended(
                                label: const Text("Add New Ladder"),
                                backgroundColor: const Color(0xff2596be),
                                elevation: 20,
                                onPressed: () {
                                  if (widget.enableBackButton == false &&
                                      widget.enableMenuButton == true) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const BottomNavigationbar(
                                          switchIndex: 1,
                                        ),
                                      ),
                                    );
                                  }
                                  if (widget.enableBackButton == true &&
                                      widget.enableMenuButton == false) {
                                    Navigator.of(context).pop("Home");
                                  }
                                },
                              )
                            : null),
                  ],
                ),
              ),
              if (widget.enableBackButton == false &&
                  widget.enableMenuButton == true)
                CustomHomePageAppBar(
                  leadingAction: _triggerDrawer,
                ),
              if (widget.enableBackButton == true &&
                  widget.enableMenuButton == false)
                const CustomAppBar()
            ],
          ),
        ),
      ),
    );
  }
}
