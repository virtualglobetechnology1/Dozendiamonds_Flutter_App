import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AC_trades/stateManagement/trades_provider.dart';
import 'package:dozen_diamond/AD_Orders/stateManagement/order_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:dozen_diamond/global/widgets/responsive_widget.dart';
import 'package:provider/provider.dart';

import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import '../../global/functions/helper.dart';
import '../../global/services/socket_manager.dart';

import '../../ZM_mpin/models/get_validate_mpin_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../login/widgets/background_image.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../../login/screens/login_page.dart';
import '../services/mpin_rest_api_service.dart';

class MpinValidatorPage extends StatefulWidget {
  final bool fetchUserData;
  const MpinValidatorPage({super.key, this.fetchUserData = false});

  @override
  State<MpinValidatorPage> createState() => _MpinValidatorPageState();
}

class _MpinValidatorPageState extends State<MpinValidatorPage> {
  SocketManager socketManager = SocketManager();
  FocusNode pinFocusNode = FocusNode();
  LadderProvider? _ladderProvider;
  OrderProvider? _orderProvider;
  ActivityProvider? _activityProvider;
  PositionProvider? _positionProvider;
  TradesProvider? _tradesProvider;
  FundsProvider? _fundsProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;
  TradeMainProvider? _tradeMainProvider;
  final textEditingController = TextEditingController();

  ApiStateProvider? _apiStateProvider;
  bool _isObscure = true;

  @override
  void initState() {
    super.initState();
    _apiStateProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    _orderProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);
    _positionProvider = Provider.of(context, listen: false);
    _activityProvider = Provider.of(context, listen: false);
    _tradesProvider = Provider.of(context, listen: false);
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of<TradeMainProvider>(context, listen: false);
    _customHomeAppBarProvider!.getFieldVisibilityOfAccountInfoBar();
    socketManager.initializeSocket().then((value) {
      Provider.of<StockPriceListener>(context, listen: false)
          .updateSocketConnection = socketManager.socket;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(pinFocusNode);
    });

    // if (widget.fetchUserData) {
    //   callInitialApi();
    // }
  }

  Future<void> callInitialApi() async {
    try {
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
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
  }

  Future<void> _submitUserMpin() async {
    if (textEditingController.text.length < 6) return;
    progressbar(context);
    final pref = await SharedPreferences.getInstance();
    MpinRestApiService()
        .getValidateMpin(
      GetValidateMpinRequest(
        userId: pref.getInt("reg_id").toString(),
        mPinNo: textEditingController.text,
      ),
    )
        .then((value) {
      Navigator.of(context).pop();
      if (value!.status!) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const BottomNavigationbar(
              bottomNavigatonIndex: 0,
            ),
          ),
        );
      }
    }).catchError((err) {
      textEditingController.clear();
      Navigator.pop(context);
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    });
  }

  Widget mpinSmallScreen() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              width: 150,
              height: 150,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  "lib/global/assets/logos/dozendiamond_logo.jpeg",
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.amber,
                      alignment: Alignment.center,
                      child: const Text(
                        'Whoops!',
                        style: TextStyle(fontSize: 30),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Log in using 6-digit M-pin",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
              InkWell(
                child: Icon(
                  _isObscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white,
                ),
                onTap: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          PinCodeTextField(
            focusNode: pinFocusNode,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            length: 6,
            obscureText: _isObscure,
            obscuringCharacter: "*",
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              activeColor: Colors.blue,
              activeFillColor: Colors.blue,
              disabledColor: Colors.white,
              errorBorderColor: Colors.white,
              inactiveColor: Colors.white,
              inactiveFillColor: Colors.white,
              selectedColor: Colors.white,
              selectedFillColor: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            animationDuration: const Duration(milliseconds: 300),
            controller: textEditingController,
            onCompleted: (v) async {
              await _submitUserMpin();
            },
            onChanged: (value) {
              print(value);
            },
            beforeTextPaste: (text) {
              print("Allowing to paste $text");
              return true;
            },
            appContext: context,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  side: const BorderSide(
                    color: Colors.cyanAccent,
                  ),
                ),
                onPressed: () async {
                  final auth = LocalAuthentication();
                  final result = await auth.authenticate(
                    localizedReason: "localizedReason",
                    options: const AuthenticationOptions(
                      biometricOnly: true,
                    ),
                  );
                  if (result && mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BottomNavigationbar(
                          bottomNavigatonIndex: 0,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Use biometric",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) {
                      return const LoginPage(
                        forgotMpin: true,
                      );
                    },
                  ));
                },
                child: const Text("Forgot Mpin"),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  Widget mpinMediumScreen(double mediumScreenWidth) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: mediumScreenWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              width: 150,
              height: 150,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  "lib/global/assets/logos/dozendiamond_logo.jpeg",
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.amber,
                      alignment: Alignment.center,
                      child: const Text(
                        'Whoops!',
                        style: TextStyle(fontSize: 30),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Log in using 6-digit M-pin",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
              InkWell(
                child: Icon(
                  _isObscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white,
                ),
                onTap: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          PinCodeTextField(
            focusNode: pinFocusNode,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            length: 6,
            obscureText: _isObscure,
            obscuringCharacter: "*",
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              activeColor: Colors.blue,
              activeFillColor: Colors.blue,
              disabledColor: Colors.white,
              errorBorderColor: Colors.white,
              inactiveColor: Colors.white,
              inactiveFillColor: Colors.white,
              selectedColor: Colors.white,
              selectedFillColor: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            animationDuration: const Duration(milliseconds: 300),
            controller: textEditingController,
            onCompleted: (v) async {
              await _submitUserMpin();
            },
            onChanged: (value) {
              print(value);
            },
            beforeTextPaste: (text) {
              print("Allowing to paste $text");
              return true;
            },
            appContext: context,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  side: const BorderSide(
                    color: Color(0xFF0099CC),
                  ),
                ),
                onPressed: () async {
                  final auth = LocalAuthentication();
                  final result = await auth.authenticate(
                    localizedReason: "localizedReason",
                    options: const AuthenticationOptions(
                      biometricOnly: true,
                    ),
                  );
                  if (result && mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BottomNavigationbar(
                          bottomNavigatonIndex: 0,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Use biometric",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) {
                      return const LoginPage(
                        forgotMpin: true,
                      );
                    },
                  ));
                },
                child: const Text("Forgot Mpin"),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  Widget mpinLargeScreen(double largeScreenWidth) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: largeScreenWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              width: 150,
              height: 150,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  "lib/global/assets/logos/dozendiamond_logo.jpeg",
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.amber,
                      alignment: Alignment.center,
                      child: const Text(
                        'Whoops!',
                        style: TextStyle(fontSize: 30),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Log in using 6-digit M-pin",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
              InkWell(
                child: Icon(
                  _isObscure ? Icons.visibility : Icons.visibility_off,
                  color: Colors.white,
                ),
                onTap: () {
                  setState(() {
                    _isObscure = !_isObscure;
                  });
                },
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          PinCodeTextField(
            focusNode: pinFocusNode,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            length: 6,
            obscureText: _isObscure,
            obscuringCharacter: "*",
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              activeColor: Colors.blue,
              activeFillColor: Colors.blue,
              disabledColor: Colors.white,
              errorBorderColor: Colors.white,
              inactiveColor: Colors.white,
              inactiveFillColor: Colors.white,
              selectedColor: Colors.white,
              selectedFillColor: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            animationDuration: const Duration(milliseconds: 300),
            controller: textEditingController,
            onCompleted: (v) async {
              await _submitUserMpin();
            },
            onChanged: (value) {
              print(value);
            },
            beforeTextPaste: (text) {
              print("Allowing to paste $text");
              return true;
            },
            appContext: context,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  side: const BorderSide(
                    color: Colors.cyanAccent,
                  ),
                ),
                onPressed: () async {
                  final auth = LocalAuthentication();
                  final result = await auth.authenticate(
                    localizedReason: "localizedReason",
                    options: const AuthenticationOptions(
                      biometricOnly: true,
                    ),
                  );
                  if (result && mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BottomNavigationbar(
                          bottomNavigatonIndex: 0,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Use biometric",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) {
                      return const LoginPage(
                        forgotMpin: true,
                      );
                    },
                  ));
                },
                child: const Text("Forgot Mpin"),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    DeviceAspectRatio deviceAspectRatio = DeviceAspectRatio(context: context);
    return Stack(
      children: [
        const BackgroundImage(),
        Consumer<ThemeProvider>(builder: (context, value, child) {
          return Scaffold(
            // resizeToAvoidBottomInset: false,
            backgroundColor: Colors.transparent,
            body: Center(
              child: SingleChildScrollView(
                  child: ResponsiveWidget(
                largeScreen:
                    mpinLargeScreen(deviceAspectRatio.largeScreenWidth),
                mediumScreen:
                    mpinMediumScreen(deviceAspectRatio.mediumScreenWidth),
                smallScreen: mpinSmallScreen(),
              )),
            ),
          );
        }),
      ],
    );
  }
}
