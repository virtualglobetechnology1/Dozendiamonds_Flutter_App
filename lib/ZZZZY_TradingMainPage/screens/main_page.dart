import 'dart:async';

import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AC_trades/stateManagement/trades_provider.dart';
import 'package:dozen_diamond/AD_Orders/stateManagement/order_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/createLadder/constants/terms_info_contant.dart';
import 'package:dozen_diamond/createLadder/widgets/info_icon_display.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZS_simulate/services/simulate_rest_api_service.dart';
import '../../global/widgets/error_dialog.dart';
import '../../AB_ladder/widgets/ladder_csv_confirm_dialog.dart';
import '../../AD_orders/widgets/order_csv_confirm_dialog.dart';
import '../../AA_positions/widgets/position_csv_confirm_dialog.dart';
import '../../AC_trades/widgets/trade_csv_confirm_dialog.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../ZS_simulate/models/simulate_stock_request.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../../AB_ladder/screens/ladder_tab.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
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

  bool isError = false;
  bool isColor = false;
  bool singleActiveLadder = false;
  ValueNotifier<bool> _toggleController = ValueNotifier<bool>(false);
  bool _toggledOption = false;

  TermsInfoConstant termsInfoConstant = TermsInfoConstant();

  TextEditingController _multiplierController = TextEditingController();
  ApiStateProvider? _apiStateProvider;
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

  Timer? simulationTimmer;

  TradeMainProvider? _tradeMainProvider;
  LadderProvider? _ladderProvider;
  OrderProvider? _orderProvider;
  ActivityProvider? _activityProvider;
  PositionProvider? _positionProvider;
  TradesProvider? _tradesProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;
  FundsProvider? _fundsProvider;

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  void getLadderDataRequest(VoidCallback fun) {
    _getLadderDataRequest = fun;
  }

  void initState() {
    super.initState();
    _tradeMainProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    _orderProvider = Provider.of(context, listen: false);
    _positionProvider = Provider.of(context, listen: false);
    _activityProvider = Provider.of(context, listen: false);
    _tradesProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);

    _tabController = TabController(
        length: 5, vsync: this, initialIndex: _tradeMainProvider!.tabBarIndex);
    selectedTickerSimulation = activeLadderTickers[0];
    _tradeMainProvider = Provider.of(context, listen: false);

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
    callInitialApi();
  }

  List<Function> tabsButtonVisibility = [];

  Future<void> _activityDownloadCsv() async {
    await TradeMainRestApiService().activityDownloadCsv().then((res) {
      ApiStateProvider().resetApiRetry();
      if (res?.status == true) {
        Navigator.of(context).pop();
        Fluttertoast.showToast(
            msg: "${res?.message}",
            toastLength: Toast.LENGTH_SHORT,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0);
      }
    }).catchError((err) {
      Navigator.of(context).pop();
      restApiErrorDialog(
        context,
        error: err,
        action: _activityDownloadCsv,
        apiState: _apiStateProvider!,
      );
    });
  }

  Future<void> _startTrading() async {
    _tradeMainProvider?.updateTradingStatus = null;

    TradeMainRestApiService()
        .startTrading(
      StartTradingRequest(
        actTradingStatus: false,
      ),
    )
        .then((res) async {
      ApiStateProvider().resetApiRetry();
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
      await refreshDataAtSimulation();
    }).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: _startTrading,
        apiState: _apiStateProvider!,
      );
    });
  }

  Future<void> callInitialApi() async {
    try {
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
      // await _tradeMainProvider!.getSingleActiveLadderStatus();
      if (mounted) {
        await _tradeMainProvider!.getActiveLadderTickers(context);
      }
      // await _tradeMainProvider!.fetchTradingStatus();
      bool ladderLoaded =
          await _tradeMainProvider!.initialGetLadderData().then((value) {
        _apiStateProvider!.resetApiRetry();
        return value;
      });
      if (ladderLoaded && mounted) {
        setState(() {
          ladderDataNotLoaded = false;
        });
      }
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    }
  }

  Future<void> refreshDataAtSimulation() async {
    try {
      await _tradesProvider!.fetchTrades();
      await _orderProvider!.fetchOrders();
      await _positionProvider!.fetchPositions();
      await _ladderProvider!.fetchAllLadder();
      await _activityProvider!.fetchActivities();
      await _customHomeAppBarProvider!.fetchUserAccountDetails();
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        action: refreshDataAtSimulation,
        apiState: _apiStateProvider!,
      );
    }
  }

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
                          style:
                              TextStyle(color: Color(0xFF0099CC), fontSize: 16),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          "Go Back",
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
                                  Fluttertoast.showToast(msg: value.message!);
                                  _tradeMainProvider!
                                      .getActiveLadderTickers(context);
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(builder: (context) {
                                    return BottomNavigationbar(
                                      enableBackButton: false,
                                      enableMenuButton: true,
                                      bottomNavigatonIndex: 2,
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
                                  Fluttertoast.showToast(msg: value!.message!);
                                  _tradeMainProvider!
                                      .getActiveLadderTickers(context);
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(builder: (context) {
                                    return BottomNavigationbar(
                                      enableBackButton: false,
                                      enableMenuButton: true,
                                      bottomNavigatonIndex: 2,
                                      goToIndex: _tabController.index,
                                    );
                                  }));
                                });
                              },
                        child: const Text(
                          "Proceed",
                          style:
                              TextStyle(color: Color(0xFF0099CC), fontSize: 16),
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

  Future<void> simulation(
      double multiple, String stockId, BuildContext context) async {
    await SimulateRestApiService()
        .simulateStock(SimulateStockRequest(
      simulatePriceByStepSizeMultiple: multiple,
      stockId: stockId,
    ))
        .then((res) {
      if (res?.status == false) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content:
                Text("Target price reached all stocks sold successfully")));
      }
    }).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    });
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

  @override
  void dispose() {
    _tabController.dispose();
    simulationTimmer?.cancel();
    super.dispose();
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
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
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
                                _activityDownloadCsv();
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
          },
        );
      },
      label: Text(
        "Activity CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget tradeCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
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
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget orderCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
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
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget startStopTradingBtn() {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      child: Align(
        alignment: Alignment.topRight,
        child: _tradeMainProvider?.tradingStatus == null
            ? const SizedBox(
                height: 15,
                width: 15,
                child: CircularProgressIndicator(),
              )
            : _tradeMainProvider?.tradingStatus == true
                ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      textStyle: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    onPressed: () {
                      _startTrading();
                    },
                    child: const Text(
                      "Stop Trading",
                    ),
                  )
                : !_tradeMainProvider!.singleLadderExist
                    ? const SizedBox()
                    : _tradeMainProvider?.singleActiveLadderStatus ?? false
                        ? Column(
                            children: [
                              Center(
                                child: ElevatedButton(
                                  onPressed: () {
                                    _tradeMainProvider?.updateTradingStatus =
                                        null;

                                    TradeMainRestApiService()
                                        .startTrading(
                                      StartTradingRequest(
                                        actTradingStatus: true,
                                      ),
                                    )
                                        .then((res) {
                                      _tradeMainProvider!
                                          .getTradeMenuButtonsVisibilityStatus();
                                      _tradeMainProvider!
                                          .getActiveLadderTickers(context);
                                      refreshDataAtSimulation();
                                    });
                                  },
                                  child: Text("Start Trading",
                                      textAlign: TextAlign.center),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              Center(
                                child: ElevatedButton(
                                  onPressed: () {
                                    Fluttertoast.showToast(
                                        msg:
                                            "Active any ladder to start trading");
                                  },
                                  style: ButtonStyle(
                                      backgroundColor: MaterialStatePropertyAll(
                                          Colors.grey)),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text("Start Trading",
                                          textAlign: TextAlign.center),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
      ),
    );
  }

  Widget positionCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
      ),
      onPressed: () {
        showDialog(
            context: context,
            builder: (ctx) {
              return PositionCsvConfirmDialog();
            });
      },
      label: Text(
        "Position CSV",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget ladderCsvDialog(defaultTheme) {
    return TextButton.icon(
      icon: FaIcon(
        FontAwesomeIcons.fileArrowDown,
        size: 22,
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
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
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget expandCollapseLadderButton(defaultTheme) {
    return TextButton.icon(
      icon: Icon(
        Icons.expand,
        color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        size: 21,
      ),
      onPressed: () {
        _tradeMainProvider!.toggleExpandWidget();
        _ladderProvider!.toggleExpandLadderExpansionTile =
            _tradeMainProvider!.expandWidget;
      },
      label: Text(
        _tradeMainProvider!.expandWidget ? "Collapse All" : "Expand All",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: defaultTheme ? Colors.blue : Color(0xFF0099CC),
        ),
      ),
    );
  }

  Widget increDecreStockPriceBtn({required TradeMainProvider tradeMainState}) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                children: [
                  const Text(
                    "Tick By Tick Simulation",
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    child: tradeMainState.isLoading
                        ? Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            margin: EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                            child: CircularProgressIndicator())
                        : DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                            onChanged: (String? value) {
                              tradeMainState.updateSelectedTickerForSimulation =
                                  value;
                            },
                            dropdownColor: Colors.black,
                            value: tradeMainState.selectedTickerForSimulation,
                            items: tradeMainState.activeLadderTickers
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
                ],
              ),
              SizedBox(
                width: 10,
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Text("Multiplier"),
                      SizedBox(
                        height: 27,
                        width: 27,
                        child: InfoIconDisplay().infoIconDisplay(
                            context,
                            termsInfoConstant.titleStepSizeMultipler,
                            termsInfoConstant.messageStepSizeMultipler),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    height: 45,
                    width: 60,
                    child: TextFormField(
                      controller: _multiplierController,
                      cursorColor: Colors.white, // White cursor
                      style: TextStyle(color: Colors.white), // White text color
                      keyboardType: TextInputType.number,

                      decoration: InputDecoration(
                        prefixText: 'X ',
                        prefixStyle: TextStyle(
                            color: Colors.white), // White prefix text color
                        hintText: '1',
                        hintStyle: TextStyle(
                            color: Colors.white70), // Hint text color in white
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.white), // White border color
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors
                                  .white), // White border for enabled state
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: Colors.white), // White border when focused
                        ),
                        counterStyle: TextStyle(
                            color: Colors.white), // White counter text color
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a number';
                        }
                        if (value.length < 2) {
                          // Adjusted to check for a 2-digit number
                          return 'Please enter a 2-digit number';
                        }
                        return null;
                      },
                    ),
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              if (_tradeMainProvider?.simulationVisibility == true)
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(1000)),
                  child: InkWell(
                      splashColor: Colors.transparent,
                      onTap: () async {
                        if (_tradeMainProvider!.selectedTickerForSimulation !=
                                "Select ticker" &&
                            _tradeMainProvider?.simulationVisibility == true) {
                          double multiplierValue =
                              double.tryParse(_multiplierController.text) ?? 1;
                          await simulation(
                              multiplierValue,
                              _tradeMainProvider!.selectedTickerForSimulation,
                              context);
                          refreshDataAtSimulation();
                        } else {
                          Fluttertoast.showToast(
                              msg:
                                  "Please select ticker from dropdown for simulation");
                        }
                      },
                      child: const FaIcon(
                        FontAwesomeIcons.circleArrowUp,
                        color: Color.fromARGB(216, 0, 255, 8),
                      )),
                ),
              SizedBox(
                width: 10,
              ),
              if (_tradeMainProvider?.simulationVisibility == true)
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100)),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    onTap: () async {
                      if (_tradeMainProvider!.selectedTickerForSimulation !=
                          "Select ticker") {
                        double multiplierValue =
                            double.tryParse(_multiplierController.text) ?? 1;
                        await simulation(
                            -multiplierValue,
                            _tradeMainProvider!.selectedTickerForSimulation,
                            context);
                        refreshDataAtSimulation();
                      } else {
                        Fluttertoast.showToast(
                            msg:
                                "Please select ticker from dropdown for simulation");
                      }
                    },
                    child: const FaIcon(
                      FontAwesomeIcons.circleArrowDown,
                      color: Color.fromARGB(255, 255, 0, 0),
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
    );
  }

  Widget floatingActionBtnWidget(double screenWidth) {
    return Container(
        width: screenWidth == 0 ? null : screenWidth,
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
                        builder: (context) => const BottomNavigationbar(
                          bottomNavigatonIndex: 1,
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
            : null);
  }

  Widget togglePriceAboveTradeReturnBtn() {
    return Container(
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
            color: Color(0xFF0099CC),
          ),
          borderRadius: BorderRadius.circular(5),
          height: 35,
          width: 110,
        ),
      ),
    );
  }

  Widget setDownloadCsvDialog() {
    switch (_tabController.index) {
      case 0:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.position ?? false
                ? positionCsvDialog(value.defaultTheme)
                : SizedBox(
                    height: 10,
                  );
          });
        }
      case 1:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.ladder ?? false
                ? ladderCsvDialog(value.defaultTheme)
                : SizedBox(
                    height: 10,
                  );
          });
        }
      case 2:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.trade ?? false
                ? tradeCsvDialog(value.defaultTheme)
                : SizedBox(height: 10);
          });
        }
      case 3:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.openOrder ?? false
                ? orderCsvDialog(value.defaultTheme)
                : SizedBox(
                    height: 10,
                  );
          });
        }
      case 4:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.activity ?? false
                ? activityDownloadCsvDialog(value.defaultTheme)
                : SizedBox(
                    height: 10,
                  );
          });
        }
      default:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.ladder ?? false
                ? ladderCsvDialog(value.defaultTheme)
                : SizedBox();
          });
        }
    }
  }

  Widget tradeTabBarBtnWidget() {
    tabsButtonVisibility = [
      () {
        if (_positionProvider!.positions != null) {
          _positionProvider?.defaultVisibilitySOfPositionBtns =
              _positionProvider!.positions!.data!.length;
        }
      },
      () {
        _ladderProvider?.defaultVisibilitySOfLadderBtns = 0;
      },
      () {
        if (_tradesProvider!.trades != null) {
          _tradesProvider?.defaultVisibilitySOfTradesBtns =
              _tradesProvider!.trades!.data!.length;
        }
      },
      () {
        if (_orderProvider!.orders != null) {
          _orderProvider?.defaultVisibilitySOfOrderBtns =
              _orderProvider!.orders!.data!.length;
        }
      }
    ];
    return TabBar(
      isScrollable: true,
      indicatorPadding: EdgeInsets.zero,
      labelPadding: const EdgeInsets.symmetric(horizontal: 0),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      onTap: (value) {
        // tabsButtonVisibility[1]();
        // print("function is being executed");
        for (int i = 0; i < 4; i++) {
          if (value != i && _tradeMainProvider!.singleLadderExist) {
            tabsButtonVisibility[i]();
          }
        }

        _tradeMainProvider!.updateTabBarIndex = value;
      },
      // isScrollable: true,
      controller: _tabController,
      tabs: _tabs,
    );
  }

  Widget ladderActiveDeactiveBtn({TradeMainProvider? tradeMainState}) {
    return tradeMainState!.singleActiveLadderStatus == null
        ? CircularProgressIndicator()
        : tradeMainState.singleActiveLadderStatus!
            ? ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(Colors.purple)),
                onPressed: () {
                  activateAllLadderDialog(context, true);
                },
                child: Text("Deactivate All the Ladders",
                    style: TextStyle(fontSize: 12)))
            : ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(Colors.green)),
                onPressed: () {
                  activateAllLadderDialog(context, false);
                  _tradeMainProvider!
                      .getTradeMenuButtonsVisibilityStatus()
                      .catchError((err) {});
                },
                child: Text("Activate All the Ladders",
                    style: TextStyle(fontSize: 12)));
  }

  Widget tradeTabBarChildrenWidget(
      {required TradeMainProvider tradeMainState}) {
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        physics: NeverScrollableScrollPhysics(),
        dragStartBehavior: DragStartBehavior.down,
        children: [
          PositionsTab(
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),
          LadderTab(
              initiallyExpanded: tradeMainState.expandWidget,
              ladderlist: ladderlist1,
              ladderDataRequest: getLadderDataRequest,
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),
          TradesTab(
              toggleReturnPrice: _toggledOption,
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),
          OrdersTab(
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),

          const ActivityTab(),

          // const FavoriteTab()
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Consumer<TradeMainProvider>(builder: (_, state, __) {
      Widget downloadCsv = setDownloadCsvDialog();

      return Center(
        child: Container(
          width: screenWidth == 0 ? null : screenWidth,
          child: DefaultTabController(
            length: 5,
            child: Scaffold(
              key: _key,
              drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.miniEndFloat,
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
                                if (_tabController.index == 1 &&
                                    state.singleLadderExist)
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
                                if (_tradeMainProvider!.singleLadderExist &&
                                    !_tradeMainProvider!.simulationVisibility)
                                  _tradeMainProvider
                                              ?.singleActiveLadderStatus ??
                                          false
                                      ? ElevatedButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  MaterialStatePropertyAll(
                                                      Colors.purple)),
                                          onPressed: () {
                                            activateAllLadderDialog(
                                                context, true);
                                          },
                                          child: Text(
                                            "Deactivate All the Ladders",
                                          ))
                                      : ElevatedButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  MaterialStatePropertyAll(
                                                      Colors.green)),
                                          onPressed: () {
                                            activateAllLadderDialog(
                                                context, false);
                                            _tradeMainProvider!
                                                .getTradeMenuButtonsVisibilityStatus();
                                          },
                                          child: Text(
                                            "Activate All the Ladders",
                                          )),
                                if (_tradeMainProvider?.tradingOptions ==
                                        TradingOptions
                                            .simulationTradingWithSimulatedPrices &&
                                    _tradeMainProvider!.singleLadderExist &&
                                    _tradeMainProvider!.simulationVisibility)
                                  increDecreStockPriceBtn(
                                      tradeMainState: state),
                                Column(
                                  children: [
                                    if (state.singleLadderExist)
                                      startStopTradingBtn(),
                                    if (_tabController.index == 2 &&
                                        state.singleLadderExist &&
                                        _tradesProvider!.trades != null &&
                                        _tradesProvider!
                                            .trades!.data!.isNotEmpty)
                                      togglePriceAboveTradeReturnBtn(),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          tradeTabBarBtnWidget(),
                          tradeTabBarChildrenWidget(tradeMainState: state),
                          floatingActionBtnWidget(screenWidth),
                        ],
                      ),
                    ),
                    if (widget.enableBackButton == false &&
                        widget.enableMenuButton == true)
                      MediaQuery.of(context).size.width < 768
                          ? CustomHomeAppBarWithProvider(
                              backButton: false,
                              leadingAction: _triggerDrawer,
                              widthOfWidget:
                                  screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                              )
                          : CustomHomeAppBarWithProvider(
                              backButton: false,
                              leadingAction: _triggerDrawer,
                              widthOfWidget:
                                  screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                              ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
