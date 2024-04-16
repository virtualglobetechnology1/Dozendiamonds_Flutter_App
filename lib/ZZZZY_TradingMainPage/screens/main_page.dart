import 'dart:async';

import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/stateManagement/trading_status_provider.dart';

import '../../AB_ladder/services/ladder_rest_api_service.dart';
import '../../ZS_simulate/services/simulate_rest_api_service.dart';
import '../../reusableConstantServices/notknown/helper.dart';
// import 'package:dozen_diamond/screens/new_screens/modify_trades.dart';
// import 'package:dozen_diamond/widgets/custom_alert_dialog.dart';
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
import '../models/start_trading_request.dart';
import '../services/trade_main_rest_api_service.dart';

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
  TradingStatusProvider? _tradingStatusProvider;
  bool singleLadderExist = true;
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

  bool singleActiveLadderStatus = false;

  bool activeLadderListLoading = true;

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
    _tradingStatusProvider =
        Provider.of<TradingStatusProvider>(context, listen: false);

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
    getSingleActiveLadderStatus();
  }

// deactive all the ladders write an api for that Request body stockId, response Status and Message.
// Get the SingleActiveLadderStatus for an stock ladder in the user's ladders tab. Get Method.
// Delete the stock from selection stock List, Active ladders

  // Future<void> _deActiveAllLadders() async {
  //   await TradeMainRestApiService().deactiveAllLadder().then((res) => {});
  // }

  Future<void> getSingleActiveLadderStatus() async {
    await TradeMainRestApiService().isAnyLadderActive().then((res) => {
          print(
              "these is your singleActiveLadderStatus ${res?.data?.anyLadderActive}"),
          setState(() {
            singleActiveLadderStatus = res?.data?.anyLadderActive ?? false;
          })
        });
  }
  // Future<void> getSingleActiveLadderStatus() async {
  //   final startTradingResponse = await TradeMainRestApiService().startTrading(
  //     StartTradingRequest(
  //       actTradingStatus: true,
  //     ),
  //   );

  //   if (startTradingResponse != null) {
  //     if (mounted) {
  //       setState(() {
  //         singleActiveLadderStatus = startTradingResponse.status ?? false;
  //       });
  //     }
  //     // if (mounted) {

  //     //   // setState(() {
  //     //   //   singleActiveLadder = startTradingResponse.status!;
  //     //   //   print("StatusLadder: $singleActiveLadder");
  //     //   // });
  //     // }
  //   } else {
  //     singleActiveLadderStatus = false;
  //   }
  // }

  Future<void> tradingStatusDialog(
      String? msg, String? buttonMsg, bool? forDeactivating) async {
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
                          activateAllLadderDialog(context, forDeactivating);
                        },
                        child: Text(
                          buttonMsg!,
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

  Future<void> activateAllLadderDialog(
      BuildContext context, bool? forDeactivating) async {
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
                  forDeactivating!
                      ? "Are you sure you want to Deactivate all ladder ?"
                      : "Are you sure you want to Active all ladder ?",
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
                        onPressed: forDeactivating
                            ? () {
                                TradeMainRestApiService()
                                    .deactiveAllLadder()
                                    .then((value) {
                                  Navigator.pop(context);
                                  Fluttertoast.showToast(msg: value.msg!);
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(builder: (context) {
                                    return BottomNavigationbar(
                                      enableBackButton: false,
                                      enableMenuButton: true,
                                      switchIndex: 2,
                                      goToIndex: _tabController.index,
                                    );
                                  }));
                                });
                              }
                            : () {
                                TradeMainRestApiService()
                                    .activateAllLadder()
                                    .then((value) {
                                  Navigator.pop(context);
                                  Fluttertoast.showToast(msg: value!.msg!);
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(builder: (context) {
                                    return BottomNavigationbar(
                                      enableBackButton: false,
                                      enableMenuButton: true,
                                      switchIndex: 2,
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
    TradeMainRestApiService().activeLadderList().then((value) {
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
      await SimulateRestApiService()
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
  ThemeProvider themeProvider = new ThemeProvider();
  final List<Tab> _tabs = [
    Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
          margin: const EdgeInsets.all(10),
          child: Text("Positions",
              style: TextStyle(
                  color: value.defaultTheme ? Colors.black : Colors.white)));
    })),
    Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
          margin: const EdgeInsets.all(10),
          child: Text("Ladders",
              style: TextStyle(
                  color: value.defaultTheme ? Colors.black : Colors.white)));
    })),
    Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
          margin: const EdgeInsets.all(10),
          child: Text("Trades",
              style: TextStyle(
                  color: value.defaultTheme ? Colors.black : Colors.white)));
    })),
    Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
          margin: const EdgeInsets.all(10),
          child: Text("Orders",
              style: TextStyle(
                  color: value.defaultTheme ? Colors.black : Colors.white)));
    })),
    Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
      return Container(
          margin: const EdgeInsets.all(10),
          child: Text("Activity",
              style: TextStyle(
                  color: value.defaultTheme ? Colors.black : Colors.white)));
    })),
  ];

  late TabController _tabController;

  List ladderlist1 = [];

  Future<bool> initialGetLadderData() async {
    if (mounted) {
      LadderRestApiService().getLadder().then((res) {
        if (mounted) {
          if (res?.status == true && res?.data != null) {
            if (res!.data!.isNotEmpty) {
              singleLadderExist = true;
            } else {
              singleLadderExist = false;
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

  Future<void> getTradingStatus() async {
    setState(() {
      globalStateProvider?.updateTradingStatus(null);
    });
    final res = await TradeMainRestApiService().getStartTrading();
    if (res?.status == true) {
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

  Widget activityDownloadCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Colors.cyan,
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
                                  await TradeMainRestApiService()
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
      label: Text(
        "Activity CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget tradeCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return TradeCsvConfirmDialog();
            });
      },
      label: Text(
        "Trade CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget orderCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return OrderCsvConfirmDialog();
            });
      },
      label: Text(
        "Order CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget positionCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return PositionCsvConfirmDialog();
            });
      },
      label: Text(
        "Position CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget ladderCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Colors.cyan,
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) {
              return LadderCsvConfirmDialog();
            });
      },
      label: Text(
        "Ladder CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
        ),
      ),
    );
  }

  Widget expandCollapseLadderButton(defaultTheme) {
    return TextButton.icon(
      icon: Icon(
        Icons.expand,
        color: defaultTheme ? Colors.blue : Colors.cyan,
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
                switchIndex: 2,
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
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Colors.cyanAccent,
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
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Consumer<ThemeProvider>(builder: (context, value, child) {
              return Container(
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
                        dropdownColor:
                            value.defaultTheme ? Colors.white : Colors.black,
                        value: selectedTickerSimulation,
                        items: activeLadderTickers
                            .map((tickerName) => DropdownMenuItem<String>(
                                  child: Text(tickerName),
                                  value: tickerName,
                                ))
                            .toList(),
                      )),
                decoration: BoxDecoration(
                    border: Border.all(
                        color:
                            value.defaultTheme ? Colors.black : Colors.white),
                    borderRadius: BorderRadius.circular(5)),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                height: 45,
              );
            }),
            SizedBox(
              width: 5,
            ),
            if (globalStateProvider?.simulationVisibility == true)
              InkWell(
                splashColor: Colors.amber,
                onTap: () async {
                  if (selectedTickerSimulation != "Select ticker" &&
                      globalStateProvider?.simulationVisibility == true) {
                    await simulation(true, selectedTickerSimulation!, context);
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) {
                        return BottomNavigationbar(
                          enableBackButton: false,
                          enableMenuButton: true,
                          switchIndex: 2,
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
    Widget downloadCsv =
        Consumer<ThemeProvider>(builder: (context, value, child) {
      return ladderCsvDialog(value.defaultTheme);
    });

    switch (_tabController.index) {
      case 0:
        {
          downloadCsv =
              Consumer<ThemeProvider>(builder: (context, value, child) {
            return positionCsvDialog(value.defaultTheme);
          });
          break;
        }
      case 1:
        {
          downloadCsv =
              Consumer<ThemeProvider>(builder: (context, value, child) {
            return ladderCsvDialog(value.defaultTheme);
          });
          break;
        }
      case 2:
        {
          downloadCsv =
              Consumer<ThemeProvider>(builder: (context, value, child) {
            return tradeCsvDialog(value.defaultTheme);
          });
          break;
        }
      case 3:
        {
          downloadCsv =
              Consumer<ThemeProvider>(builder: (context, value, child) {
            return orderCsvDialog(value.defaultTheme);
          });
          break;
        }
      case 4:
        {
          downloadCsv =
              Consumer<ThemeProvider>(builder: (context, value, child) {
            return activityDownloadCsvDialog(value.defaultTheme);
          });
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
                          Consumer<ThemeProvider>(
                              builder: (context, value, child) {
                            return expandCollapseLadderButton(
                                value.defaultTheme);
                          }),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                          left: 20, right: 10, top: 0, bottom: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _tradingStatusProvider?.simulationTradingValue ??
                                  false
                              ? increDecreStockPriceBtn()
                              : singleActiveLadderStatus
                                  ? ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStatePropertyAll(
                                                  Colors.red)),
                                      onPressed: () {
                                        tradingStatusDialog(
                                            "Do You want to Deactive all the ladders",
                                            "Deactive all Ladders",
                                            true);
                                      },
                                      child: Text("Deactivate All the Ladders",
                                          style: TextStyle(fontSize: 12)))
                                  : ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStatePropertyAll(
                                                  Colors.green)),
                                      onPressed: () {
                                        tradingStatusDialog(
                                            "Do You want to Activate all the ladders",
                                            "Activate all Ladders",
                                            false);
                                        getTradingStatus();
                                      },
                                      child: Text("Activate All the Ladders",
                                          style: TextStyle(fontSize: 12))),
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
                                                TradeMainRestApiService()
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
                                          : !singleLadderExist
                                              ? const SizedBox()
                                              : singleActiveLadderStatus
                                                  ? Column(
                                                      children: [
                                                        _tradingStatusProvider
                                                                    ?.simulationTradingValue ??
                                                                false
                                                            ? ElevatedButton(
                                                                style: ButtonStyle(
                                                                    backgroundColor:
                                                                        MaterialStatePropertyAll(Colors
                                                                            .red)),
                                                                onPressed: () {
                                                                  tradingStatusDialog(
                                                                      "Do You want to Deactive all the ladders",
                                                                      "Deactive all Ladders",
                                                                      true);
                                                                },
                                                                child: Text(
                                                                    "Deactivate All the Ladders",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            12)))
                                                            : SizedBox(),
                                                        Center(
                                                          child: ElevatedButton(
                                                            onPressed: () {
                                                              setState(() {
                                                                globalStateProvider
                                                                    ?.updateTradingStatus(
                                                                        null);
                                                              });
                                                              TradeMainRestApiService()
                                                                  .startTrading(
                                                                StartTradingRequest(
                                                                  actTradingStatus:
                                                                      true,
                                                                ),
                                                              )
                                                                  .then((res) {
                                                                Navigator.of(
                                                                        context)
                                                                    .pushReplacement(
                                                                        MaterialPageRoute(
                                                                  builder:
                                                                      (context) {
                                                                    return BottomNavigationbar(
                                                                      enableBackButton:
                                                                          false,
                                                                      enableMenuButton:
                                                                          true,
                                                                      switchIndex:
                                                                          2,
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
                                                                  // tradingStatusDialog(
                                                                  //     res?.msg ?? "");
                                                                  getTradingStatus();
                                                                } else {
                                                                  getTradingStatus();
                                                                }
                                                              });
                                                            },
                                                            child: Text(
                                                                "Start Trading",
                                                                textAlign:
                                                                    TextAlign
                                                                        .center),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        _tradingStatusProvider
                                                                    ?.simulationTradingValue ??
                                                                false
                                                            ? ElevatedButton(
                                                                style: ButtonStyle(
                                                                    backgroundColor:
                                                                        MaterialStatePropertyAll(Colors
                                                                            .green)),
                                                                onPressed: () {
                                                                  tradingStatusDialog(
                                                                      "Do You want to Activate all the ladders",
                                                                      "Activate all Ladders",
                                                                      false);
                                                                  getTradingStatus();
                                                                },
                                                                child: Text(
                                                                    "Activate All the Ladders",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            12)))
                                                            : SizedBox(),
                                                        ElevatedButton(
                                                          onPressed: () {
                                                            Fluttertoast.showToast(
                                                                msg:
                                                                    "Active any ladder to start trading");
                                                          },
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              const Text(
                                                                  "Start Trading",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center),
                                                              SizedBox(
                                                                width: 20,
                                                              ),
                                                              Icon(Icons.lock,
                                                                  size: 20),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                ),
                              ),
                              if (_tabController.index == 2)
                                Consumer<ThemeProvider>(
                                    builder: (context, value, child) {
                                  return Container(
                                    margin: const EdgeInsets.only(right: 20),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: AdvancedSwitch(
                                        controller: _toggleController,
                                        activeColor: value.defaultTheme
                                            ? Color(0xFFF6F1EE)
                                            : Color(0xFF15181F),
                                        inactiveColor: value.defaultTheme
                                            ? Color(0xFFF6F1EE)
                                            : const Color(0xFF15181F),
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
                                              color: value.defaultTheme
                                                  ? Colors.black
                                                  : Colors.white,
                                            ),
                                            softWrap: true,
                                          ),
                                        ),
                                        thumb: Icon(
                                          Icons.sync,
                                          color: value.defaultTheme
                                              ? Colors.blue
                                              : Colors.cyan,
                                        ),
                                        borderRadius: BorderRadius.circular(5),
                                        height: 35,
                                        width: 110,
                                      ),
                                    ),
                                  );
                                })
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
                                          switchIndex: 3,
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
            ],
          ),
        ),
      ),
    );
  }
}
