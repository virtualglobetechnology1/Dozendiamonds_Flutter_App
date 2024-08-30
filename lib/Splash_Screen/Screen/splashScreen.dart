import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AC_trades/stateManagement/trades_provider.dart';
import 'package:dozen_diamond/AD_Orders/stateManagement/order_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZM_mpin/screens/mpin_validator_page.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/services/socket_manager.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:dozen_diamond/login/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SocketManager socketManager = SocketManager();
  FocusNode pinFocusNode = FocusNode();
  LadderProvider? _ladderProvider;
  OrderProvider? _orderProvider;
  ActivityProvider? _activityProvider;
  PositionProvider? _positionProvider;
  TradesProvider? _tradesProvider;
  final textEditingController = TextEditingController();
  TradeMainProvider? _tradeMainProvider;
  ApiStateProvider? _apiStateProvider;
  FundsProvider? _fundsProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;

  void initState() {
    super.initState();
    _apiStateProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    _orderProvider = Provider.of(context, listen: false);
    _positionProvider = Provider.of(context, listen: false);
    _activityProvider = Provider.of(context, listen: false);
    _tradesProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    socketManager.initializeSocket().then((value) {
      Provider.of<StockPriceListener>(context, listen: false)
          .updateSocketConnection = socketManager.socket;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(pinFocusNode);
    });
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ));
    });
    // callInitialApi();
  }

  Future<void> callInitialApi() async {
    try {
      SharedPreferences value = await SharedPreferences.getInstance();

      if (value.getInt("reg_id") != null) {
        await _fundsProvider!.getAccountDetail();
        await _customHomeAppBarProvider!.fetchUserAccountDetails();
        await _customHomeAppBarProvider!.getAppPackageInfo();

        await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
        await _tradeMainProvider!.initialGetLadderData();
        await _ladderProvider!.fetchAllLadder();
        await _tradeMainProvider!.getActiveLadderTickers(context);
        await _tradesProvider!.fetchTrades();
        await _orderProvider!.fetchOrders();
        await _positionProvider!.fetchPositions();
        await _activityProvider!.fetchActivities();
        _customHomeAppBarProvider!.getFieldVisibilityOfAccountInfoBar();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinValidatorPage(),
          ),
        );
      } else {
        Future.delayed(Duration(seconds: 3), () {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (_) => const LoginPage(),
          ));
        });
      }
    } on HttpApiException catch (err) {
      restApiErrorDialog(context,
          error: err, apiState: _apiStateProvider!, action: callInitialApi);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('lib/Splash_Screen/assets/dozen-unscreen.gif',
              height: 200, width: 200),
          // Align(
          //     alignment: Alignment.bottomCenter,
          //     child: Text("Dozen Diamonds",
          //         style: TextStyle(color: Colors.white))),
        ],
      )),
    ));
  }
}
