import 'package:dozen_diamond/DD_Navigation/widgets/bottom_nav_bar.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/models/get_account_details_response.dart';
import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class CustomHomePageAppBar extends StatefulWidget {
  final Function leadingAction;
  final bool backButton;
  final bool inSearchScreen;
  final bool backWarning;

  CustomHomePageAppBar(
      {super.key,
      required this.leadingAction,
      this.backButton = false,
      this.backWarning = false,
      this.inSearchScreen = false});

  @override
  State<CustomHomePageAppBar> createState() => _CustomHomePageAppBarState();
}

class _CustomHomePageAppBarState extends State<CustomHomePageAppBar> {
  var _isExpanded = false;
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Dozen Diamonds',
    packageName: 'Unknown',
    version: '',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );
  GetUserAccountDetailsResponse? getUserAccountDetails;

  @override
  void initState() {
    super.initState();

    _initPackageInfo();
    RestApiService().getUserAccountDetails().then((res) {
      setState(() {
        getUserAccountDetails = res;
      });
    });
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  _ontap() {
    if (mounted) {
      setState(() {
        _isExpanded = !_isExpanded;
      });
    }
  }

  Future<void> lossingProgressDialogBox(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Warning", style: TextStyle(color: Colors.red)),
          content: Text(
            "All your progress will be lost. Are you sure?",
          ),
          actions: [
            // Cancel Button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("Cancel"),
            ),
            // OK Button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
                // Navigator.of(context).pushReplacement(
                //   MaterialPageRoute(
                //     builder: (context) => SearchPage(
                //         updateIndex: () {}, refreshProviderState: true),
                //   ),
                // ); // Close the dialog
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  Widget _mainAppBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        widget.backButton
            ? IconButton(
                onPressed: () {
                  if (widget.inSearchScreen) {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) => BottomNavigationbar(
                        enableBackButton: false,
                        enableMenuButton: true,
                        switchIndex: 1,
                      ),
                    ));
                  } else {
                    if (widget.backWarning) {
                      Future.delayed(Duration.zero, () {
                        lossingProgressDialogBox(context);
                      });
                    } else {
                      Navigator.pop(context);
                    }
                  }
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                ),
              )
            : IconButton(
                onPressed: () {
                  widget.leadingAction();
                },
                icon: const Icon(
                  Icons.menu,
                ),
              ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.15,
        ),
        InkWell(
          onTap: () {
            _ontap();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "NAV ${amountToInrFormat(double.tryParse(getUserAccountDetails?.data?.usrAccuntNva ?? "0.0") ?? 0.0)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
              ),
              Text(
                "Primary (INR)",
              ),
            ],
          ),
        ),
        const SizedBox(),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "lib/global/assets/logos/dozendiamond_logo.jpeg",
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height * 0.04,
              width: MediaQuery.of(context).size.width * 0.3,
            ),
            SizedBox(
              height: 2,
            ),
            Text(
              "v${_packageInfo.version}",
            )
          ],
        ),
      ],
    );
  }

  Widget _rowElement(String title, String value, bool formatToCurrency) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
          ),
          formatToCurrency
              ? Text(
                  amountToInrFormat(double.tryParse(value) ?? 0.0),
                )
              : Text(
                  value,
                ),
        ],
      ),
    );
  }

  String amountToInrFormat(double amount) {
    return NumberFormat.currency(locale: 'en_IN', symbol: "₹ ").format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return AnimatedContainer(
        height: _isExpanded ? 400 : AppBar().preferredSize.height,
        decoration: BoxDecoration(
          color: value.defaultTheme
              ? _isExpanded
                  ? const Color(0xFF50C4ED)
                  : const Color(0xFFE5E1DA)
              : _isExpanded
                  ? const Color(0xFF0066C0)
                  : const Color(0xFF15181F),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        duration: const Duration(milliseconds: 200),
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: AppBar().preferredSize.height,
              child: _mainAppBarContent(),
            ),
            const SizedBox(
              height: 10,
            ),
            _rowElement("NAV",
                getUserAccountDetails?.data?.usrAccuntNva ?? "0.0", true),
            _rowElement(
                "Unrealized P/L",
                getUserAccountDetails?.data?.usrAccuntUnrealizedPOrL ?? "",
                true),
            _rowElement("Balance",
                getUserAccountDetails?.data?.usrAccuntBalance ?? "0.0", true
                // "${double.parse("50249.00") - double.parse("-1282.50")}"
                ),
            _rowElement(
                "Cash Available",
                getUserAccountDetails?.data?.usrAccuntCashAvailable ?? "0.0",
                true),
            _rowElement(
                "Realized P/L",
                getUserAccountDetails?.data?.usrAccuntRealizedPOrL ?? "0.0",
                true),
            _rowElement(
                "Position Value",
                getUserAccountDetails?.data?.usrAccuntPositionValue ?? "0.0",
                true),
            _rowElement(
                "Open trades cost",
                getUserAccountDetails?.data?.userAccntOpenTradeGain ?? "0.0",
                true),
            Divider(
              color: Colors.white,
              thickness: 2,
              height: 13,
              endIndent: 5,
              indent: 5,
            ),
            _rowElement(
                "Number of tickers",
                getUserAccountDetails?.data?.userAccntNumOfTickers.toString() ??
                    "0",
                false),
            _rowElement(
                "Active ladders",
                getUserAccountDetails?.data?.userAccntActiveLadders
                        .toString() ??
                    "0",
                false),
            _rowElement(
                "Inactive ladders",
                getUserAccountDetails?.data?.userAccntInactiveLadders
                        .toString() ??
                    "0",
                false),
            _rowElement(
                "Trades",
                getUserAccountDetails?.data?.usrAccuntTrade.toString() ?? "0",
                false),
            _rowElement(
                "Orders",
                getUserAccountDetails?.data?.usrAccuntOrders.toString() ?? "0",
                false),
          ],
        ),
      );
    });
  }
}
