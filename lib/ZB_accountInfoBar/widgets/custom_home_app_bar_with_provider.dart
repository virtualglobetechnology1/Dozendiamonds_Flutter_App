import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/responsive_widget.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../../global/services/num_formatting.dart';
import '../../global/widgets/error_dialog.dart';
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

  ApiStateProvider? _apiStateProvider;
  @override
  void initState() {
    super.initState();
    _stateProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    _fundsProvider = Provider.of(context, listen: false);

    callInitialApi();
  }

  Future<void> callInitialApi() async {
    try {
      await _stateProvider!.fetchUserAccountDetails();
      await _stateProvider!.getAppPackageInfo();
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    }
  }

  Widget _extraCashWidget(
      String title, double extraCashGenerated, double extraCashLeft) {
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
                  amountToInrFormat((double.tryParse(value) ?? 0.0)),
                )
              : Text(
                  value,
                ),
        ],
      ),
    );
  }

  Widget _mainAppBarContent(GetUserAccountDetailsResponse? accountDetails,
      Function onTapOfAppBar, PackageInfo packageInfo) {
    FundsProvider fundsProvider = Provider.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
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
        SizedBox(
          width: widget.widthOfWidget == 0
              ? MediaQuery.of(context).size.width * 0.15
              : MediaQuery.of(context).size.width * 0.055,
        ),
        InkWell(
          onTap: () {
            onTapOfAppBar();
          },
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "NAV ${amountToInrFormat((fundsProvider.portfolioCasDetails.cashLeft + double.parse(accountDetails?.data?.usrAccuntPositionValue ?? "0.0")))}",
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
    return Consumer<CustomHomeAppBarProvider>(
      builder: (context, value, child) {
        GetUserAccountDetailsResponse? getUserAccountDetails =
            value.getUserAccountDetails;
        PortfolioCasDetails portfolioCasDetails = _fundsProvider!
            .calculatePortfolioCashDetails(
                Provider.of<LadderProvider>(context), value);

        return Consumer<ThemeProvider>(builder: (context, themeValue, child) {
          return AnimatedContainer(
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
                  child: _mainAppBarContent(getUserAccountDetails,
                      value.onTapOfAppBar, value.packageInfo),
                ),
                const SizedBox(
                  height: 10,
                ),
                _rowElement(
                    "Position Value",
                    getUserAccountDetails?.data?.usrAccuntPositionValue ??
                        "0.0",
                    true),
                _rowElement(
                    "Unsold stocks cost",
                    getUserAccountDetails?.data?.userAccntOpenTradeGain ??
                        "0.0",
                    true),
                _rowElement(
                    "Unrealized Profit",
                    getUserAccountDetails?.data?.usrAccuntUnrealizedPOrL ?? "",
                    true),
                _rowElement(
                    "Realized Profit",
                    getUserAccountDetails?.data?.usrAccuntRealizedPOrL ?? "0.0",
                    true),
                _rowElement(
                    "NAV",
                    (portfolioCasDetails.cashLeft +
                            double.parse(getUserAccountDetails
                                    ?.data?.usrAccuntPositionValue ??
                                "0.0"))
                        .toStringAsFixed(2),
                    true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showUnallocatedCashLeftForTrading)
                  _rowElement(
                      "Unallocated cash left for trading",
                      portfolioCasDetails.unallocatedCashLeftForTrading
                          .toStringAsFixed(2),
                      true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showCashLeftInActiveLadders)
                  _rowElement(
                      "Cash left in active ladders",
                      portfolioCasDetails.cashLeftInActiveLadders
                          .toStringAsFixed(2),
                      true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showCashNeededForActiveLadders)
                  _rowElement(
                      "(c)Cash needed for active ladders",
                      portfolioCasDetails.cashNeededForActiveLadders
                          .toStringAsFixed(2),
                      true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showExtraCash)
                  _extraCashWidget(
                      "Extra cash (d)left(b-c)/\n(e)generated",
                      portfolioCasDetails.extraCashLeft,
                      portfolioCasDetails.extraCashLeft),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showCashForNewLadders)
                  _rowElement(
                      "Cash for new ladders(a+d)",
                      portfolioCasDetails.cashForNewLadders.toStringAsFixed(2),
                      true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showCashLeft)
                  _rowElement("Cash left(a+b)",
                      portfolioCasDetails.cashLeft.toStringAsFixed(2), true),
                if (Provider.of<CustomHomeAppBarProvider>(context)
                    .accountInfoBarFieldVisibility
                    .showFundsInPlay)
                  _rowElement("Funds in play",
                      portfolioCasDetails.fundsInplay.toStringAsFixed(2), true),
                Divider(
                  color: Colors.white,
                  thickness: 2,
                  height: 13,
                  endIndent: 5,
                  indent: 5,
                ),
                _rowElement(
                    "Number of tickers",
                    getUserAccountDetails?.data?.userAccntNumOfTickers
                            .toString() ??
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
                    getUserAccountDetails?.data?.usrAccuntTrade.toString() ??
                        "0",
                    false),
                _rowElement(
                    "Orders",
                    getUserAccountDetails?.data?.usrAccuntOrders.toString() ??
                        "0",
                    false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomHomeAppBarProvider>(
      builder: (context, value, child) {
        double unallocatedCash = double.tryParse(
                value.getUserAccountDetails!.data!.userAccntDeposite ??
                    "0.0") ??
            0.0;
        double extraCash = 0;
        double totalCashNeededByActiveLadders = 0.0;
        for (int i = 0; i < _ladderProvider!.ladders.length; i++) {
          for (int j = 0; j < _ladderProvider!.ladders[i].ladders.length; j++) {
            if (_ladderProvider!.ladders[i].ladders[j].status ==
                FilterOption.active) {
              double tempStepSize =
                  (_ladderProvider!.ladders[i].ladders[j].targetPrice -
                          _ladderProvider!
                              .ladders[i].ladders[j].initialPurchasePrice) /
                      _ladderProvider!.ladders[i].ladders[j]
                          .numberOfStepAboveInitialPurchase;
              double lastTradePrice = 0.0;
              lastTradePrice = _ladderProvider!
                          .ladders[i].ladders[j].ladLastStepPrice !=
                      null
                  ? _ladderProvider!.ladders[i].ladders[j].ladLastStepPrice!
                  : _ladderProvider!.ladders[i].ladders[j].initialPurchasePrice;

              double cashNeeded = 0.0;
              double averagePurchasePrice = lastTradePrice / 2;
              double numberOfStepsTillMinimumPriceFromCurrentPrice =
                  (lastTradePrice / tempStepSize);
              cashNeeded = numberOfStepsTillMinimumPriceFromCurrentPrice *
                  _ladderProvider!.ladders[i].ladders[j].defaultBuySellQty *
                  averagePurchasePrice;
              if (_ladderProvider!.ladders[i].ladders[j].ladCurrentQuantiy ==
                  0) {
                cashNeeded += _ladderProvider!.ladders[i].ladders[j].iBq *
                    _ladderProvider!.ladders[i].ladders[j].initialPurchasePrice;
              }
              totalCashNeededByActiveLadders += cashNeeded;
              double cashLeft = _ladderProvider!
                      .ladders[i].ladders[j].ladMaxPurchaseCashGain +
                  (double.tryParse(
                          _ladderProvider!.ladders[i].ladders[j].ladCashGain ??
                              "0.0") ??
                      0.0);
              extraCash += _ladderProvider!
                      .ladders[i].ladders[j].ladMaxPurchaseCashGain +
                  (double.tryParse(
                          _ladderProvider!.ladders[i].ladders[j].ladCashGain ??
                              "0.0") ??
                      0.0) -
                  floorToSpecifiedPrecision(value: cashNeeded);
              print(
                  "paneer ${_ladderProvider!.ladders[i].ladders[j].ladMaxPurchaseCashGain} ${(double.tryParse(_ladderProvider!.ladders[i].ladders[j].ladCashGain ?? "0.0") ?? 0.0)} ${floorToSpecifiedPrecision(value: cashNeeded)},,,,${extraCash}");
              unallocatedCash -=
                  _ladderProvider!.ladders[i].ladders[j].ladMaxPurchaseCashGain;
            }
          }
        }
        GetUserAccountDetailsResponse? getUserAccountDetails =
            value.getUserAccountDetails;

        return Consumer<ThemeProvider>(
          builder: (context, themeValue, child) {
            return ResponsiveWidget(
              largeScreen: mainLargeContent(
                  themeValue, value, getUserAccountDetails, unallocatedCash),
              smallScreen:
                  mainContent(themeValue, value, getUserAccountDetails),
            );
          },
        );
      },
    );
  }
}
