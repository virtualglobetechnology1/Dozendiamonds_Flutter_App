import 'package:dozen_diamond/Provider/buy_sell_provider.dart';
import 'package:dozen_diamond/Provider/global_state_provider.dart';
import 'package:dozen_diamond/Provider/selected_stock_socket_provider.dart';
import 'package:dozen_diamond/screens/analytics.dart';
import 'package:dozen_diamond/screens/select_analysis_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'Provider/dataProvider.dart';
import 'Provider/simulationProvider.dart';
import 'Provider/socketProvider.dart';
import 'screens/login_page.dart';
import 'dart:io';
import 'dart:html' as html;

const appTextStyle =
    TextStyle(color: Colors.white, fontFamily: "Roboto_Condensed");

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
        ChangeNotifierProvider.value(value: DataProvider()),
        ChangeNotifierProvider.value(value: BuySellProvider()),
        ChangeNotifierProvider.value(value: SocketProvider()),
        ChangeNotifierProvider.value(value: SimulationProvider()),
        ChangeNotifierProvider.value(value: SelectedStockSocketProvider()),
        ChangeNotifierProvider.value(value: GLobalStateProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter LoginPage',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF15181F),
          textTheme: const TextTheme(
            displayLarge: appTextStyle,
            displayMedium: appTextStyle,
            displaySmall: appTextStyle,
            headlineLarge: appTextStyle,
            headlineMedium: appTextStyle,
            headlineSmall: appTextStyle,
            titleLarge: appTextStyle,
            titleMedium: appTextStyle,
            titleSmall: appTextStyle,
            bodyLarge: appTextStyle,
            bodyMedium: appTextStyle,
            bodySmall: appTextStyle,
            labelLarge: appTextStyle,
            labelMedium: appTextStyle,
            labelSmall: appTextStyle,
          ),
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: getInitialRoute(),
        routes: {
          "/": (context) => LoginPage(),
          "/select-analytics": (context) => SelectAnalysisType(),
          "/web-analytics": (context) => Analytics(
              userSelectedStock:
                  html.window.localStorage['selectedStock'] ?? "Tickers"),
        },
        // home: const LoginPage(),
      ),
    );
  }

  // Function to get the initial route from local storage
  String getInitialRoute() {
    final storedRoute = html.window.localStorage['initialRoute'];
    return storedRoute ?? '/';
  }
}
