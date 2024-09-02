import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../global/services/num_formatting.dart';
import '../models/get_account_details_response.dart';
import '../stateManagement/custom_home_app_bar_provider.dart';

class CustomHomeAppBarWithProvider extends StatefulWidget {
  final Function? leadingAction;
  final bool backButton;
  final double widthOfWidget;
  const CustomHomeAppBarWithProvider({
    super.key,
    this.leadingAction,
    this.backButton = true,
    this.widthOfWidget = 0,
  });

  @override
  State<CustomHomeAppBarWithProvider> createState() =>
      _CustomHomeAppBarWithProviderState();
}

class _CustomHomeAppBarWithProviderState
    extends State<CustomHomeAppBarWithProvider> {
  CustomHomeAppBarProvider? _stateProvider;
  FundsProvider? _fundsProvider;

  @override
  void initState() {
    super.initState();
    _stateProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);

    callInitialApi();
  }

  Future<void> callInitialApi() async {
    try {
      await _stateProvider!.fetchUserAccountDetails();
      await _stateProvider!.getAppPackageInfo();
    } on HttpApiException catch (err) {
      print(err.errorTitle);
    }
  }

  Widget _extraCashWidget(
      String title, double? extraCashGenerated, double? extraCashLeft) {
    String extraCash =
        "${amountToInrFormat(extraCashGenerated)}/\n${amountToInrFormat(extraCashLeft)}";
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
          ),
          Text(
            extraCash,
          )
        ],
      ),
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
                  amountToInrFormat((double.tryParse(value))) ?? "N/A",
                )
              : Text(
                  value,
                ),
        ],
      ),
    );
  }

  Widget _mainAppBarContent(
      GetUserAccountDetailsResponse? accountDetails,
      Function onTapOfAppBar,
      PackageInfo packageInfo,
      PortfolioCashDetails portfolioCashDetails) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        widget.backButton
            ? IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                ),
              )
            : IconButton(
                onPressed: () {
                  widget.leadingAction!();
                },
                icon: const Icon(
                  Icons.menu,
                ),
              ),
        GestureDetector(
          onTap: () {
            onTapOfAppBar();
          },
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    // portfolioCashDetails.cashLeft != null &&
                    //         accountDetails!.data!.usrAccuntPositionValue != null
                    //     ? "NAV ${amountToInrFormat((portfolioCashDetails.cashLeft! + double.parse(accountDetails!.data!.usrAccuntPositionValue!)))}"
                    "NAV N/A",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
                  ),
                  Text(
                    "Primary (INR)",
                  ),
                ],
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            onTapOfAppBar();
          },
          child: Row(
            children: [
              _stateProvider!.isExpanded!
                  ? Icon(Icons.keyboard_double_arrow_up)
                  : Icon(Icons.keyboard_double_arrow_down_outlined),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 5,
                  ),
                  Expanded(
                    child: Image.asset(
                      "lib/global/assets/logos/dozendiamond_logo.jpeg",
                      fit: BoxFit.contain,
                      height: MediaQuery.of(context).size.height * 0.04,
                      width: MediaQuery.of(context).size.width * 0.125,
                    ),
                  ),
                  SizedBox(
                    height: 2,
                  ),
                  Text(
                    "v${packageInfo.version}",
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Consumer<CustomHomeAppBarProvider>(
      builder: (context, value, child) {
        GetUserAccountDetailsResponse? getUserAccountDetails =
            value.getUserAccountDetails;

        return Consumer<ThemeProvider>(builder: (context, themeValue, child) {
          return Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: screenWidth,
              child: AnimatedContainer(
                height: value.isExpanded!
                    ? value.accountInfoBarHeight
                    : AppBar().preferredSize.height * 1.1,
                decoration: BoxDecoration(
                  color: themeValue.defaultTheme
                      ? value.isExpanded!
                          ? const Color(0xFFB8D8D8)
                          : const Color(0xFFE5E1DA)
                      : value.isExpanded!
                          ? const Color(0xFF0066C0)
                          : const Color(0xFF0066C0),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                duration: const Duration(milliseconds: 200),
                child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: AppBar().preferredSize.height,
                      child: _mainAppBarContent(
                          getUserAccountDetails,
                          value.onTapOfAppBar,
                          value.packageInfo,
                          _fundsProvider!.portfolioCashDetails),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    _rowElement(
                        "Position Value",
                        // getUserAccountDetails?.data?.usrAccuntPositionValue ??
                        "N/A",
                        true),
                    _rowElement(
                        "Unsold stocks cost",
                        // getUserAccountDetails?.data?.userAccntOpenTradeGain ??
                        "N/A",
                        true),
                    _rowElement(
                        "Unrealized Profit",
                        // getUserAccountDetails?.data?.usrAccuntUnrealizedPOrL ??
                        "N/A",
                        true),
                    _rowElement(
                        "Realized Profit",
                        // getUserAccountDetails?.data?.usrAccuntRealizedPOrL ?? "N/A",
                        "N/A",
                        true),
                    _rowElement(
                        "NAV",
                        // _fundsProvider!.portfolioCashDetails.cashLeft != null
                        //     ? (_fundsProvider!.portfolioCashDetails.cashLeft! +
                        //             double.parse(getUserAccountDetails
                        //                     ?.data?.usrAccuntPositionValue ??
                        //                 "N?A"))
                        //         .toStringAsFixed(2)
                        "N/A  ",
                        true),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showUnallocatedCashLeftForTrading)
                      _rowElement(
                        "(a)Unallocated cash left for trading",
                        _fundsProvider!.portfolioCashDetails
                                    .unallocatedCashLeftForTrading !=
                                null
                            ? _fundsProvider!.portfolioCashDetails
                                .unallocatedCashLeftForTrading!
                                .toStringAsFixed(2)
                            : "N/A",
                        true,
                      ),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showCashLeftInActiveLadders)
                      _rowElement(
                          "(b)Cash left in active ladders",
                          _fundsProvider!.portfolioCashDetails
                                      .cashLeftInActiveLadders !=
                                  null
                              ? _fundsProvider!
                                  .portfolioCashDetails.cashLeftInActiveLadders!
                                  .toStringAsFixed(2)
                              : "N/A",
                          true),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showCashNeededForActiveLadders)
                      _rowElement(
                          "(c)Cash needed for active ladders",
                          _fundsProvider!.portfolioCashDetails
                                      .cashNeededForActiveLadders !=
                                  null
                              ? _fundsProvider!.portfolioCashDetails
                                  .cashNeededForActiveLadders!
                                  .toStringAsFixed(2)
                              : "N/A",
                          true),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showExtraCash)
                      _extraCashWidget(
                          "Extra cash (d)left(b-c)/\n(e)generated",
                          _fundsProvider!.portfolioCashDetails.extraCashLeft,
                          _fundsProvider!.portfolioCashDetails.extraCashLeft),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showCashForNewLadders)
                      _rowElement(
                          "Cash for new ladders(a+d)",
                          _fundsProvider!
                                      .portfolioCashDetails.cashForNewLadders !=
                                  null
                              ? _fundsProvider!
                                  .portfolioCashDetails.cashForNewLadders!
                                  .toStringAsFixed(2)
                              : "N/A",
                          true),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showCashLeft)
                      _rowElement(
                          "Cash left(a+b)",
                          _fundsProvider!.portfolioCashDetails.cashLeft != null
                              ? _fundsProvider!.portfolioCashDetails.cashLeft!
                                  .toStringAsFixed(2)
                              : "N/A",
                          true),
                    if (Provider.of<CustomHomeAppBarProvider>(context)
                        .accountInfoBarFieldVisibility
                        .showFundsInPlay)
                      _rowElement(
                          "Funds in play",
                          _fundsProvider!.portfolioCashDetails.fundsInplay !=
                                  null
                              ? _fundsProvider!
                                  .portfolioCashDetails.fundsInplay!
                                  .toStringAsFixed(2)
                              : "N/A",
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
                        // getUserAccountDetails?.data?.userAccntNumOfTickers
                        //         .toString() ??
                        "0",
                        false),
                    _rowElement(
                        "Active ladders",
                        // getUserAccountDetails?.data?.userAccntActiveLadders
                        // .toString() ??
                        "0",
                        false),
                    _rowElement(
                        "Inactive ladders",
                        // getUserAccountDetails?.data?.userAccntInactiveLadders
                        //         .toString() ??
                        "0",
                        false),
                    _rowElement(
                        "Trades",
                        // getUserAccountDetails?.data?.usrAccuntTrade.toString() ??
                        "0",
                        false),
                    _rowElement(
                        "Orders",
                        // getUserAccountDetails?.data?.usrAccuntOrders.toString() ??
                        "0",
                        false),
                  ],
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
