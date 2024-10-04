import 'package:dozen_diamond/Settings/models/multiple_ladder_support_request.dart';
import 'package:dozen_diamond/Settings/screens/trading_options_info.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:dozen_diamond/Settings/stateManagement/setting_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:provider/provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import 'package:flutter/material.dart';

import 'package:dozen_diamond/Settings/widgets/switch_trading.dart';

import '../../global/constants/shared_preferences_manager.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  var switchOnOff = false;
  ThemeProvider? _themeProvider;
  TradeMainProvider? _tradeMainProvider;
  TextStyle checkerFont = TextStyle(fontSize: 16);
  late SettingProvider settingProvider;
  //
  late CurrencyConstants currencyConstants;
  void initState() {
    super.initState();
    _themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
  }

  void callInitialApi() async {
    try {
      _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      print(err.errorTitle);
    }
  }

  Future<void> getUserLadderSupportSettings() async {
    try {
      await SettingRestApiService().getMultipleLadderSupport().then((res) {
        if (res?.status == true) {
          setState(() {
            switchOnOff = res?.data?.regMultipleLadderSupport ?? false;
          });
        }
      });
    } on HttpApiException catch (err) {
      print(err.errorTitle);
    }
  }

  Future<void> userLadderSetting() async {
    try {
      await SettingRestApiService()
          .multipleLadderSupport(MultipleLadderSupportRequest(
        regMultipleLadderSupport: switchOnOff,
      ))
          .then((res) {
        if (res?.status == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                res?.msg ?? "",
              ),
            ),
          );
        }
      });
    } on HttpApiException catch (err) {
      print(err.errorTitle);
    }
  }

  Widget ladderOption() {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ladder options", style: TextStyle(fontSize: 17)),
          SizedBox(height: 10),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Ladder Creation Type"),
                Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(children: [
                        Text("Easy"),
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: Checkbox(
                            tristate: true, // Example with tristate
                            value:
                                (settingProvider.selectedLadderCreationType ==
                                    "beginner"),
                            activeColor: Colors.blue,
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue),
                            onChanged: (bool? newValue) async {
                              settingProvider.selectedLadderCreationType =
                                  "beginner";
                              await SharedPreferenceManager
                                  .saveLadderCreationType(settingProvider
                                      .selectedLadderCreationType);
                            },
                          ),
                        ),
                      ]),
                      Row(children: [
                        Text("Detailed"),
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: Checkbox(
                            tristate: true, // Example with tristate
                            value:
                                (settingProvider.selectedLadderCreationType ==
                                    "advance"),
                            activeColor: Colors.blue,
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue),
                            onChanged: (bool? newValue) async {
                              settingProvider.selectedLadderCreationType =
                                  'advance';
                              await SharedPreferenceManager
                                  .saveLadderCreationType(settingProvider
                                      .selectedLadderCreationType);
                            },
                          ),
                        ),
                      ]),
                      Row(children: [
                        Text("Custom"),
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: Checkbox(
                            tristate: true, // Example with tristate
                            value:
                                (settingProvider.selectedLadderCreationType ==
                                    "custom"),
                            activeColor: Colors.blue,
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue),
                            onChanged: (bool? newValue) async {
                              settingProvider.selectedLadderCreationType =
                                  'custom';
                              await SharedPreferenceManager
                                  .saveLadderCreationType(settingProvider
                                      .selectedLadderCreationType);
                            },
                          ),
                        ),
                      ])
                    ])
              ])
        ],
      ),
    );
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

  Widget multipleLadder() {
    Widget header(String title) {
      return Container(
        alignment: Alignment.topLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ),
            StatefulBuilder(
              builder: (context, setLocalState) {
                return Switch(
                  inactiveTrackColor: Colors.grey,
                  inactiveThumbColor: Colors.white,
                  activeColor: const Color(0xFF0099CC),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: switchOnOff,
                  onChanged: (value) async {
                    setLocalState(() {
                      switchOnOff = value;
                    });
                    await userLadderSetting();
                  },
                );
              },
            )
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          child: const Text("Ladder Creation",
              style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(
          height: 10.0,
        ),
        header(
          "Enable Multiple Ladder Creation",
        ),
        const SizedBox(
          height: 30.0,
        )
      ],
    );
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
              style: TextStyle(fontSize: 17),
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

  Widget switchCountry() {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Country options", style: TextStyle(fontSize: 17)),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text("Switch to USA"),
            Switch(
              value: currencyConstants.isCountryUsa,
              onChanged: (value) {
                currencyConstants.isCountryUsa = value;
              },
              inactiveTrackColor: Colors.grey,
              inactiveThumbColor: Colors.white,
              activeColor: const Color(0xFF0099CC),
            )
          ])
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    currencyConstants = Provider.of<CurrencyConstants>(context, listen: true);
    settingProvider = Provider.of<SettingProvider>(context, listen: true);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: screenWidth == 0 ? null : screenWidth,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // header(),
                        Container(
                          margin: const EdgeInsets.only(
                              left: 15, top: 20, bottom: 20),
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
                        SizedBox(
                          height: 30,
                        ),
                        switchCountry(),
                        SizedBox(
                          height: 30,
                        ),
                        ladderOption(),
                        displaySettings(multipleLadder),
                      ],
                    ),
                  ),
                ),
              ),
              CustomHomeAppBarWithProvider(
                backButton: true,
                widthOfWidget: screenWidth,
                isForPop:
                    true, //these leadingAction button is not working, I have tired making it work, but it isn't.
              )
            ],
          ),
        ),
      ),
    );
  }
}
