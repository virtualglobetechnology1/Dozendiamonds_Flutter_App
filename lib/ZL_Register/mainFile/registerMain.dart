import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/buy_sell_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AC_trades/stateManagement/trades_provider.dart';
import 'package:dozen_diamond/AD_Orders/stateManagement/order_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZH_analysisPriceVsNumberOfStocks/stateManagement/analyticsDateProvider.dart';
import 'package:dozen_diamond/ZI_Search/stateManagement/selected_stock_socket_provider.dart';
import 'package:dozen_diamond/ZI_Search/stateManagement/socketProvider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/global/constants/theme_manager.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'dart:io';

import '../screens/signup_page.dart';

const appTextStyle =
    TextStyle(color: Colors.white, fontFamily: "Roboto_Condensed");

ThemeManager themeManager = new ThemeManager();

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  HttpOverrides.global = MyHttpOverrides();
  runApp(const LoginMain());
}

class LoginMain extends StatefulWidget {
  const LoginMain({Key? key}) : super(key: key);

  @override
  State<LoginMain> createState() => _LoginMainState();
}

class _LoginMainState extends State<LoginMain> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: ThemeProvider()),
          ChangeNotifierProvider.value(value: BuySellProvider()),
          ChangeNotifierProvider.value(value: SocketProvider()),
          ChangeNotifierProvider.value(value: CustomHomeAppBarProvider()),
          ChangeNotifierProvider.value(value: SelectedStockSocketProvider()),
          ChangeNotifierProvider.value(value: CreateLadderProvider()),
          ChangeNotifierProvider.value(value: StockPriceListener()),
          ChangeNotifierProvider.value(value: PositionProvider()),
          ChangeNotifierProvider.value(value: LadderProvider()),
          ChangeNotifierProvider.value(value: TradesProvider()),
          ChangeNotifierProvider.value(value: OrderProvider()),
          ChangeNotifierProvider.value(value: ActivityProvider()),
          ChangeNotifierProvider.value(value: TradeMainProvider()),
          ChangeNotifierProvider.value(value: FundsProvider()),
          ChangeNotifierProvider.value(value: DateTimeProvider()),
        ],
        child: Consumer<ThemeProvider>(builder: (context, value, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter LoginPage',
            theme: value.defaultTheme
                ? themeManager.defaultThemeData
                : themeManager.darkThemeData,

            routes: {
              "/": (context) => SignUpPage(),
            },
            // home: const LoginPage(),
          );
        }));
  }
}
