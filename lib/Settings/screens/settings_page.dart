import 'package:dozen_diamond/Settings/screens/theme_screen.dart';
import 'package:dozen_diamond/Settings/screens/trading_options_info.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:provider/provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/widgets/error_dialog.dart';
import '../../settings/models/settings_content_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:dozen_diamond/Settings/widgets/switch_trading.dart';

import '../../settings/screens/multiple_ladder_creation_setting.dart';
import '../../settings/screens/notification_page1.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  ThemeProvider? _themeProvider;
  TradeMainProvider? _tradeMainProvider;
  ApiStateProvider? _apiStateProvider;
  TextStyle checkerFont = TextStyle(fontSize: 16);
  //
  void initState() {
    super.initState();
    _themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
  }

  void callInitialApi() async {
    try {
      _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        apiState: _apiStateProvider!,
      );
    }
  }

  //
  final List<SettingsContentModel> settingscontentlist = [
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const NotificationPage1(),
      subtitle: "Notifications and messages",
      title: "Account",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const ThemeScreen(),
      subtitle: "Change the theme of the App",
      title: "Theme",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const ThemeScreen(),
      subtitle: "Select your Trading Options",
      title: "Trading Options",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const MultipleLadderCreation(),
      subtitle: "Enabling and Disabling Multiple Ladder Creation",
      title: "Ladder Creation",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const Text(""),
      subtitle: "Invite Friends, Past Invites",
      title: "Free Stocks",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const Text(""),
      subtitle: "Status, Balance, Docs, Taxes",
      title: "Account Summary",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const Text(""),
      subtitle: "Deposits, Withdrawals",
      title: "Transfers",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
      ),
      routes: const Text(""),
      subtitle: "Traders, Dividends, Transfers",
      title: "History",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
      ),
      routes: const Text(""),
      subtitle: "Support, Guides",
      title: "Help",
    ),
    SettingsContentModel(
      icons: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Colors.white,
      ),
      routes: const Text(""),
      subtitle: "IRHSI 992555960",
      title: "Account No.",
    ),
  ];
  Widget header() {
    return Container(
      alignment: Alignment.topLeft,
      margin: const EdgeInsets.only(
        left: 20,
        top: 10,
        bottom: 10,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Total Value",
            style: TextStyle(
              color: Color(0xFF0099CC),
              fontSize: 24,
            ),
          ),
          Text(
            "₹ 10,000.50",
            style: TextStyle(
              color: Color(0xFF0099CC),
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget mainContent() {
    return Expanded(
        child: SingleChildScrollView(
      child: Column(
        children: settingscontentlist
            .map(
              (e) => Consumer<ThemeProvider>(builder: (context, value, child) {
                return Column(
                  children: [
                    ListTile(
                      dense: true,
                      trailing: Icon(Icons.arrow_forward_ios_rounded,
                          size: 18,
                          color:
                              value.defaultTheme ? Colors.black : Colors.white),
                      title: Text(
                        e.title,
                        style: const TextStyle(fontSize: 18),
                      ),
                      subtitle: Text(
                        e.subtitle,
                        style: const TextStyle(fontSize: 16),
                      ),
                      onTap: () async {
                        print(
                            "Here is your route before ${settingscontentlist[2].routes}");
                        if (e.routes == settingscontentlist[1].routes ||
                            e.routes == settingscontentlist[2].routes) {
                          print("Here is your route ${e.routes}");
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => e.routes,
                            ),
                          );
                        } else {
                          Fluttertoast.showToast(
                              msg: "This feature will unlock soon");
                        }

                        // print("test$test");
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Divider(
                        color: value.defaultTheme
                            ? Colors.black54
                            : Colors.white54,
                        thickness: 1,
                      ),
                    )
                  ],
                );
              }),
            )
            .toList(),
      ),
    ));
  }

  Widget themeChanger() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        "Theme",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      Padding(
        padding: const EdgeInsets.only(top: 5.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // header(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Default", style: checkerFont),
                Consumer<ThemeProvider>(builder: (context, value, child) {
                  return Radio<ThemeController>(
                      value: ThemeController.Dark,
                      groupValue: value.themeController,
                      onChanged: (value) {
                        _themeProvider?.themeController = value!;

                        _themeProvider?.defaultTheme = false;
                      });
                }),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Light", style: checkerFont),
                Consumer<ThemeProvider>(builder: (context, value, child) {
                  return Radio<ThemeController>(
                      value: ThemeController.Light,
                      groupValue: value.themeController,
                      onChanged: (value) {
                        _themeProvider?.themeController = value!;

                        _themeProvider?.defaultTheme = true;
                      });
                }),
              ],
            ),
          ],
        ),
      ),
    ]);
  }

  Widget displaySettings(Function targetfunction) {
    return Container(
        padding: EdgeInsets.only(left: 15), child: targetfunction());
  }

  Widget tradingOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Trading Options",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => TradingOptionsInfo()));
              },
              icon: Icon(Icons.info_outline),
              iconSize: 20,
            )
          ],
        ),
        switchTarding(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // header(),
                  Container(
                    margin:
                        const EdgeInsets.only(left: 15, top: 20, bottom: 20),
                    child: const Text(
                      "Settings",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 30,
                      ),
                    ),
                  ),
                  displaySettings(themeChanger),
                  SizedBox(
                    height: 20,
                  ),
                  displaySettings(tradingOptions),
                  // mainContent(),
                ],
              ),
            ),
            CustomHomeAppBarWithProvider(backButton: true),
          ],
        ),
      ),
    );
  }
}
