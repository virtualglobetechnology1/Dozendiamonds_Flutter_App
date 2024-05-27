import 'package:dozen_diamond/Settings/models/multiple_ladder_support_request.dart';
import 'package:dozen_diamond/Settings/screens/theme_screen.dart';
import 'package:dozen_diamond/Settings/screens/trading_options_info.dart';
import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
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
  var switchOnOff = false;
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

  Future<void> getUserLadderSupportSettings() async {
    try {
      await SettingRestApiService().getMultipleLadderSupport().then((res) {
        ApiStateProvider().resetApiRetry();
        if (res?.status == true) {
          setState(() {
            switchOnOff = res?.data?.regMultipleLadderSupport ?? false;
          });
        }
      });
    } on HttpApiException catch (err) {
      restApiErrorDialog(context,
          error: err,
          action: getUserLadderSupportSettings,
          apiState: _apiStateProvider!);
    }
  }

  Future<void> userLadderSetting() async {
    try {
      await SettingRestApiService()
          .multipleLadderSupport(MultipleLadderSupportRequest(
        regMultipleLadderSupport: switchOnOff,
      ))
          .then((res) {
        ApiStateProvider().resetApiRetry();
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
      restApiErrorDialog(context,
          error: err, action: userLadderSetting, apiState: _apiStateProvider!);
    }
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
    double screenWidth = screenWidthRecognizer(context);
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
                        displaySettings(multipleLadder),
                      ],
                    ),
                  ),
                ),
              ),
              CustomHomeAppBarWithProvider(
                  backButton: true,
                  widthOfWidget:
                      screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                  )
            ],
          ),
        ),
      ),
    );
  }
}
