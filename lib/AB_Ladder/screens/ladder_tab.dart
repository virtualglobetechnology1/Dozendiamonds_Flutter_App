import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../DD_Navigation/stateManagement/navigation_provider.dart';
import '../../Settings/stateManagement/theme_provider.dart';
import '../../ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import '../../global/models/http_api_exception.dart';
import 'package:provider/provider.dart';
import '../../ZZZZY_tradingMainPage/services/trade_main_rest_api_service.dart';
import '../../global/functions/helper.dart';
import '../../ladder_add_or_withdraw_cash/stateManagement/ladder_add_or_withdraw_cash_provider.dart';
import '../models/toggle_laddder_activation_status_request.dart';
import 'package:flutter/material.dart';

import '../../global/services/num_formatting.dart';
import '../services/ladder_rest_api_service.dart';

class LadderTab extends StatefulWidget {
  LadderTab(
      {super.key,
      required this.initiallyExpanded,
      required this.ladderlist,
      required this.ladderDataRequest,
      this.selectedTicker});

  final bool initiallyExpanded;
  final List ladderlist;
  final Function ladderDataRequest;
  final String? selectedTicker;

  @override
  State<LadderTab> createState() => _LadderTabState();
}

class _LadderTabState extends State<LadderTab> {
  late bool value1 = true;
  bool? tradingStatus;
  bool isError = false;
  LadderProvider? _ladderProvider;
  TradeMainProvider? _tradeMainProvider;
  CurrencyConstants? _currencyConstantsProvider;
  bool modifyBtnClick = false;
  bool reinvestExtraCash = false;

  late LadderAddOrWithdrawCashProvider ladderAddOrWithdrawCashProvider;
  late NavigationProvider navigationProvider;

  @override
  void initState() {
    super.initState();
    _ladderProvider = Provider.of<LadderProvider>(context, listen: false);
    _tradeMainProvider = Provider.of<TradeMainProvider>(context, listen: false);
    _currencyConstantsProvider =
        Provider.of<CurrencyConstants>(context, listen: false);
    callInitialApi();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  void callInitialApi() {
    _ladderProvider!
        .fetchAllLadder(_currencyConstantsProvider!)
        .then((value) {})
        .catchError((err) {
      print(err);
    });
  }

  void toggleLadderActivation(Ladder ladderInfo, bool isInActive) async {
    try {
      await LadderRestApiService()
          .toggleLadderActivationStatus(ToggleLadderActivationStatusRequest(
        ladId: ladderInfo.ladId,
        ladStatus: isInActive ? "ACTIVE" : "INACTIVE",
        ladReinvestExtraCash: false,
      ));
      // While Deactivating a single ladder due to pop black screen was appearing
      if (isInActive) Navigator.pop(context);

      await _ladderProvider!.fetchAllLadder(_currencyConstantsProvider!);
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      Navigator.pop(context);
      print(err);
    }
  }

  void toggleLadderStatus(
      Ladder ladderInfo, FilterOption laddderStatus, bool isInActive) async {
    if (laddderStatus == FilterOption.inactive) {
      modifyBtnClick = false;
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.transparent,
            content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.only(
                    top: 20,
                    bottom: 10,
                    left: 20,
                    right: 20,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(
                      20,
                    ),
                    border: Border.all(
                      color: Colors.white,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Reinvest extra cash?",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          Theme(
                            data:
                                ThemeData(unselectedWidgetColor: Colors.white),
                            child: StatefulBuilder(
                              builder: (context, localSetState) => Checkbox(
                                activeColor: Colors.blue,
                                value: reinvestExtraCash,
                                onChanged: (value) {
                                  localSetState(() {
                                    reinvestExtraCash = value ?? false;
                                  });
                                },
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text(
                              "Cancel",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              toggleLadderActivation(ladderInfo, isInActive);
                            },
                            child: const Text(
                              "Ok",
                              style: TextStyle(color: Color(0xFF0099CC)),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    } else {
      modifyBtnClick = false;
      String dialogMessage = "Are you sure you want to deactivate the ladder ?";
      showCustomAlertDialogFromHelper(context, dialogMessage, () async {
        toggleLadderActivation(ladderInfo, false);
      });
    }
  }

  void refreshAfterDeleteLddr() {
    if (mounted) {
      callInitialApi();
    }
  }

  void modifyLadder(Ladder modifyLadderInfo) async {
    TradeMainRestApiService().getTradingStatus().then((res) {
      modifyBtnClick = false;
      if (res?.status == true) {
        if (res?.data?.regTradingStatus == true) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: Colors.transparent,
              content: Container(
                padding: const EdgeInsets.only(
                  top: 20,
                  bottom: 10,
                  left: 20,
                  right: 20,
                ),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(
                    20,
                  ),
                  border: Border.all(
                    color: Colors.white,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Trading Status is currently active. To Modify the Ladder please stop trading first.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        "OK",
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        } else {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => modifyLadderDialog(modifyLadderInfo),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Something went wrong!",
            ),
          ),
        );
      }
    });
  }

  Widget modifyLadderDialog(Ladder modifyLadderInfo) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back),
                      color: Colors.white,
                    ),
                    const Text(
                      "Modify ladder",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                ListTile(
                  onTap: () {
                    Fluttertoast.showToast(msg: "feature locked");
                    //   Navigator.pop(context);
                    //   showDialog(
                    //     context: context,
                    //     builder: (context) {
                    //       return ReviewLadderDialog(
                    //           symSecurityId: modifyLadderInfo.ladStockName,
                    //           initialyProvidedTargetPrice: modifyLadderInfo.targetPrice,
                    //           currentStockPrice:
                    //               modifyLadderInfo.currentPrice.toString(),
                    //           setDefaultBuySellQty:
                    //               modifyLadderInfo.defaultBuySellQty,
                    //           allocatedCash:
                    //               modifyLadderInfo.ladCashInitialAllocated,
                    //           stockName: modifyLadderInfo.ladStockName,
                    //           initialPurchasePrice: modifyLadderInfo
                    //               .initialPurchasePrice
                    //               .toString(),
                    //           minimumPriceForUpdateLadder:
                    //               modifyLadderInfo.minimumPrice,
                    //           newLadder: false,
                    //           updateLadderList: refreshAfterDeleteLddr,
                    //           ladStatus:
                    //               modifyLadderInfo.status == FilterOption.active
                    //                   ? "ACTIVE"
                    //                   : "INACTIVE",
                    //           ladderId: modifyLadderInfo.ladderId,
                    //           ladderName: modifyLadderInfo.ladName);
                    //     },
                    //   );
                    //
                  },
                  leading: const Icon(
                    Icons.edit,
                    color: Colors.blue,
                  ),
                  title: const Text(
                    "Edit ladder",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildModifyOptions(BuildContext context, Ladder ladderData) {
    modifyBtnClick = false;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(
              0xFF15181F), //value.defaultTheme ? Colors.white : Color(0xFF15181F),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white54,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 10,
                  ),
                  child: const Text(
                    "Modity Options",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Add Cash to ladder",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {
                    print("availableCashInAccount= need to send in api");
                    print("target= ${ladderData.ladTargetPrice}");
                    print(
                        "cashAlreadyAllocated= ${ladderData.ladCashAllocated}");
                    print(
                        "stepSize= ${(double.parse(ladderData.ladTargetPrice.toString()) - double.parse(ladderData.ladInitialBuyPrice.toString())) / ladderData.ladNumOfStepsAbove}");
                    print("orderSize= ${ladderData.ladDefaultBuySellQuantity}");
                    print("currentPrice= need to send in api");
                    print("currentStockOwn= ${ladderData.ladCurrentQuantity}");
                    print("cashNeeded= ${ladderData.ladCashNeeded}");

                    Navigator.pop(context);

                    ladderAddOrWithdrawCashProvider.availableCashInAccount =
                        1000000; // add this value from api later
                    ladderAddOrWithdrawCashProvider.target =
                        double.parse(ladderData.ladTargetPrice.toString());
                    ladderAddOrWithdrawCashProvider.cashAlreadyAllocated =
                        double.parse(ladderData.ladCashAllocated.toString());
                    ladderAddOrWithdrawCashProvider.stepSize =
                        (double.parse(ladderData.ladTargetPrice.toString()) -
                                double.parse(
                                    ladderData.ladInitialBuyPrice.toString())) /
                            ladderData.ladNumOfStepsAbove;
                    ladderAddOrWithdrawCashProvider.orderSize =
                        ladderData.ladDefaultBuySellQuantity;
                    ladderAddOrWithdrawCashProvider.currentPrice =
                        4437; // add this value from api later
                    ladderAddOrWithdrawCashProvider.currentStockOwn =
                        ladderData.ladCurrentQuantity;
                    ladderAddOrWithdrawCashProvider.cashNeeded =
                        double.parse(ladderData.ladCashNeeded.toString());

                    navigationProvider.previousSelectedIndex =
                        navigationProvider.selectedIndex;
                    navigationProvider.selectedIndex = 9;
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Withdraw Cash from ladder",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {},
                ),
              ),
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Merge two ladders",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {},
                ),
              ),
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Adjust Target",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {},
                ),
              ),
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Adjust step size",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {},
                ),
              ),
              Container(
                margin: EdgeInsets.zero,
                color: Colors.transparent,
                child: ListTile(
                  dense: true,
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: false // value.defaultTheme
                        ? Colors.black
                        : Colors.white,
                  ),
                  title: Text(
                    "Adjust order size",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  onTap: () async {},
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget ladderUi(
      {required Ladder ladderData,
      required ThemeProvider value,
      required LadderProvider ladderState,
      required int stockIndex,
      required int ladderIndex,
      required LadderListModel stockData}) {
// double tempStepSize =
//     ((double.tryParse(ladderData.ladTargetPrice) ?? 0.0) - (double.tryParse(ladderData.ladInitialBuyPrice) ?? 0.0)) /
//     (ladderData.ladNumOfStepsAbove != 0 ? ladderData.ladNumOfStepsAbove : 1);

    // double lastTradePrice = 0.0;
    // lastTradePrice = ladderData.ladLastStepPrice != null
    //     ? ladderData.ladLastStepPrice!
    //     : ladderData.initialPurchasePrice;

    return Column(
      children: [
        InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (mounted) {
              ladderState.toggleVisibilityOfLadderBtns(stockIndex, ladderIndex);
            }
          },
          child: Container(
            margin: const EdgeInsets.only(left: 7, right: 7),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      child: Row(
                        children: [
                          Text(
                            "${stockData.stockName}  ${ladderData.ladName}",
                            style: TextStyle(
                              fontSize: 16,
                              color: !value.defaultTheme
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            ladderData.ladStatus == FilterOption.active
                                ? "(Active)"
                                : "(Inactive)",
                            style: TextStyle(
                              color: stockData.selectedFilter ==
                                      FilterOption.active
                                  ? Colors.orange
                                  : stockData.selectedFilter ==
                                          FilterOption.inactive
                                      ? Colors.blue
                                      : Colors.green,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Min./Initial/Target price: ",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.yellow[200]
                              : Colors.purple[400],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${amountToInrFormat(context, ladderData.ladMinimumPrice)}/${amountToInrFormat(context, ladderData.ladInitialBuyPrice)}/${amountToInrFormat(context, ladderData.ladTargetPrice)}",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.yellow[200]
                              : Colors.purple[400],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Cash gain/Needed: ",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${amountToInrFormat(context, ladderData.ladCashGain)}/${amountToInrFormat(context, ladderData.ladCashNeeded)}",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Alloc. Cash/Extra:",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        // "${amountToInrFormat(context,ladderData.ladCashAllocated)}/${amountToInrFormat(context,ladderData.ladMaxPurchaseCashGain + double.parse(ladderData.ladCashGain ?? "0.0") - cashNeeded)}",
                        "${amountToInrFormat(context, ladderData.ladCashAllocated)}/${amountToInrFormat(context, ladderData.ladExtraCashGenerated)}",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Cash left: ",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${amountToInrFormat(context, ladderData.ladCashLeft)}",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.green
                              : Colors.green[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Ladder number: ",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.indigo[200]
                              : Colors.indigo[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${ladderData.ladId} ",
                        style: TextStyle(
                          fontSize: 16,
                          color: !value.defaultTheme
                              ? Colors.indigo[200]
                              : Colors.indigo[800],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Step Size: ",
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              !value.defaultTheme ? Colors.white : Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${amountToInrFormat(context, ladderData.ladStepSize)}",
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              !value.defaultTheme ? Colors.white : Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Qty init/buysell/current",
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              !value.defaultTheme ? Colors.white : Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        "${ladderData.ladInitialBuyQuantity}/ ${ladderData.ladDefaultBuySellQuantity}/ ${ladderData.ladCurrentQuantity}",
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              !value.defaultTheme ? Colors.white : Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                // if (ladderData.status == FilterOption.active) ...[
                //   if (ladderData.reinvestProfit == true)
                //     const Text(
                //       "(Reinvest extra cash)",
                //       style: TextStyle(color: Colors.blueAccent),
                //     )
                //   else if (ladderData.reinvestProfit == false)
                //     const Text(
                //       "(Does not reinvest extra cash)",
                //       style: TextStyle(color: Colors.blueAccent),
                //     ),
                // ],
              ],
            ),
          ),
        ),
        SizedBox(
          height: 7,
        ),
        if (ladderData.isVisible)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 7,
              ),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    side: const BorderSide(
                      color: Color(0xFF0099CC),
                    ),
                  ),
                  onPressed: () {
                    if (!modifyBtnClick) {
                      modifyBtnClick = true;
                      showDialog(
                        context: context,
                        builder: (context) =>
                            buildModifyOptions(context, ladderData),
                      );
                    }
                  },
                  child: const Text(
                    "Modify",
                    style: TextStyle(color: Color(0xFF0099CC)),
                  ),
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    if (!modifyBtnClick) {
                      modifyBtnClick = true;
                      toggleLadderStatus(ladderData, ladderData.ladStatus,
                          ladderData.ladStatus == FilterOption.inactive);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor:
                          ladderData.ladStatus == FilterOption.inactive
                              ? Colors.blue
                              : Colors.red),
                  child: Text(
                    ladderData.ladStatus == FilterOption.inactive
                        ? "Activate Ladder"
                        : "Deactivate Ladder",
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(
                width: 7,
              ),
            ],
          ),
        const Divider(
          height: 20,
          thickness: 1,
          color: Colors.white54,
          indent: 15,
          endIndent: 15,
        )
      ],
    );
  }

  Widget ladderListUi({
    required LadderListModel stockLadderData,
    required ThemeProvider value,
    required LadderProvider ladderState,
    required int stockIndex,
  }) {
    return Theme(
      data: ThemeData(unselectedWidgetColor: Colors.white),
      child: Container(
        child: Column(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Text(
                      "${stockIndex + 1}",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  Text(
                    stockLadderData.stockName ?? "N/A",
                    style: TextStyle(
                        fontSize: 16,
                        color:
                            !value.defaultTheme ? Colors.white : Colors.black),
                  ),
                  SizedBox(width: 5),
                  Text(
                    "${amountToInrFormat(context, stockLadderData.currentPrice)}",
                    style: TextStyle(
                        fontSize: 16,
                        color:
                            !value.defaultTheme ? Colors.white : Colors.black),
                  ),
                ],
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      ladderState.updateStockFilterAtIndex = stockIndex;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: stockLadderData.selectedFilter ==
                                    FilterOption.both
                                ? Colors.green
                                : stockLadderData.selectedFilter ==
                                        FilterOption.active
                                    ? Colors.orange
                                    : Colors.blue,
                          ),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20))),
                      child: Text(
                        stockLadderData.selectedFilter == FilterOption.both
                            ? "Both"
                            : stockLadderData.selectedFilter ==
                                    FilterOption.active
                                ? "Active"
                                : "Inactive",
                        style: TextStyle(
                          color: stockLadderData.selectedFilter ==
                                  FilterOption.both
                              ? Colors.green
                              : stockLadderData.selectedFilter ==
                                      FilterOption.active
                                  ? Colors.orange
                                  : Colors.blue,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ladderState.toggleExpandLadderTileAtIndex = stockIndex;
                    },
                    icon: ladderState.ladderExpansionControllers[stockIndex]
                        ? Icon(Icons.keyboard_arrow_up, color: Colors.white)
                        : Icon(Icons.keyboard_arrow_down, color: Colors.white),
                  ),
                ],
              )
            ],
          ),
          Visibility(
              visible: ladderState.ladderExpansionControllers[stockIndex],
              child: Column(
                children: [
                  for (var i = 0; i < stockLadderData.ladders.length; i++)
                    if (stockLadderData.selectedFilter == FilterOption.both ||
                        stockLadderData.selectedFilter ==
                            stockLadderData.ladders[i].ladStatus)
                      ladderUi(
                          ladderData: stockLadderData.ladders[i],
                          ladderState: ladderState,
                          stockIndex: stockIndex,
                          stockData: stockLadderData,
                          ladderIndex: i,
                          value: value),
                ],
              ))
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ladderAddOrWithdrawCashProvider =
        Provider.of<LadderAddOrWithdrawCashProvider>(context, listen: true);
    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return Consumer<LadderProvider>(builder: (_, state, __) {
        return state.isLoading
            ? Center(child: Text("N/A"))
            : state.stockLadders.isEmpty
                ? Center(
                    child: Text(
                      "No ladders",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemBuilder: (context, index) {
                      return ladderListUi(
                          stockLadderData: state.stockLadders[index],
                          value: value,
                          ladderState: state,
                          stockIndex: index);
                    },
                    itemCount: state.stockLadders.length,
                  );
      });
    });
  }
}
