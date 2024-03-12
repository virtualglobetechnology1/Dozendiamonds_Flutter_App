import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/Splash_Screen/Screen/splashScreen.dart';
import 'package:dozen_diamond/global/constants/theme_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../AB_ladder/stateManagement/buy_sell_provider.dart';
import '../../ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import '../../ZI_search/stateManagement/dataProvider.dart';
import '../../ZI_search/stateManagement/selected_stock_socket_provider.dart';
import '../../ZI_search/stateManagement/socketProvider.dart';
import '../../ZZZZY_tradingMainPage/stateManagement/global_state_provider.dart';
import '../../createLadder/stateManagement/create_ladder_provider.dart';
import '../../global/services/stock_price_listener.dart';
import '../../login/screens/login_page.dart';
import 'dart:io';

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
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: ThemeProvider()),
        ChangeNotifierProvider.value(value: DataProvider()),
        ChangeNotifierProvider.value(value: BuySellProvider()),
        ChangeNotifierProvider.value(value: SocketProvider()),
        ChangeNotifierProvider.value(value: CustomHomeAppBarProvider()),
        ChangeNotifierProvider.value(value: SelectedStockSocketProvider()),
        ChangeNotifierProvider.value(value: GLobalStateProvider()),
        ChangeNotifierProvider.value(value: CreateLadderProvider()),
        ChangeNotifierProvider.value(value: StockPriceListener()),
      ],
      child: Consumer<ThemeProvider>(builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter LoginPage',
          theme: value.defaultTheme
              ? themeManager.defaultThemeData
              : themeManager.darkThemeData,

          routes: {
            "/": (context) => SplashScreen(),
          },

          // home: const LoginPage(),
        );
      }),
    );
  }
}
