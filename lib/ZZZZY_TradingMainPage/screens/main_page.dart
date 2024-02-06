import 'dart:async';

import '../../reusableConstantServices/notknown/helper.dart';
import '../../AB_ladder/models/ladder_list_model.dart';
import '../../ZZZZZ_notUsed/models/main_page_models.dart';
// import 'package:dozen_diamond/screens/new_screens/modify_trades.dart';
// import 'package:dozen_diamond/widgets/custom_alert_dialog.dart';
import '../../ZB_accountInfoBar/widgets/custom_app_bar.dart';
import '../../AB_ladder/widgets/ladder_csv_confirm_dialog.dart';
import '../../AD_orders/widgets/order_csv_confirm_dialog.dart';
import '../../AA_positions/widgets/position_csv_confirm_dialog.dart';
import '../../AC_trades/widgets/trade_csv_confirm_dialog.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../ZY_backendConnection/stateManagement/api_data_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../ZZZZY_tradingMainPage/stateManagement/global_state_provider.dart';
import '../../ZS_simulate/models/simulate_stock_request.dart';
import '../../ZZZZY_tradingMainPage/models/start_trading_request.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
// import '../../widgets/custom_alert_dialog1.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../AB_ladder/widgets/ladder_tab.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
// import '../../widgets/replicate_trade_custom_dialog.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';

import '../../AE_Activity/screens/activity_tab.dart';
import '../../AD_orders/screens/orders_tab.dart';

import '../../AA_positions/screens/position_tab.dart';
import '../../AC_trades/screens/trade_tab.dart';

class MainPage extends StatefulWidget {
  final bool initiallyExpanded;
  final bool goT0LadderTab;
  final bool enableBackButton;
  final double stepSize;
  final bool enableMenuButton;
  final Function? updateIndex;
  final int goToIndex;
  final String selectedTicker;

  MainPage({
    super.key,
    this.data,
    this.initiallyExpanded = true,
    this.goT0LadderTab = false,
    this.updateIndex,
    this.enableBackButton = true,
    this.enableMenuButton = true,
    this.stepSize = 0,
    this.goToIndex = 0,
    this.selectedTicker = "Select ticker",
  });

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
  bool singleActiveLadder = false;
  final _toggleController = ValueNotifier<bool>(false);
  bool _toggledOption = false;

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

  List<String> activeLadderTickers = ["Select ticker"];
  String? selectedTickerSimulation;

  bool activeLadderListLoading = true;

  late final MainPageModels data;
  Timer? simulationTimmer;
  // bool? tradingStatus;
  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void _triggerDrawer() {
    print("object786");
    _key.currentState!.openDrawer();
  }

  void getLadderDataRequest(VoidCallback fun) {
    _getLadderDataRequest = fun;
  }

  void initState() {
    print("khauf");
    // print("StatusLadder: $singleActiveLadder");
    super.initState();
    _tabController =
        TabController(length: 5, vsync: this, initialIndex: widget.goToIndex);
    selectedTickerSimulation = activeLadderTickers[0];
    getActiveLadderTickers();

    _toggleController.addListener(
      () {
        if (_toggledOption) {
          if (mounted) {
            setState(() {
              _toggledOption = false;
            });
          }
        } else {
          if (mounted) {
            setState(() {
              _toggledOption = true;
            });
          }
        }
      },
    );
    customInitState();
  }

  Future<void> getSingleActiveLadderStatus() async {
    final startTradingResponse = await ApiDataProvider().startTrading(
      StartTradingRequest(
        actTradingStatus: true,
      ),
    );

    if (startTradingResponse != null) {
      if (mounted) {
        setState(() {
          singleActiveLadder = startTradingResponse.status!;
          print("StatusLadder: $singleActiveLadder");
        });
      }
    }
  }

  Future<void> tradingStatusDialog(
    String? msg,
  ) async {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          content: Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  msg!,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          activateAllLadderDialog(context);
                        },
                        child: const Text(
                          "Activate all ladder",
                          style: TextStyle(color: Colors.cyan, fontSize: 16),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          "Ok",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> activateAllLadderDialog(BuildContext context) async {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          content: Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Are you sure you want to activate all ladder ?",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextButton(
                        onPressed: () {
                          ApiDataProvider().activateAllLadder().then((value) {
                            Navigator.pop(context);
                            Fluttertoast.showToast(msg: value!.msg!);
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(builder: (context) {
                              return BottomNavigationbar(
                                enableBackButton: false,
                                enableMenuButton: true,
                                switchIndex: 3,
                                goToIndex: _tabController.index,
                              );
                            }));
                          });
                        },
                        child: const Text(
                          "Proceed",
                          style: TextStyle(color: Colors.cyan, fontSize: 16),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> getActiveLadderTickers() async {
    ApiDataProvider().activeLadderList().then((value) {
      activeLadderTickers += value!.data!;
      selectedTickerSimulation = activeLadderTickers[
          activeLadderTickers.indexOf(widget.selectedTicker)];
      activeLadderListLoading = false;
      _updateState();
    });
  }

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
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content:
                  Text("Target price reached all stocks sold successfully")));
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
            margin: const EdgeInsets.all(10), child: const Text("Positions"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Ladders"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Trades"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Orders"))),
    Tab(
        child: Container(
            margin: const EdgeInsets.all(10), child: const Text("Activities"))),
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
                      initialPurchasePrice:
                          double.tryParse(j.initialPurchasePrice ?? "0.0") ??
                              0.0,
                      ladCostForAllStock:
                          double.tryParse(j.ladCashGainForAllStock ?? "0.0") ??
                              0.0,
                      ladCashGainForNewStock:
                          double.tryParse(j.ladCashGainForNewStock ?? "0.0") ??
                              0.0,
                      ladName: j.ladLadderName.toString(),
                      ladStockName: j.ladStockName.toString(),
                      stockBoughtAfterInitialPurchase:
                          j.ladStocksBoughtAfterInitalPurchase ?? 0,
                      ladderId: j.ladId ?? 0,
                      title: j.ladStockName.toString(),
                      status: j.ladStatus.toString() == "INACTIVE"
                          ? "Inactive Ladder"
                          : "Active Ladder",
                      subTitle: j.ladLadderName.toString(),
                      trailingcolor: Colors.green,
                      ladCashInitialAllocated:
                          double.tryParse(j.ladCashInitialAllocated ?? "0.0") ??
                              0.0,
                      currentPrice:
                          double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                      defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                      iBq: j.ladInitialBuyQuantity ?? 0,
                      ladMaxPurchaseCashGain:
                          double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ??
                              0.0,
                      minimumPrice:
                          double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                      targetPrice: double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                      stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                      reinvestProfit: j.ladReinvestProfit ?? false,
                      isVisible: false,
                      marketOrder: j.ladMarketOrder ?? false,
                      ladCashNeeded: j.ladCashNeeded ?? "",
                      ladCashAllocated: j.ladCashAllocated,
                      ladCashGain: j.ladCashNeeded ?? "0.0",
                      ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                      ladCashAvailable: j.ladAvailableCash ?? "0.0",
                      ladExtraCash: j.ladExtraCash ?? "0.0"));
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
                      initialPurchasePrice:
                          double.tryParse(j.initialPurchasePrice ?? "0.0") ??
                              0.0,
                      ladCostForAllStock:
                          double.tryParse(j.ladCashGainForAllStock ?? "0.0") ??
                              0.0,
                      ladCashGainForNewStock:
                          double.tryParse(j.ladCashGainForNewStock ?? "0.0") ??
                              0.0,
                      ladName: j.ladLadderName.toString(),
                      ladStockName: j.ladStockName.toString(),
                      stockBoughtAfterInitialPurchase:
                          j.ladStocksBoughtAfterInitalPurchase ?? 0,
                      ladderId: j.ladId ?? 0,
                      title: j.ladStockName.toString(),
                      status: j.ladStatus.toString() == "INACTIVE"
                          ? "Inactive Ladder"
                          : "Active Ladder",
                      subTitle: j.ladLadderName.toString(),
                      trailingcolor: Colors.green,
                      ladCashInitialAllocated:
                          double.tryParse(j.ladCashInitialAllocated ?? "0.0") ??
                              0.0,
                      currentPrice:
                          double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                      defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                      iBq: j.ladInitialBuyQuantity ?? 0,
                      ladMaxPurchaseCashGain:
                          double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ??
                              0.0,
                      minimumPrice:
                          double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                      targetPrice: double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                      stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                      reinvestProfit: j.ladReinvestProfit ?? false,
                      isVisible: false,
                      marketOrder: j.ladMarketOrder ?? false,
                      ladCashNeeded: j.ladCashNeeded ?? "",
                      ladCashAllocated: j.ladCashAllocated,
                      ladCashGain: j.ladCashNeeded ?? "0.0",
                      ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                      ladCashAvailable: j.ladAvailableCash ?? "0.0",
                      ladExtraCash: j.ladExtraCash ?? "0.0"));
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
                  initialPurchasePrice:
                      double.tryParse(j.initialPurchasePrice ?? "0.0") ?? 0.0,
                  ladCostForAllStock:
                      double.tryParse(j.ladCashGainForAllStock ?? "0.0") ?? 0.0,
                  ladCashGainForNewStock:
                      double.tryParse(j.ladCashGainForNewStock ?? "0.0") ?? 0.0,
                  ladName: j.ladLadderName.toString(),
                  ladStockName: j.ladStockName.toString(),
                  stockBoughtAfterInitialPurchase:
                      j.ladStocksBoughtAfterInitalPurchase ?? 0,
                  ladderId: j.ladId ?? 0,
                  title: j.ladStockName.toString(),
                  status: j.ladStatus.toString() == "INACTIVE"
                      ? "Inactive Ladder"
                      : "Active Ladder",
                  subTitle: j.ladLadderName.toString(),
                  trailingcolor: Colors.green,
                  ladCashInitialAllocated:
                      double.tryParse(j.ladCashInitialAllocated ?? "0.0") ??
                          0.0,
                  currentPrice: double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                  defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                  iBq: j.ladInitialBuyQuantity ?? 0,
                  ladMaxPurchaseCashGain:
                      double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ?? 0.0,
                  minimumPrice:
                      double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                  targetPrice:
                      double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                  stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                  reinvestProfit: j.ladReinvestProfit ?? false,
                  isVisible: false,
                  marketOrder: j.ladMarketOrder ?? false,
                  ladCashNeeded: j.ladCashNeeded ?? "",
                  ladCashAllocated: j.ladCashAllocated,
                  ladCashGain: j.ladCashNeeded ?? "0.0",
                  ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                  ladCashAvailable: j.ladAvailableCash ?? "0.0",
                  ladExtraCash: j.ladExtraCash ?? "0.0"));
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
      // _tabController.index = 0;
      _tabController.index = tempIndex;
    });
    print("count");
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("nitship is");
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

  // Widget firstTab() {
  //   return Column(
  //     children: [
  //       Expanded(
  //         child: ListView.separated(
  //           itemBuilder: (context, index) {
  //             return Theme(
  //               data: ThemeData(unselectedWidgetColor: Colors.white),
  //               child: ExpansionTile(
  //                 initiallyExpanded: widget.initiallyExpanded,
  //                 title: Row(
  //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                   children: [
  //                     Text(
  //                       mainPageList[index]["Title"] as String,
  //                       style: const TextStyle(color: Colors.white),
  //                     ),
  //                     InkWell(
  //                       onTap: () {
  //                         setState(() {
  //                           if (mainPageList[index]["SelectedFilterOption"] ==
  //                               "both") {
  //                             mainPageList[index]["SelectedFilterOption"] =
  //                                 "automated";
  //                           } else if (mainPageList[index]
  //                                   ["SelectedFilterOption"] ==
  //                               "automated") {
  //                             mainPageList[index]["SelectedFilterOption"] =
  //                                 "manual";
  //                           } else {
  //                             mainPageList[index]["SelectedFilterOption"] =
  //                                 "both";
  //                           }
  //                         });
  //                       },
  //                       child: Container(
  //                         padding: const EdgeInsets.symmetric(
  //                             vertical: 5, horizontal: 10),
  //                         decoration: BoxDecoration(
  //                             border: Border.all(
  //                               color: mainPageList[index]
  //                                           ["SelectedFilterOption"] ==
  //                                       "both"
  //                                   ? Colors.green
  //                                   : mainPageList[index]
  //                                               ["SelectedFilterOption"] ==
  //                                           "automated"
  //                                       ? Colors.orange
  //                                       : Colors.blue,
  //                             ),
  //                             borderRadius:
  //                                 const BorderRadius.all(Radius.circular(20))),
  //                         child: Text(
  //                           mainPageList[index]["SelectedFilterOption"] ==
  //                                   "both"
  //                               ? "Both"
  //                               : mainPageList[index]["SelectedFilterOption"] ==
  //                                       "automated"
  //                                   ? "Auto"
  //                                   : "Manual",
  //                           style: TextStyle(
  //                             color: mainPageList[index]
  //                                         ["SelectedFilterOption"] ==
  //                                     "both"
  //                                 ? Colors.green
  //                                 : mainPageList[index]
  //                                             ["SelectedFilterOption"] ==
  //                                         "automated"
  //                                     ? Colors.orange
  //                                     : Colors.blue,
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //                 children: [
  //                   for (var i = 0;
  //                       i < (mainPageList[index]["Data"]).length;
  //                       i++)
  //                     if (mainPageList[index]["SelectedFilterOption"] ==
  //                             "both" ||
  //                         mainPageList[index]["SelectedFilterOption"] ==
  //                             (mainPageList[index]["Data"]
  //                                     as List<MainPageModels>)[i]
  //                                 .tradeModes)
  //                       Column(
  //                         children: [
  //                           GestureDetector(
  //                             onTap: () {
  //                               if (mounted) {
  //                                 setState(() {
  //                                   ((mainPageList[index]["Data"] as List)[i]
  //                                           as MainPageModels)
  //                                       .isVisible = !((mainPageList[index]
  //                                               ["Data"] as List)[i]
  //                                           as MainPageModels)
  //                                       .isVisible;
  //                                 });
  //                               }
  //                             },
  //                             child: Container(
  //                               margin:
  //                                   const EdgeInsets.only(left: 20, right: 20),
  //                               child: Column(
  //                                 mainAxisAlignment: MainAxisAlignment.start,
  //                                 crossAxisAlignment: CrossAxisAlignment.start,
  //                                 children: [
  //                                   Row(
  //                                     mainAxisAlignment:
  //                                         MainAxisAlignment.spaceBetween,
  //                                     children: [
  //                                       Container(
  //                                         alignment: Alignment.topLeft,
  //                                         child: Row(
  //                                           children: [
  //                                             Text(
  //                                               "${((mainPageList[index]["Data"] as List)[i] as MainPageModels).title}  ${((mainPageList[index]["Data"] as List)[i] as MainPageModels).units} UNITS",
  //                                               style: const TextStyle(
  //                                                 fontSize: 20,
  //                                                 color: Colors.white,
  //                                                 fontWeight: FontWeight.bold,
  //                                               ),
  //                                             ),
  //                                             // const SizedBox(
  //                                             //   width: 5,
  //                                             // ),
  //                                             Text(
  //                                               ((mainPageList[index]["Data"]
  //                                                                   as List)[i]
  //                                                               as MainPageModels)
  //                                                           .tradeModes ==
  //                                                       "automated"
  //                                                   ? "(A)"
  //                                                   : "(M)",
  //                                               style: TextStyle(
  //                                                 color: mainPageList[index][
  //                                                             "SelectedFilterOption"] ==
  //                                                         "automated"
  //                                                     ? Colors.orange
  //                                                     : mainPageList[index][
  //                                                                 "SelectedFilterOption"] ==
  //                                                             "manual"
  //                                                         ? Colors.blue
  //                                                         : Colors.green,
  //                                                 fontSize: 20,
  //                                                 fontWeight: FontWeight.bold,
  //                                               ),
  //                                             ),
  //                                           ],
  //                                         ),
  //                                       ),
  //                                       Container(
  //                                         alignment: Alignment.topLeft,
  //                                         child: Text(
  //                                           ((mainPageList[index]["Data"]
  //                                                       as List)[i]
  //                                                   as MainPageModels)
  //                                               .value1,
  //                                           style: TextStyle(
  //                                             fontSize: 20,
  //                                             color: ((mainPageList[index]
  //                                                         ["Data"] as List)[i]
  //                                                     as MainPageModels)
  //                                                 .trailingcolor,
  //                                             fontWeight: FontWeight.bold,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                   Container(
  //                                     alignment: Alignment.topLeft,
  //                                     child: Text(
  //                                       ((mainPageList[index]["Data"]
  //                                               as List)[i] as MainPageModels)
  //                                           .subtitle,
  //                                       style: const TextStyle(
  //                                         fontSize: 16,
  //                                         color: Colors.white,
  //                                         fontWeight: FontWeight.normal,
  //                                       ),
  //                                     ),
  //                                   ),
  //                                   Row(
  //                                     mainAxisAlignment:
  //                                         MainAxisAlignment.spaceBetween,
  //                                     children: [
  //                                       Container(
  //                                         alignment: Alignment.topLeft,
  //                                         child: Text(
  //                                           ((mainPageList[index]["Data"]
  //                                                       as List)[i]
  //                                                   as MainPageModels)
  //                                               .description2,
  //                                           style: const TextStyle(
  //                                             fontSize: 16,
  //                                             color: Colors.white70,
  //                                             fontWeight: FontWeight.normal,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                       Container(
  //                                         alignment: Alignment.topLeft,
  //                                         child: Text(
  //                                           ((mainPageList[index]["Data"]
  //                                                       as List)[i]
  //                                                   as MainPageModels)
  //                                               .value2,
  //                                           style: const TextStyle(
  //                                             fontSize: 16,
  //                                             color: Colors.white70,
  //                                             fontWeight: FontWeight.normal,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                     ],
  //                                   ),
  //                                   if (((mainPageList[index]["Data"]
  //                                           as List)[i] as MainPageModels)
  //                                       .isVisible)
  //                                     Row(
  //                                       mainAxisAlignment:
  //                                           MainAxisAlignment.spaceBetween,
  //                                       children: [
  //                                         OutlinedButton(
  //                                           style: OutlinedButton.styleFrom(
  //                                             shape: RoundedRectangleBorder(
  //                                               borderRadius:
  //                                                   BorderRadius.circular(5),
  //                                             ),
  //                                             side: const BorderSide(
  //                                               color: Color(0xFF0099CC),
  //                                             ),
  //                                           ),
  //                                           onPressed: () {
  //                                             Navigator.push(
  //                                                 context,
  //                                                 MaterialPageRoute(
  //                                                   builder: (context) =>
  //                                                       ModifyTradesPage(
  //                                                     mainPageModels:
  //                                                         ((mainPageList[index]
  //                                                                     ["Data"]
  //                                                                 as List)[i]
  //                                                             as MainPageModels),
  //                                                   ),
  //                                                 ));
  //                                           },
  //                                           child: const Text("Modify"),
  //                                         ),
  //                                         const SizedBox(
  //                                           width: 5,
  //                                         ),
  //                                         ElevatedButton(
  //                                           onPressed: () {
  //                                             showDialog(
  //                                               context: context,
  //                                               builder: (context) =>
  //                                                   const CustomAlertDialog(),
  //                                             );
  //                                           },
  //                                           child: const Text("Reduce"),
  //                                         ),
  //                                         const SizedBox(
  //                                           width: 5,
  //                                         ),
  //                                         ElevatedButton(
  //                                           style: ElevatedButton.styleFrom(
  //                                               backgroundColor: Colors.red),
  //                                           onPressed: () {
  //                                             showDialog(
  //                                               context: context,
  //                                               builder: (context) =>
  //                                                   CustomAlertDialog1(
  //                                                 mainPageModels:
  //                                                     ((mainPageList[index]
  //                                                                 ["Data"]
  //                                                             as List)[i]
  //                                                         as MainPageModels),
  //                                               ),
  //                                             );
  //                                           },
  //                                           child: const Text("Close"),
  //                                         ),
  //                                         const SizedBox(
  //                                           width: 5,
  //                                         ),
  //                                         ElevatedButton(
  //                                           style: ElevatedButton.styleFrom(
  //                                               backgroundColor:
  //                                                   Colors.deepPurpleAccent),
  //                                           onPressed: () async {
  //                                             final temp = (mainPageList[index]
  //                                                     ["Data"] as List)[i]
  //                                                 as MainPageModels;
  //                                             final temp1 = MainPageModels(
  //                                               title: temp.title,
  //                                               units: temp.units,
  //                                               trailingcolor:
  //                                                   temp.trailingcolor,
  //                                               description1: temp.description1,
  //                                               description2: temp.description2,
  //                                               description3: temp.description3,
  //                                               subtitle: temp.subtitle,
  //                                               isVisible: temp.isVisible,
  //                                               routes: temp.routes,
  //                                               tradeModes: temp.tradeModes,
  //                                               type: temp.type,
  //                                               value1: temp.value1,
  //                                               value2: temp.value2,
  //                                             );
  //                                             final result = await showDialog(
  //                                               context: context,
  //                                               builder: (context) =>
  //                                                   ReplicateTradeCustomDialog(
  //                                                 data: temp1,
  //                                                 replicateFunction:
  //                                                     confirmReplicateTrade,
  //                                               ),
  //                                             );
  //                                             setState(() {
  //                                               data = result as MainPageModels;
  //                                             });
  //                                           },
  //                                           child: const Text("Replicate"),
  //                                         ),
  //                                       ],
  //                                     ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ),
  //                           const Divider(
  //                             height: 20,
  //                             thickness: 1,
  //                             color: Colors.white54,
  //                             indent: 15,
  //                             endIndent: 15,
  //                           )
  //                         ],
  //                       ),
  //                 ],
  //               ),
  //             );
  //           },
  //           separatorBuilder: (context, index) => const Divider(
  //             color: Colors.white70,
  //           ),
  //           itemCount: mainPageList.length,
  //         ),
  //       ),
  //     ],
  //   );
  // }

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

  Widget downloadCsvDialog() {
    return TextButton.icon(
      icon: const Icon(Icons.edit_document, color: Colors.cyan),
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
                      borderRadius: BorderRadius.circular(7),
                      side: const BorderSide(
                        color: Colors.white,
                        width: 1,
                      ),
                    ),
                    actionsAlignment: MainAxisAlignment.center,
                    backgroundColor: const Color(0xFF15181F),
                    title: const Text(
                      "Download As CSV",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Dear user you will recieve a CSV file in your email with detailed information of the following data:\n",
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 5),
                        if (ladderlist.isEmpty)
                          const Center(
                            child: CircularProgressIndicator(),
                          )
                        else
                          for (var i = 0; i < ladderlist.length; i++) ...[
                            Text(
                              ladderlist[i]["Title"].toString(),
                              style: const TextStyle(
                                  color: Colors.cyanAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18),
                            ),
                            const SizedBox(height: 10),
                            for (var j in ladderlist[i]["Data"]
                                as List<LadderListModel>) ...[
                              Text(
                                "${ladderlist[i]["Title"]} ${j.subTitle}",
                                style: const TextStyle(color: Colors.white),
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
                              margin: const EdgeInsets.all(5),
                              child: ElevatedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  side: const BorderSide(
                                    color: Color(0xFF0099CC),
                                  ),
                                ),
                                onPressed: () async {
                                  // await ApiDataProvider()
                                  //     .downloadAsCSV()
                                  //     .then((res) {
                                  //   if (res?.status == true) {
                                  //     Navigator.of(context).pop();
                                  //     Fluttertoast.showToast(
                                  //         msg: "${res?.msg}",
                                  //         toastLength: Toast.LENGTH_SHORT,
                                  //         backgroundColor: Colors.green,
                                  //         textColor: Colors.white,
                                  //         fontSize: 16.0);
                                  //   }
                                  // });
                                  Navigator.pop(context);
                                },
                                child: const Text('Ok'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.all(5),
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  side: const BorderSide(
                                    color: Color(0xFF0099CC),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(color: Color(0xFF0099CC)),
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
    );
  }

  Widget activityDownloadCsvDialog() {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return StatefulBuilder(
                builder: (context, localSetState) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                      side: const BorderSide(
                        color: Colors.white,
                        width: 1,
                      ),
                    ),
                    actionsAlignment: MainAxisAlignment.center,
                    backgroundColor: const Color(0xFF15181F),
                    title: const Text(
                      "Download As CSV",
                      style: TextStyle(color: Colors.white),
                    ),
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Dear user you will recieve a CSV file in your email with detailed information of the Activity",
                          style: TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                    actions: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.all(5),
                              child: ElevatedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  side: const BorderSide(
                                    color: Color(0xFF0099CC),
                                  ),
                                ),
                                onPressed: () async {
                                  await ApiDataProvider()
                                      .activityDownloadCsv()
                                      .then((res) {
                                    if (res?.status == true) {
                                      Navigator.of(context).pop();
                                      Fluttertoast.showToast(
                                          msg: "${res?.msg}",
                                          toastLength: Toast.LENGTH_SHORT,
                                          backgroundColor: Colors.green,
                                          textColor: Colors.white,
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
                              margin: const EdgeInsets.all(5),
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  side: const BorderSide(
                                    color: Color(0xFF0099CC),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(color: Color(0xFF0099CC)),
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
        "Activity CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget tradeCsvDialog() {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return TradeCsvConfirmDialog();
            });
      },
      label: const Text(
        "Trade CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget orderCsvDialog() {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return OrderCsvConfirmDialog();
            });
      },
      label: const Text(
        "Order CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget positionCsvDialog() {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return PositionCsvConfirmDialog();
            });
      },
      label: const Text(
        "Position CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget ladderCsvDialog() {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return LadderCsvConfirmDialog();
            });
      },
      label: const Text(
        "Ladder CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget expandCollapseLadderButton() {
    return TextButton.icon(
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
                initiallyExpanded: !widget.initiallyExpanded,
              ),
            ),
          );
        });
      },
      label: Text(
        widget.initiallyExpanded ? "Collapse All" : "Expand All",
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget increDecreStockPriceBtn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Tick By Tick Simulation",
          style: TextStyle(
            color: Colors.white70,
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Container(
              child: activeLadderListLoading
                  ? Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      margin: EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: CircularProgressIndicator())
                  : DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                      onChanged: (String? value) {
                        selectedTickerSimulation = value;
                        _updateState();
                      },
                      dropdownColor: Colors.black,
                      value: selectedTickerSimulation,
                      items: activeLadderTickers
                          .map((tickerName) => DropdownMenuItem<String>(
                                child: Text(tickerName),
                                value: tickerName,
                              ))
                          .toList(),
                    )),
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(5)),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              height: 45,
            ),
            SizedBox(
              width: 5,
            ),
            if (globalStateProvider?.simulationVisibility == true)
              InkWell(
                splashColor: Colors.amber,
                onTap: () async {
                  if (selectedTickerSimulation != "Select ticker" &&
                      globalStateProvider?.simulationVisibility == true) {
                    await getSimulationLadderData();
                    await simulation(true, selectedTickerSimulation!, context);
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) {
                        return BottomNavigationbar(
                          enableBackButton: false,
                          enableMenuButton: true,
                          switchIndex: 3,
                          goToIndex: _tabController.index,
                          selectedTicker: selectedTickerSimulation!,
                        );
                      },
                    ));
                  } else {
                    Fluttertoast.showToast(
                        msg:
                            "Please select ticker from dropdown for simulation");
                  }
                },
                child: Icon(
                  Icons.arrow_upward,
                  color: isColor == true ? Colors.cyan : Colors.cyan,
                ),
              ),
            if (globalStateProvider?.simulationVisibility == true)
              InkWell(
                splashColor: Colors.amber,
                onTap: () async {
                  if (selectedTickerSimulation != "Select ticker") {
                    await getSimulationLadderData();
                    await simulation(false, selectedTickerSimulation!, context);
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) {
                          return BottomNavigationbar(
                            enableBackButton: false,
                            enableMenuButton: true,
                            switchIndex: 3,
                            goToIndex: _tabController.index,
                            selectedTicker: selectedTickerSimulation!,
                          );
                        },
                      ),
                    );
                  } else {
                    Fluttertoast.showToast(
                        msg:
                            "Please select ticker from dropdown for simulation");
                  }
                },
                child: Icon(Icons.arrow_downward, color: Colors.cyan),
              )
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget downloadCsv = downloadCsvDialog();

    switch (_tabController.index) {
      case 0:
        {
          downloadCsv = ladderCsvDialog();
          break;
        }
      case 1:
        {
          downloadCsv = tradeCsvDialog();
          break;
        }
      case 2:
        {
          downloadCsv = orderCsvDialog();
          break;
        }
      case 3:
        {
          downloadCsv = positionCsvDialog();
          break;
        }
      case 4:
        {
          downloadCsv = activityDownloadCsvDialog();
          break;
        }
    }
    globalStateProvider ??= Provider.of<GLobalStateProvider>(context);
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
                          downloadCsv,
                          expandCollapseLadderButton(),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                          left: 20, right: 10, top: 0, bottom: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          increDecreStockPriceBtn(),
                          Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(right: 20),
                                child: Align(
                                  alignment: Alignment.topRight,
                                  child: globalStateProvider?.tradingStatus ==
                                          null
                                      ? const SizedBox(
                                          height: 15,
                                          width: 15,
                                          child: CircularProgressIndicator(),
                                        )
                                      : globalStateProvider?.tradingStatus ==
                                              true
                                          ? ElevatedButton(
                                              style: ElevatedButton.styleFrom(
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
                                                        actTradingStatus: true,
                                                      ),
                                                    )
                                                        .then((res) {
                                                      Navigator.of(context)
                                                          .pushReplacement(
                                                              MaterialPageRoute(
                                                        builder: (context) {
                                                          return BottomNavigationbar(
                                                            enableBackButton:
                                                                false,
                                                            enableMenuButton:
                                                                true,
                                                            switchIndex: 3,
                                                            goToIndex:
                                                                _tabController
                                                                    .index,
                                                          );
                                                        },
                                                      ));
                                                      setState(() {
                                                        // _tabController.index = 3;
                                                        globalStateProvider
                                                            ?.updateSimulationVisibility(
                                                                true);
                                                      });
                                                      if (res?.status ==
                                                          false) {
                                                        tradingStatusDialog(
                                                            res?.msg ?? "");
                                                        getTradingStatus();
                                                      } else {
                                                        getTradingStatus();
                                                      }
                                                    });
                                                  },
                                                  child: const Text(
                                                    "Start Trading",
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                ),
                              ),
                              if (_tabController.index == 2)
                                Container(
                                  margin: const EdgeInsets.only(right: 20),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: AdvancedSwitch(
                                      controller: _toggleController,
                                      activeColor: const Color(0xFF15181F),
                                      inactiveColor: const Color(0xFF15181F),
                                      activeChild: FittedBox(
                                        child: Text(
                                          "Price above",
                                          style: TextStyle(
                                            fontSize: 14,
                                          ),
                                          softWrap: true,
                                        ),
                                      ),
                                      inactiveChild: FittedBox(
                                        child: Text(
                                          "Trade return",
                                          style: TextStyle(
                                            fontSize: 14,
                                          ),
                                          softWrap: true,
                                        ),
                                      ),
                                      thumb: Icon(
                                        Icons.sync,
                                        color: Colors.cyan,
                                      ),
                                      borderRadius: BorderRadius.circular(5),
                                      height: 35,
                                      width: 110,
                                    ),
                                  ),
                                )
                            ],
                          ),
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
                          if (value == 4) {
                            print('Value: $value');
                            if (_getLadderDataRequest != null) {
                              print("get ladder data");
                              _getLadderDataRequest!();
                            }
                          }
                        });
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
                          PositionsTab(
                              selectedTicker:
                                  selectedTickerSimulation != "Select ticker"
                                      ? selectedTickerSimulation
                                      : null),
                          LadderTab(
                              initiallyExpanded: widget.initiallyExpanded,
                              ladderlist: ladderlist1,
                              ladderDataRequest: getLadderDataRequest,
                              selectedTicker:
                                  selectedTickerSimulation != "Select ticker"
                                      ? selectedTickerSimulation
                                      : null),
                          TradesTab(
                              toggleReturnPrice: _toggledOption,
                              selectedTicker:
                                  selectedTickerSimulation != "Select ticker"
                                      ? selectedTickerSimulation
                                      : null),
                          OrdersTab(
                              selectedTicker:
                                  selectedTickerSimulation != "Select ticker"
                                      ? selectedTickerSimulation
                                      : null),

                          const ActivityTab(),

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
