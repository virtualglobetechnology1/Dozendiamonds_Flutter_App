import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AC_trades/stateManagement/trades_provider.dart';
import 'package:dozen_diamond/AD_Orders/stateManagement/order_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/DD_Navigation/services/drawer_rest_api_service.dart';
import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/navigateAuthentication/screens/navigate_authentication_screen.dart';
import 'package:dozen_diamond/navigateAuthentication/stateManagement/navigate_authentication_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../global/functions/helper.dart';
import '../../settings/screens/settings_page.dart';

class NavigationDrawerWidget extends StatefulWidget {
  final Function? updateIndex;
  const NavigationDrawerWidget({super.key, this.updateIndex});

  @override
  State<NavigationDrawerWidget> createState() => _NavigationDrawerWidgetState();
}

class _NavigationDrawerWidgetState extends State<NavigationDrawerWidget> {
  String username = "";
  bool showAccountOption = false;
  LadderProvider? _ladderProvider;
  OrderProvider? _orderProvider;
  ActivityProvider? _activityProvider;
  PositionProvider? _positionProvider;
  TradesProvider? _tradesProvider;
  TradeMainProvider? _tradeMainProvider;
  FundsProvider? _fundsProvider;
  late NavigationProvider _navigationProvider;
  late NavigateAuthenticationProvider navigateAuthenticationProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;
  CurrencyConstants? _currencyConstantsProvider;
  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _tradeMainProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    _orderProvider = Provider.of(context, listen: false);
    _positionProvider = Provider.of(context, listen: false);
    _activityProvider = Provider.of(context, listen: false);
    _tradesProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _currencyConstantsProvider = Provider.of(context, listen: false);
    SharedPreferences.getInstance().then((value) {
      setState(() {
        username = value.getString("reg_user") ?? "";
      });
    });
    _navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    navigateAuthenticationProvider =
        Provider.of<NavigateAuthenticationProvider>(context, listen: true);
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(4.0)),
      child: Drawer(
        elevation: 10,
        child: Consumer<ThemeProvider>(builder: (context, value, child) {
          return Container(
            color: value.defaultTheme ? Color(0xFFF6F1EE) : Color(0xFF15181F),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.07),
                Column(
                  children: [
                    Image.asset(
                      "lib/global/assets/images/ic_profile.png",
                      color: value.defaultTheme ? Colors.black : Colors.white70,
                      height: 80,
                      width: 80,
                    ),
                    Text(
                      username,
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(
                  thickness: 0.8,
                  color: value.defaultTheme ? Colors.black : Colors.white70,
                  height: 0.3,
                ),
                // Container(
                //   decoration: BoxDecoration(
                //     color:
                //         value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                //   ),
                //   child: ListTile(
                //     onTap: () {
                //       Fluttertoast.showToast(
                //           msg: "This feature will unlock soon");
                //       // Navigator.of(context).pop();
                //       // Navigator.of(context).push(MaterialPageRoute(
                //       //   builder: (context) {
                //       //     return SupportAppPage(
                //       //       updateIndex: widget.updateIndex,
                //       //       title: 'Profile',
                //       //     );
                //       //   },
                //       // ));
                //     },
                //     leading: Icon(
                //       FontAwesomeIcons.solidUser,
                //       size: 25,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     title: Text(
                //       'Profile',
                //       style: TextStyle(fontSize: 15),
                //     ),
                //   ),
                // ),
                // Container(
                //   decoration: BoxDecoration(
                //     color:
                //         value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                //   ),
                //   child: ListTile(
                //     onTap: () {
                //       showAccountOption = !showAccountOption;
                //       _updateState();
                //       // Navigator.of(context).pop();
                //       // Navigator.of(context).pushReplacement(MaterialPageRoute(
                //       //   builder: (context) {
                //       //     return BottomNavigationbar(
                //       //       enableBackButton: false,
                //       //       enableMenuButton: true,
                //       //       bottomNavigatonIndex: 0,
                //       //     );
                //       //   },
                //       // ));
                //     },
                //     leading: Image.asset(
                //       "lib/global/assets/icons/ic_wallet.png",
                //       width: 25,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     trailing: Icon(
                //       showAccountOption
                //           ? Icons.keyboard_arrow_up
                //           : Icons.keyboard_arrow_down,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     title: const Text(
                //       'Account',
                //       style: TextStyle(fontSize: 15),
                //     ),
                //   ),
                // ),
                if (showAccountOption) ...[
                  // Divider(
                  //   color: Colors.white70,
                  //   height: 1,
                  // ),
                  Container(
                    decoration: BoxDecoration(
                      color: value.defaultTheme
                          ? Colors.white54
                          : Color(0xFF15181F),
                    ),
                    child: ListTile(
                      onTap: () {
                        Fluttertoast.showToast(
                            msg: "This feature will unlock soon");
                      },
                      // leading: Image.asset(
                      //   "lib/global/assets/icons/suitcase.png",
                      //   width: 25,
                      //   color: Colors.white70,
                      // ),
                      title: Container(
                        margin: EdgeInsets.only(left: 70),
                        child: const Text(
                          'Rebalance frequency',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  Divider(
                    color: Colors.white70,
                    height: 1,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: value.defaultTheme
                          ? Colors.white54
                          : Color(0xFF15181F),
                    ),
                    child: ListTile(
                      onTap: () {
                        Fluttertoast.showToast(
                            msg: "This feature will unlock soon");
                      },
                      // leading: Image.asset(
                      //   "lib/global/assets/icons/suitcase.png",
                      //   width: 70,
                      //   color: Colors.white70,
                      // ),
                      title: Container(
                        margin: EdgeInsets.only(left: 70),
                        child: const Text(
                          'Review allocation',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  // Divider(
                  //   color: Colors.white70,
                  //   height: 1,
                  // ),
                  Container(
                    decoration: BoxDecoration(
                      color: value.defaultTheme
                          ? Colors.white54
                          : Color(0xFF15181F),
                    ),
                    child: ListTile(
                      onTap: () {
                        Fluttertoast.showToast(
                            msg: "This feature will unlock soon");
                      },
                      // leading: Image.asset(
                      //   "lib/global/assets/icons/suitcase.png",
                      //   width: 70,
                      //   color: Colors.white70,
                      // ),
                      title: Container(
                        margin: EdgeInsets.only(left: 70),
                        child: const Text(
                          'Review ladder',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  Divider(
                    color: Colors.white70,
                    height: 1,
                  ),
                ],
                Container(
                  decoration: BoxDecoration(
                    color:
                        value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).pop();
                      _navigationProvider.selectedIndex = 1;
                    },
                    leading: Image.asset(
                      "lib/global/assets/icons/suitcase.png",
                      width: 25,
                      color: value.defaultTheme ? Colors.black : Colors.white70,
                    ),
                    title: const Text(
                      'Trade',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color:
                        value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.of(context).pop();
                      _navigationProvider.selectedIndex = 2;
                    },
                    leading: Image.asset(
                      "lib/global/assets/icons/data-analytics-icon.png",
                      width: 25,
                      color: value.defaultTheme ? Colors.black : Colors.white70,
                    ),
                    title: const Text(
                      'Analytics',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const SettingPage(),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          value.defaultTheme ? Colors.white : Color(0xFF15181F),
                    ),
                    child: ListTile(
                      leading: Icon(
                        Icons.settings_rounded,
                        color:
                            value.defaultTheme ? Colors.black : Colors.white70,
                      ),
                      title: Text(
                        "Settings",
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                  ),
                ),
                // Container(
                //   decoration: BoxDecoration(
                //     color:
                //         value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                //   ),
                //   child: ListTile(
                //     onTap: () {
                //       Fluttertoast.showToast(
                //           msg: "This feature will unlock soon");
                //       // Navigator.of(context).pop();
                //       // Navigator.of(context).push(MaterialPageRoute(
                //       //   builder: (context) {
                //       //     // return SupportAppPage(
                //       //     //   updateIndex: widget.updateIndex,
                //       //     //   title: 'Faqs',
                //       //     // );
                //       //     // return SelectAccount();
                //       //   },
                //       // ));
                //     },
                //     leading: Image.asset(
                //       "lib/global/assets/icons/ic_faqs.png",
                //       width: 25,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     title: const Text(
                //       'Faqs',
                //       style: TextStyle(fontSize: 15),
                //     ),
                //   ),
                // ),
                // Container(
                //   decoration: BoxDecoration(
                //     color:
                //         value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                //   ),
                //   child: ListTile(
                //     onTap: () {
                //       // Navigator.of(context).pop();
                //       // Navigator.of(context).push(MaterialPageRoute(
                //       //   builder: (context) {
                //       //     return SupportAppPage(
                //       //       title: 'Support',
                //       //       updateIndex: widget.updateIndex,
                //       //     );
                //       //   },
                //       // ));
                //       Fluttertoast.showToast(
                //           msg: "This feature will unlock soon");
                //     },
                //     leading: Image.asset(
                //       "lib/global/assets/icons/ic_support.png",
                //       width: 25,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     title: const Text(
                //       'Support',
                //       style: TextStyle(fontSize: 15),
                //     ),
                //   ),
                // ),
                // Container(
                //   decoration: BoxDecoration(
                //     color:
                //         value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                //   ),
                //   child: ListTile(
                //     onTap: () {
                //       Fluttertoast.showToast(
                //           msg: "This feature will unlock soon");

                //       // Fluttertoast.showToast(
                //       //     msg: "This feature will unlock soon");
                //     },
                //     leading: Image.asset(
                //       "lib/global/assets/icons/ic_about.png",
                //       width: 25,
                //       color: value.defaultTheme ? Colors.black : Colors.white70,
                //     ),
                //     title: const Text(
                //       'About',
                //       style: TextStyle(fontSize: 15),
                //     ),
                //   ),
                // ),
                // kIsWeb
                //     ? Container(
                //         decoration: BoxDecoration(
                //           color: value.defaultTheme
                //               ? Colors.white54
                //               : Color(0xFF15181F),
                //         ),
                //         child: ListTile(
                //           onTap: () {
                //             if (kIsWeb) {
                //               // Navigator.of(context).push(MaterialPageRoute(
                //               //   builder: (context) {
                //               //     return InstallAppPage();
                //               //   },
                //               // ));
                //             } else {
                //               Fluttertoast.showToast(
                //                   msg: "This feature will unlock soon");
                //             }
                //             // Fluttertoast.showToast(
                //             //     msg: "This feature will unlock soon");
                //           },
                //           leading: Icon(
                //             Icons.install_mobile,
                //             size: 25,
                //             color: value.defaultTheme
                //                 ? Colors.black
                //                 : Colors.white70,
                //           ),
                //           title: const Text(
                //             'Install the App',
                //             style: TextStyle(fontSize: 15),
                //           ),
                //         ),
                //       )
                // : SizedBox(),
                Container(
                  decoration: BoxDecoration(
                    color:
                        value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      showCustomAlertDialogFromHelper(context,
                          "Are you sure you want to reset your simulation account?",
                          () async {
                        resetSimulationAccountRequest();
                      });
                    },
                    leading: Icon(
                      Icons.loop,
                      color: value.defaultTheme ? Colors.black : Colors.white70,
                    ),
                    title: const Text(
                      'Reset complete simulation',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color:
                        value.defaultTheme ? Colors.white54 : Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      showCustomAlertDialogFromHelper(
                          context, "Are you sure you want to logout", () {
                        SharedPreferences.getInstance().then((value) async {
                          await value.remove("reg_id");
                          await value.remove("reg_user");
                          Navigator.of(context).pop();
                          navigateAuthenticationProvider.selectedIndex = 1;

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    NavigateAuthenticationScreen()),
                            (Route<dynamic> route) =>
                                false, // this removes all previous routes
                          );

                          // Navigator.of(context).pushRemove(
                          //     '/', (Route<dynamic> route) => false);
                        });
                      });
                    },
                    leading: Image.asset(
                      "lib/global/assets/icons/ic_logout.png",
                      width: 25,
                      color: value.defaultTheme ? Colors.black : Colors.white70,
                    ),
                    title: const Text(
                      'Log Out',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  void resetSimulationAccountRequest() async {
    try {
      await DrawerRestApiService().resetCompleteSimulation();
      await _customHomeAppBarProvider!.fetchUserAccountDetails();
      await _fundsProvider!.callInitialApi();
      await _customHomeAppBarProvider!.getAppPackageInfo();
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
      await _tradeMainProvider!
          .initialGetLadderData(_currencyConstantsProvider!);
      await _ladderProvider!.fetchAllLadder(_currencyConstantsProvider!);
      await _tradeMainProvider!.getActiveLadderTickers(context);
      await _tradesProvider!.fetchTrades(_currencyConstantsProvider!);
      await _orderProvider!.fetchOrders(_currencyConstantsProvider!);
      await _positionProvider!.fetchPositions(_currencyConstantsProvider!);

      await _activityProvider!.fetchActivities();
      Scaffold.of(context).closeDrawer();
    } on HttpApiException catch (err) {
      print(err.errorTitle);
    }
  }
}
