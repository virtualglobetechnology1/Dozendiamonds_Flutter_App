import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:provider/provider.dart';
import '../../ZZZZY_tradingMainPage/services/trade_main_rest_api_service.dart';
import '../../global/functions/helper.dart';
import '../../global/widgets/error_dialog.dart';
import '../models/toggle_laddder_activation_status_request.dart';
// import 'package:dozen_diamond/screens/addFunds.dart';
import '../widgets/edit_recommended_dialog1.dart';
import 'package:flutter/material.dart';

import '../../global/services/num_formatting.dart';
import '../models/delete_ladder_request.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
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
  ApiStateProvider? _apiStateProvider;
  bool modifyBtnClick = false;

  @override
  void initState() {
    super.initState();
    _ladderProvider = Provider.of<LadderProvider>(context, listen: false);
    _apiStateProvider = Provider.of<ApiStateProvider>(context, listen: false);
    _tradeMainProvider = Provider.of<TradeMainProvider>(context, listen: false);
    callInitialApi();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  void callInitialApi() {
    _ladderProvider!.fetchAllLadder().then((value) {}).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: callInitialApi,
        apiState: _apiStateProvider!,
      );
    });
  }

  void toggleLadderActivation(Ladder ladderInfo, bool isInActive) async {
    try {
      await LadderRestApiService()
          .toggleLadderActivationStatus(ToggleLadderActivationStatusRequest(
        ladLadderName: ladderInfo.ladName,
        ladId: ladderInfo.ladderId,
        ladStatus: isInActive ? "ACTIVE" : "INACTIVE",
        ladReinvestProfit: ladderInfo.reinvestProfit,
        ladStockName: ladderInfo.ladStockName,
      ));
      // While Deactivating a single ladder due to pop black screen was appearing
      if (isInActive) Navigator.pop(context);

      await _ladderProvider!.fetchAllLadder();
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      Navigator.pop(context);
      restApiErrorDialog(
        context,
        error: err,
        action: () => toggleLadderActivation(ladderInfo, isInActive),
        apiState: _apiStateProvider!,
      );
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
                                value: (ladderInfo.reinvestProfit),
                                onChanged: (value) {
                                  localSetState(() {
                                    ladderInfo.reinvestProfit = value;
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
      // LadderRestApiService()
      //     .getPositionById(ladderInfo.ladderId)
      //     .then((response) {
      // }).catchError((err) {
      //   restApiErrorDialog(context,
      //       error: err,
      //       // action: () => deleteLadder(ladderId),
      //       apiState: _apiStateProvider!);
      // });
    }
  }

  void deleteLadder(int ladderId) async {
    try {
      final res = await LadderRestApiService().deleteLadder(DeleteLadderRequest(
        ladId: ladderId,
      ));
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => BottomNavigationbar(
          enableBackButton: false,
          enableMenuButton: true,
          bottomNavigatonIndex: 2,
          goToIndex: 1,
        ),
      ));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              res,
            ),
          ),
        );
      }
    } on HttpApiException catch (err) {
      restApiErrorDialog(context,
          error: err,
          action: () => deleteLadder(ladderId),
          apiState: _apiStateProvider!);
    }
  }

  void refreshAfterDeleteLddr() {
    if (mounted) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => BottomNavigationbar(
          enableBackButton: false,
          enableMenuButton: true,
          bottomNavigatonIndex: 2,
          goToIndex: 1,
        ),
      ));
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
                    Navigator.pop(context);
                    showDialog(
                      context: context,
                      builder: (context) {
                        return EditRecommendedDialog(
                            symSecurityId: modifyLadderInfo.ladStockName,
                            tE: modifyLadderInfo.targetPrice.toStringAsFixed(0),
                            currentStockPrice:
                                modifyLadderInfo.currentPrice.toString(),
                            setDefaultBuySellQty:
                                modifyLadderInfo.defaultBuySellQty,
                            allocatedCash:
                                modifyLadderInfo.ladCashInitialAllocated,
                            stockName: modifyLadderInfo.ladStockName,
                            initialPurchasePrice: modifyLadderInfo
                                .initialPurchasePrice
                                .toString(),
                            minimumPriceForUpdateLadder:
                                modifyLadderInfo.minimumPrice,
                            newLadder: false,
                            updateLadderList: refreshAfterDeleteLddr,
                            ladStatus:
                                modifyLadderInfo.status == FilterOption.active
                                    ? "ACTIVE"
                                    : "INACTIVE",
                            ladderId: modifyLadderInfo.ladderId,
                            ladderName: modifyLadderInfo.ladName);
                      },
                    );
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

  Widget ladderUi(
      {required Ladder ladderData,
      required ThemeProvider value,
      required LadderProvider ladderState,
      required int stockIndex,
      required int ladderIndex,
      required LadderListModel stockData}) {
    double tempStepSize =
        (ladderData.targetPrice - ladderData.initialPurchasePrice) /
            ladderData.numberOfStepAboveInitialPurchase;
    double lastTradePrice = 0.0;
    lastTradePrice = ladderData.ladLastStepPrice != null
        ? ladderData.ladLastStepPrice!
        : ladderData.initialPurchasePrice;

    double cashNeeded = 0.0;
    double averagePurchasePrice = lastTradePrice / 2;
    double numberOfStepsTillMinimumPriceFromCurrentPrice =
        (lastTradePrice / tempStepSize);
    cashNeeded = numberOfStepsTillMinimumPriceFromCurrentPrice *
        ladderData.defaultBuySellQty *
        averagePurchasePrice;
    print(
        "last trade price $lastTradePrice, average purchase price $averagePurchasePrice, num of step $numberOfStepsTillMinimumPriceFromCurrentPrice");
    if (ladderData.ladCurrentQuantiy == 0) {
      cashNeeded += ladderData.iBq * ladderData.initialPurchasePrice;
    }
    double cashLeft = ladderData.ladMaxPurchaseCashGain +
        (double.tryParse(ladderData.ladCashGain ?? "0.0") ?? 0.0);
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
                            "${ladderData.title} ${ladderData.subTitle}",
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
                            ladderData.status == FilterOption.active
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
                        "${numToCurrency(ladderData.minimumPrice)}/${numToCurrency(ladderData.initialPurchasePrice)}/${numToCurrency(ladderData.targetPrice)}",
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
                        "${numToCurrency(double.parse(ladderData.ladCashGain ?? "0.0"))}/${numToCurrency(cashNeeded)}",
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
                        "${numToCurrency(ladderData.ladMaxPurchaseCashGain)}/${numToCurrency(ladderData.ladMaxPurchaseCashGain + double.parse(ladderData.ladCashGain ?? "0.0") - cashNeeded)}",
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
                        "${numToCurrency(cashLeft)}",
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
                        "${ladderData.ladderId} ",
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
                        "${ladderData.stepSize}",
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
                        "${ladderData.iBq}/ ${ladderData.defaultBuySellQty}/ ${ladderData.ladCurrentQuantiy}",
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
                if (ladderData.status == FilterOption.active) ...[
                  if (ladderData.reinvestProfit == true)
                    const Text(
                      "(Reinvest extra cash)",
                      style: TextStyle(color: Colors.blueAccent),
                    )
                  else if (ladderData.reinvestProfit == false)
                    const Text(
                      "(Does not reinvest extra cash)",
                      style: TextStyle(color: Colors.blueAccent),
                    ),
                ],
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
                      modifyLadder(ladderData);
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
                      toggleLadderStatus(ladderData, ladderData.status,
                          ladderData.status == FilterOption.inactive);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor:
                          ladderData.status == FilterOption.inactive
                              ? Colors.blue
                              : Colors.red),
                  child: Text(
                    ladderData.status == FilterOption.inactive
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
    return _tradeMainProvider!.selectedTickerForSimulation == "Select ticker" ||
            _tradeMainProvider!.selectedTickerForSimulation ==
                stockLadderData.stockName
        ? Theme(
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
                              color: !value.defaultTheme
                                  ? Colors.white
                                  : Colors.black),
                        ),
                        SizedBox(width: 5),
                        Text(
                          "${numToCurrency(stockLadderData.ladders[0].currentPrice)}",
                          style: TextStyle(
                              fontSize: 16,
                              color: !value.defaultTheme
                                  ? Colors.white
                                  : Colors.black),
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
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(20))),
                            child: Text(
                              stockLadderData.selectedFilter ==
                                      FilterOption.both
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
                            ladderState.toggleExpandLadderTileAtIndex =
                                stockIndex;
                          },
                          icon:
                              ladderState.ladderExpansionControllers[stockIndex]
                                  ? Icon(Icons.keyboard_arrow_up,
                                      color: Colors.white)
                                  : Icon(Icons.keyboard_arrow_down,
                                      color: Colors.white),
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
                          if (stockLadderData.selectedFilter ==
                                  FilterOption.both ||
                              stockLadderData.selectedFilter ==
                                  stockLadderData.ladders[i].status)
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
          )
        : Container();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return Consumer<LadderProvider>(builder: (_, state, __) {
        return state.isLoading
            ? Center(
                child: const CircularProgressIndicator(),
              )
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
