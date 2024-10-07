import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../global/services/num_formatting.dart';
import '../stateManagement/custom_home_app_bar_provider.dart';

class CustomHomeAppBarWithProvider extends StatefulWidget {
  final Function? leadingAction;
  final bool backButton;
  final double widthOfWidget;
  final bool isForPop;
  final int backIndex;
  const CustomHomeAppBarWithProvider({
    super.key,
    this.leadingAction,
    this.backButton = true,
    this.backIndex = -1,
    this.widthOfWidget = 0,
    this.isForPop = false,
  });

  @override
  State<CustomHomeAppBarWithProvider> createState() =>
      _CustomHomeAppBarWithProviderState();
}

class _CustomHomeAppBarWithProviderState
    extends State<CustomHomeAppBarWithProvider> {
  late CustomHomeAppBarProvider customHomeAppBarProvider;
  late NavigationProvider navigationProvider;
  late CurrencyConstants currencyConstants;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      customHomeAppBarProvider =
          Provider.of<CustomHomeAppBarProvider>(context, listen: false);
      customHomeAppBarProvider.callInitialApi();
    });
    navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);
  }

  Widget _extraCashWidget(
      String title, double? extraCashGenerated, double? extraCashLeft) {
    String extraCash =
        "${amountToInrFormat(context, extraCashGenerated)}/\n${amountToInrFormat(context, extraCashLeft)}";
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
                  amountToInrFormat(context, (double.tryParse(value))) ?? "N/A",
                )
              : Text(
                  value,
                ),
        ],
      ),
    );
  }

  Widget _mainAppBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        widget.backButton
            ? IconButton(
                onPressed: widget.isForPop
                    ? () {
                        Navigator.pop(context);
                      }
                    : () {
                        widget.backIndex == -1
                            ? navigationProvider.selectedIndex--
                            : navigationProvider.selectedIndex =
                                widget.backIndex;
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
            customHomeAppBarProvider.onTapOfAppBar();
          },
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    // portfolioCashDetails.cashLeft != null &&
                    //         accountDetails!.data!.usrAccuntPositionValue != null
                    //     ? "NAV ${amountToInrFormat(context,(portfolioCashDetails.cashLeft! + double.parse(accountDetails!.data!.usrAccuntPositionValue!)))}"
                    // "NAV N/A",
                    "NAV ${amountToInrFormat(context, double.tryParse(customHomeAppBarProvider.getUserAccountDetails?.data?.accountCashDeposit ?? "") ?? 0.0) ?? 0}",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.normal),
                  ),
                  Text(
                    currencyConstants.currency == '₹'
                        ? "Primary (INR)"
                        : "Primary (USD)",
                  ),
                ],
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            customHomeAppBarProvider.onTapOfAppBar();
          },
          child: Row(
            children: [
              customHomeAppBarProvider.isExpanded!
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
                    "v${customHomeAppBarProvider.frontendVersion}.${customHomeAppBarProvider.backendVersion}.${customHomeAppBarProvider.databaseVersion}",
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
    currencyConstants = Provider.of<CurrencyConstants>(context, listen: true);
    customHomeAppBarProvider =
        Provider.of<CustomHomeAppBarProvider>(context, listen: true);
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: screenWidth,
        child: AnimatedContainer(
          height: customHomeAppBarProvider.isExpanded!
              ? customHomeAppBarProvider.accountInfoBarHeight
              : AppBar().preferredSize.height * 1.1,
          decoration: BoxDecoration(
            color: customHomeAppBarProvider.isExpanded!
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
                child: _mainAppBarContent(),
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
                  customHomeAppBarProvider
                          .getUserAccountDetails?.data?.accountRealizedProfit ??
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
                  // "(a)Unallocated cash left for trading",
                  "(a)Unallocated cash",
                  customHomeAppBarProvider.getUserAccountDetails?.data
                          ?.accountUnallocatedCash ??
                      "N/A",
                  true,
                ),
              // if (Provider.of<CustomHomeAppBarProvider>(context)
              //     .accountInfoBarFieldVisibility
              //     .showCashLeftInActiveLadders)
              //   _rowElement(
              //       "(b)Cash left in active ladders",
              //       customHomeAppBarProvider.getUserAccountDetails?.data
              //               ?.accountCashLeftInActiveLadders ??
              //           "N/A",
              //       true),
              if (Provider.of<CustomHomeAppBarProvider>(context)
                  .accountInfoBarFieldVisibility
                  .showCashNeededForActiveLadders)
                _rowElement(
                    "(b)Cash needed for active ladders",
                    customHomeAppBarProvider.getUserAccountDetails?.data
                            ?.accountCashNeededForActiveLadders ??
                        "N/A",
                    true),
              if (Provider.of<CustomHomeAppBarProvider>(context)
                  .accountInfoBarFieldVisibility
                  .showExtraCash)
                _extraCashWidget(
                    "Extra cash (c)left/(d)generated",
                    double.tryParse(customHomeAppBarProvider
                                .getUserAccountDetails
                                ?.data
                                ?.accountExtraCashLeft ??
                            "0.0") ??
                        0.0,
                    double.tryParse(customHomeAppBarProvider
                                .getUserAccountDetails
                                ?.data
                                ?.accountExtraCashGenerated ??
                            "0.0") ??
                        0.0),
              if (Provider.of<CustomHomeAppBarProvider>(context)
                  .accountInfoBarFieldVisibility
                  .showCashForNewLadders)
                _rowElement(
                    "Cash for new ladders(a+c)",
                    customHomeAppBarProvider.getUserAccountDetails?.data
                            ?.accountCashForNewLadders ??
                        "N/A",
                    true),
              // if (Provider.of<CustomHomeAppBarProvider>(context)
              //     .accountInfoBarFieldVisibility
              //     .showCashLeft)
              //   _rowElement(
              //       "Cash left(a+b)",
              //       customHomeAppBarProvider
              //               .getUserAccountDetails?.data?.accountCashLeft ??
              //           "N/A",
              //       true),
              if (Provider.of<CustomHomeAppBarProvider>(context)
                  .accountInfoBarFieldVisibility
                  .showFundsInPlay)
                _rowElement(
                    "Funds in play",
                    customHomeAppBarProvider
                            .getUserAccountDetails?.data?.accountFundsInPlay ??
                        "N/A",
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
  }
}
