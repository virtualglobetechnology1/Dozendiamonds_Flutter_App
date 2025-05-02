import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../AA_positions/screens/position_tab.dart';
import '../../AA_positions/stateManagement/position_provider.dart';
import '../../AB_Ladder/screens/ladder_tab.dart';
import '../../AB_Ladder/stateManagement/ladder_provider.dart';
import '../../AC_trades/screens/trade_tab.dart';
import '../../AC_trades/stateManagement/trades_provider.dart';
import '../../AD_Orders/screens/hidden_order_tab.dart';
import '../../AD_Orders/screens/orders_tab.dart';
import '../../AD_Orders/stateManagement/order_provider.dart';
import '../../AE_Activity/screens/activity_tab.dart';
import '../../AE_Activity/stateManagement/activity_provider.dart';
import '../../DD_Navigation/stateManagement/navigation_provider.dart';
import '../../DD_Navigation/widgets/nav_drawer.dart';
import '../../Settings/stateManagement/theme_provider.dart';
import '../../ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider_new.dart';
import '../../ZS_simulate/models/simulate_stock_request.dart';
import '../../ZS_simulate/services/simulate_rest_api_service.dart';
import '../../create_ladder_detailed/constants/terms_info_contant.dart';
import '../../global/constants/currency_constants.dart';
import '../../global/constants/shared_preferences_manager.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/models/http_api_exception.dart';
import '../models/start_trading_request.dart';
import '../models/toggle_all_ladder_activation_status_request.dart';
import '../services/trade_main_rest_api_service.dart';
import '../stateManagement/trade_main_provider.dart';

class MainPageNew extends StatefulWidget {
  final bool initiallyExpanded;
  final bool goT0LadderTab;
  final bool enableBackButton;
  final double stepSize;
  final bool enableMenuButton;
  final Function? updateIndex;
  final int goToIndex;
  final String selectedTicker;

  MainPageNew({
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
  State<MainPageNew> createState() => _MainPageNewState();
}

class _MainPageNewState extends State<MainPageNew> with SingleTickerProviderStateMixin {

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  bool isError = false;
  bool isColor = false;
  bool singleActiveLadder = false;
  ValueNotifier<bool> _toggleController = ValueNotifier<bool>(false);
  bool _toggledOption = false;

  TermsInfoConstant termsInfoConstant = TermsInfoConstant();

  TextEditingController _multiplierController = TextEditingController();
  VoidCallback? _getLadderDataRequest;

  late NavigationProvider navigationProvider;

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
  bool _isWaiting = false;
  bool activeLadderListLoading = true;

  Timer? simulationTimmer;

  TradeMainProvider? _tradeMainProvider;
  late TradeMainProvider tradeMainProvider;
  LadderProvider? _ladderProvider;
  late LadderProvider ladderProvider;
  OrderProvider? _orderProvider;
  ActivityProvider? _activityProvider;
  PositionProvider? _positionProvider;
  TradesProvider? _tradesProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;
  CurrencyConstants? _currencyConstantsProvider;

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
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _currencyConstantsProvider = Provider.of(context, listen: false);
    _tabController = TabController(
        length: 5, vsync: this, initialIndex: _tradeMainProvider!.tabBarIndex);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkIfSuperUser();
    });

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
    print("InitState is called of main_page");

    getUserEmail();
  }

  checkIfSuperUser() async {
    print("inside checkIfSuperUser");
    bool isSuperUser = await SharedPreferenceManager.getIsSuper() ?? false;


    print(isSuperUser);
    _orderProvider!.isSuperUser = isSuperUser;
    print("below is init state isSuperUser");
    print(_orderProvider!.isSuperUser);
    _tabController = (_orderProvider!.isSuperUser)?TabController(
        length: 6, vsync: this, initialIndex: _tradeMainProvider!.tabBarIndex)
        :TabController(
        length: 5, vsync: this, initialIndex: _tradeMainProvider!.tabBarIndex);
    setState(() {

    });
  }

  String email = "-";

  getUserEmail() async {
    final pref = await SharedPreferences.getInstance();
    setState(() {
      email = pref.getString("reg_user_email") ?? "-";
    });
  }

  List<Function> tabsButtonVisibility = [];

  Future<void> _activityDownloadCsv() async {
    await TradeMainRestApiService().activityDownloadCsv().then((res) {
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
      print("activity download csv $err");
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
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
      await refreshDataAtSimulation();
    }).catchError((err) {
      print("start trading function err $err");
    });
  }

  Future<void> callInitialApi() async {
    try {
      print("ladder exist in call initialApi 1");
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
      print("ladder exist in call initialApi 2");
      // await _tradeMainProvider!.getSingleActiveLadderStatus();
      if (mounted) {
        await _tradeMainProvider!.getActiveLadderTickers(context);
      }
      print("ladder exist in call initialApi 3");
      // await _tradeMainProvider!.fetchTradingStatus();
      bool ladderLoaded = await _tradeMainProvider!
          .initialGetLadderData(_currencyConstantsProvider!);
      print("ladder exist in call initialApi 4");
      if (ladderLoaded && mounted) {
        setState(() {
          ladderDataNotLoaded = false;
        });
      }
    } on HttpApiException catch (err) {
      print(err);
    }
  }

  Future<void> refreshDataAtSimulation() async {
    try {
      await _tradesProvider!.fetchTrades(_currencyConstantsProvider!);
      await _orderProvider!.fetchOrders(_currencyConstantsProvider!);
      await _positionProvider!.fetchPositions(_currencyConstantsProvider!);
      await _ladderProvider!.fetchAllLadder(_currencyConstantsProvider!);
      await _activityProvider!.fetchActivities();
      await _customHomeAppBarProvider!.fetchUserAccountDetails();
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      print("refreshDataAtSimulation function $err");
    }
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
                        onPressed: () {
                          ToggleAllLadderActivationStatusRequest requestBody =
                          ToggleAllLadderActivationStatusRequest(
                              ladStatus:
                              forDeactivating ? "INACTIVE" : "ACTIVE");
                          TradeMainRestApiService()
                              .allLadderToggleActivationStatus(requestBody)
                              .then((value) {
                            refreshDataAtSimulation();
                            Navigator.pop(context);
                            Fluttertoast.showToast(msg: value.message!);
                            _tradeMainProvider!.getActiveLadderTickers(context);
                            // bottom navigation bar navigator.push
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
      double multiple, int stockId, BuildContext context) async {
    await SimulateRestApiService()
        .simulateStock(SimulateStockRequest(
      simulatePriceByStepSizeMultiple: multiple,
      tickerId: stockId,
    ))
        .then((res) {
      if (res?.status == false) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content:
            Text("Target price reached all stocks sold successfully")));
      }
    }).catchError((err) {
      print("simulation function error $err");
    });
  }

  List mainPageList = [];
  ThemeProvider themeProvider = new ThemeProvider();

  late TabController _tabController;

  List ladderlist1 = [];

  @override
  void dispose() {
    _tabController.dispose();
    simulationTimmer?.cancel();
    super.dispose();
  }

  bool ladderDataNotLoaded = true;

  @override
  Widget build(BuildContext context) {
    tradeMainProvider = Provider.of<TradeMainProvider>(context, listen: true);
    ladderProvider = Provider.of<LadderProvider>(context, listen: true);
    double screenWidth = screenWidthRecognizer(context);

    return SafeArea(
      child: Center(
        child: Stack(
          children: [
            Center(
              child: Container(
                width: screenWidth,
                child: Consumer<TradeMainProvider>(builder: (_, state, __) {
                  Widget downloadCsv = setDownloadCsvDialog();
                    return DefaultTabController(
                      length: 5,
                      child: Scaffold(
                        drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
                        key: _key,
                        // backgroundColor: Colors.red,
                        floatingActionButtonLocation:
                        FloatingActionButtonLocation.miniEndFloat,
                        backgroundColor: (themeProvider.defaultTheme)
                            ? Color(0xfff0f0f0) //Color(0XFFF5F5F5)
                            : Color(0xFF15181F),
                        body: Stack(
                          children: [

                            Column(
                              children: [

                                SizedBox(
                                  height: 45,
                                ),

                                SizedBox(
                                  height: 0,
                                ),

                                tradeTabBarBtnWidget(),

                                tradeTabBarChildrenWidget(tradeMainState: state),

                                Container(),
                              ],
                            ),


                            if (widget.enableBackButton == false &&
                                widget.enableMenuButton == true)
                              CustomHomeAppBarWithProviderNew(
                                backButton: false,
                                leadingAction:
                                _triggerDrawer, //these leadingAction button is not working, I have tired making it work, but it isn't.
                              ),
                          ],
                        ),
                      ),
                    );
                  }
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget setDownloadCsvDialog() {
    switch (_tabController.index) {
      case 3:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.position ?? false
                ? Container() // positionCsvDialog(value.defaultTheme)
                : SizedBox(
              height: 10,
            );
          });
        }
      case 0:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.ladder ?? false
                ? Container() // ladderCsvDialog(value.defaultTheme)
                : SizedBox(
              height: 10,
            );
          });
        }
      case 1:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.trade ?? false
                ? Container() // tradeCsvDialog(value.defaultTheme)
                : SizedBox(height: 10);
          });
        }
      case 2:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.openOrder ?? false
                ? Container() // orderCsvDialog(value.defaultTheme)
                : SizedBox(
              height: 10,
            );
          });
        }
      case 4:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.activity ?? false
                ? Container() // activityDownloadCsvDialog(value.defaultTheme)
                : SizedBox(
              height: 10,
            );
          });
        }
      default:
        {
          return Consumer<ThemeProvider>(builder: (context, value, child) {
            return _tradeMainProvider?.isAbleToSendCsv.ladder ?? false
                ? Container() // ladderCsvDialog(value.defaultTheme)
                : SizedBox();
          });
        }
    }
  }

  Widget tradeTabBarBtnWidget() {

    if(_orderProvider!.isSuperUser) {
      tabsButtonVisibility = [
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
        },
            () {
          if (_orderProvider!.orders != null) {
            _orderProvider?.defaultVisibilitySOfHiddenOrderBtns =
                _orderProvider!.hiddenOrders!.data!.length;
          }
        },
            () {
          if (_positionProvider!.positions != null) {
            _positionProvider?.defaultVisibilitySOfPositionBtns =
                _positionProvider!.positions!.data!.length;
          }
        },
      ];
    } else {
      tabsButtonVisibility = [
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
        },
            () {
          if (_positionProvider!.positions != null) {
            _positionProvider?.defaultVisibilitySOfPositionBtns =
                _positionProvider!.positions!.data!.length;
          }
        },
      ];
    }


    return Container(
      color: Color(0xff2c2c31),
      child: Padding(
        padding: const EdgeInsets.only(top: 6, bottom: 6.0),
        child: Container(
          color: Color(0xff1d1d1f),
          height: 35,
          child: TabBar(
            isScrollable: false,
            // tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            indicatorPadding: EdgeInsets.zero,
            indicator: BoxDecoration(
              color: Color(0xff1a94f2),
              borderRadius: BorderRadius.circular(3),
            ),
            labelPadding: const EdgeInsets.symmetric(horizontal: 0),
            padding: const EdgeInsets.symmetric(horizontal: 0),
            // indicatorWeight: 100,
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
            // tabs: _tabs,
            tabs: (_orderProvider!.isSuperUser)?[
              Tab(
                  child: Consumer<ThemeProvider>(builder: (context, value, child) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20.0),
                      child: FittedBox(
                        child: Text(
                            "Ladders",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 0)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                            // color: (tradeMainProvider.tabBarIndex == 0)
                            //     ? Colors.blue
                            //     : value.defaultTheme
                            //     ? Colors.black
                            //     : Colors.white
                            )
                          ),
                      ),
                    );
                    }
                  )
              ),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Trades",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 1)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 1)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Orders",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 2)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 2)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Hidden Orders",
                          style: GoogleFonts.poppins(
                              color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 3 )
                                  ? Colors.white
                                  : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 2)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 3 )
                              //     ? Colors.blue
                              //     : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 2)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10.0),
                    child: FittedBox(
                      child: Text("Positions",
                          style: GoogleFonts.poppins(
                              color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 4 )
                                  ? Colors.white
                                  : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 3)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 4 )
                              //     ? Colors.blue
                              //     : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 3)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: Text("Activity",
                        style: GoogleFonts.poppins(
                            color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 5 )
                                ? Colors.white
                                : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 4)
                                ? Colors.white
                                : Color(0xffA2B0BC)
                            // color: (_orderProvider!.isSuperUser && tradeMainProvider.tabBarIndex == 5 )
                            //     ? Colors.blue
                            //     : (_orderProvider!.isSuperUser == false && tradeMainProvider.tabBarIndex == 4)
                            //     ? Colors.blue
                            //     : value.defaultTheme
                            //     ? Colors.black
                            //     : Colors.white
                        )));
              })),
            ]:[
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15.0),
                  child: FittedBox(
                    child: Text("Ladders",
                        style: TextStyle(
                            color: (tradeMainProvider.tabBarIndex == 0)
                                ? Colors.white
                                : Color(0xffA2B0BC)
                            // color: (tradeMainProvider.tabBarIndex == 0)
                            //     ? Colors.blue
                            //     : value.defaultTheme
                            //     ? Colors.black
                            //     : Colors.white
                        )),
                  ),
                );
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Trades",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 1)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 1)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Orders",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 2)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 2)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10.0),
                    child: FittedBox(
                      child: Text("Positions",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 3)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 3)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
              Tab(child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15.0),
                    child: FittedBox(
                      child: Text("Activity",
                          style: GoogleFonts.poppins(
                              color: (tradeMainProvider.tabBarIndex == 4)
                                  ? Colors.white
                                  : Color(0xffA2B0BC)
                              // color: (tradeMainProvider.tabBarIndex == 4)
                              //     ? Colors.blue
                              //     : value.defaultTheme
                              //     ? Colors.black
                              //     : Colors.white
                          )),
                    ));
              })),
            ],
          ),
        ),
      ),
    );
  }

  Widget tradeTabBarChildrenWidget(
      {required TradeMainProvider tradeMainState}) {
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        physics: NeverScrollableScrollPhysics(),
        dragStartBehavior: DragStartBehavior.down,
        children: (_orderProvider!.isSuperUser)?[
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

          HiddenOrdersTab(
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),

          PositionsTab(
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),

          const ActivityTab(),

          // const FavoriteTab()
        ]:[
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

          PositionsTab(
              selectedTicker: selectedTickerSimulation != "Select ticker"
                  ? selectedTickerSimulation
                  : null),

          const ActivityTab(),

          // const FavoriteTab()
        ],
      ),
    );
  }
}
