import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:provider/provider.dart';
import '../../ZZZZY_tradingMainPage/services/trade_main_rest_api_service.dart';
import '../../global/widgets/error_dialog.dart';
import '../../reusableConstantServices/notknown/helper.dart';
import '../models/get_updated_laddder_status_request.dart';
// import 'package:dozen_diamond/screens/addFunds.dart';
import '../widgets/edit_recommended_dialog1.dart';
import 'package:flutter/material.dart';

import '../../global/services/num_formatting.dart';
import '../models/delete_ladder_request.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../services/ladder_rest_api_service.dart';

// ignore: must_be_immutable
class LadderTab extends StatefulWidget {
  LadderTab(
      {super.key,
      required this.initiallyExpanded,
      required this.ladderlist,
      required this.ladderDataRequest,
      this.selectedTicker});

  final bool initiallyExpanded;
  List ladderlist;
  Function ladderDataRequest;
  String? selectedTicker;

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
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    });
  }

  void toggleLadderStatus(Ladder ladderInfo, FilterOption laddderStatus) async {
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
                            onPressed: () {
                              LadderRestApiService()
                                  .getUpdatedLadderStatus(
                                GetUpdatedLadderStatusRequest(
                                  ladLadderName: ladderInfo.ladName,
                                  ladId: ladderInfo.ladderId,
                                  ladStatus: "ACTIVE",
                                  ladReinvestProfit: ladderInfo.reinvestProfit,
                                  ladStockName: ladderInfo.ladStockName,
                                ),
                              )
                                  .then((res) {
                                if (res?.status == true) {
                                  Navigator.pop(context);
                                  _ladderProvider!.fetchAllLadder();
                                } else {
                                  if (res?.msg != null) {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          backgroundColor: Colors.transparent,
                                          content: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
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
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                    20,
                                                  ),
                                                  border: Border.all(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      "${res?.msg}",
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: const Text(
                                                        "Ok",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .cyanAccent),
                                                      ),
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
                                    showCustomAlertDialogFromHelper(
                                        context, res?.msg ?? "");
                                  }
                                }
                              }).catchError((err) {
                                Navigator.pop(context);
                                restApiErrorDialog(
                                  context,
                                  error: err,
                                  errorAction: ErrorAction.closeDialog,
                                  apiState: _apiStateProvider!,
                                );
                              });
                            },
                            child: const Text(
                              "Ok",
                              style: TextStyle(color: Colors.cyanAccent),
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
      LadderRestApiService()
          .getPositionById(ladderInfo.ladderId)
          .then((response) {
        modifyBtnClick = false;
        String dialogMessage =
            "Are you sure you want to deactivate the ladder ?";
        showCustomAlertDialogFromHelper(context, dialogMessage, () async {
          LadderRestApiService()
              .getUpdatedLadderStatus(
            GetUpdatedLadderStatusRequest(
                ladLadderName: ladderInfo.ladName,
                ladId: ladderInfo.ladderId,
                ladStatus: "INACTIVE",
                ladStockName: ladderInfo.ladStockName,
                ladReinvestProfit: ladderInfo.reinvestProfit),
          )
              .then((res) {
            _ladderProvider!.fetchAllLadder();
          }).catchError((err) {
            restApiErrorDialog(
              context,
              error: err,
              errorAction: ErrorAction.closeDialog,
              apiState: _apiStateProvider!,
            );
          });
        });
      });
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
          switchIndex: 2,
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
      // await updateLadderData();
      // setState(() {});
    } catch (e) {
      print(e);
    }
  }

  void refreshAfterDeleteLddr() {
    if (mounted) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => BottomNavigationbar(
          enableBackButton: false,
          enableMenuButton: true,
          switchIndex: 2,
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
                            updateLadder: true,
                            editLadder: true,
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

  Widget ladderUi({
    required LadderListModel ladderData,
    required ThemeProvider value,
    required LadderProvider ladderState,
    required int stockIndex,
  }) {
    return _tradeMainProvider!.selectedTickerForSimulation == "Select ticker" ||
            _tradeMainProvider!.selectedTickerForSimulation ==
                ladderData.stockName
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
                          child: Text("${stockIndex + 1}"),
                        ),
                        Text(
                          ladderData.stockName ?? "N/A",
                          style: TextStyle(
                              fontSize: 16,
                              color: !value.defaultTheme
                                  ? Colors.white
                                  : Colors.black),
                        ),
                        SizedBox(width: 5),
                        Text(
                          "${numToCurrency(ladderData.ladders[0].currentPrice)}",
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
                                  color: ladderData.selectedFilter ==
                                          FilterOption.both
                                      ? Colors.green
                                      : ladderData.selectedFilter ==
                                              FilterOption.active
                                          ? Colors.orange
                                          : Colors.blue,
                                ),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(20))),
                            child: Text(
                              ladderData.selectedFilter == FilterOption.both
                                  ? "Both"
                                  : ladderData.selectedFilter ==
                                          FilterOption.active
                                      ? "Active"
                                      : "Inactive",
                              style: TextStyle(
                                color: ladderData.selectedFilter ==
                                        FilterOption.both
                                    ? Colors.green
                                    : ladderData.selectedFilter ==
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
                        for (var i = 0; i < ladderData.ladders.length; i++)
                          if (ladderData.selectedFilter == FilterOption.both ||
                              ladderData.selectedFilter ==
                                  ladderData.ladders[i].status)
                            Row(
                              children: [
                                SizedBox(
                                  width: 9,
                                ),
                                Column(
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      onTap: () {
                                        if (mounted) {
                                          ladderState
                                              .toggleVisibilityOfLadderBtns(
                                                  stockIndex, i);
                                        }
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            left: 7, right: 7),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  alignment: Alignment.topLeft,
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        "${ladderData.ladders[i].title} ${ladderData.ladders[i].subTitle}",
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color: !value
                                                                  .defaultTheme
                                                              ? Colors.white
                                                              : Colors.black,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Text(
                                                        ladderData.ladders[i]
                                                                    .status ==
                                                                FilterOption
                                                                    .active
                                                            ? "(Active)"
                                                            : "(Inactive)",
                                                        style: TextStyle(
                                                          color: ladderData
                                                                      .selectedFilter ==
                                                                  FilterOption
                                                                      .active
                                                              ? Colors.orange
                                                              : ladderData.selectedFilter ==
                                                                      FilterOption
                                                                          .inactive
                                                                  ? Colors.blue
                                                                  : Colors
                                                                      .green,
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
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Min./Initial/Target price: ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.yellow[200]
                                                          : Colors.purple[400],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(ladderData.ladders[i].minimumPrice)}/${numToCurrency(ladderData.ladders[i].initialPurchasePrice)}/${numToCurrency(ladderData.ladders[i].targetPrice)}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.yellow[200]
                                                          : Colors.purple[400],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Cash gain/Needed: ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.green
                                                          : Colors.green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(double.parse(ladderData.ladders[i].ladCashGain ?? "0.0"))}/${numToCurrency(double.parse(ladderData.ladders[i].ladCashNeeded ?? "0.0"))}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.green
                                                          : Colors.green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Cash Available/Extra:",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.green
                                                          : Colors.green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(double.parse(ladderData.ladders[i].ladCashAvailable ?? "0.0"))}/${numToCurrency(double.parse(ladderData.ladders[i].ladExtraCash ?? "0.0"))}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.green
                                                          : Colors.green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Ladder number: ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.indigo[200]
                                                          : Colors.indigo[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${ladderData.ladders[i].ladderId} ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.indigo[200]
                                                          : Colors.indigo[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Step Size: ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${ladderData.ladders[i].stepSize}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              alignment: Alignment.topLeft,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "Qty init/buysell/current",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${ladderData.ladders[i].iBq}/ ${ladderData.ladders[i].defaultBuySellQty}/ ${ladderData.ladders[i].ladCurrentQuantiy}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color: !value.defaultTheme
                                                          ? Colors.white
                                                          : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (ladderData.ladders[i].status ==
                                                FilterOption.active) ...[
                                              if (ladderData.ladders[i]
                                                      .reinvestProfit ==
                                                  true)
                                                const Text(
                                                  "(Reinvest extra cash)",
                                                  style: TextStyle(
                                                      color: Colors.blueAccent),
                                                )
                                              else if (ladderData.ladders[i]
                                                      .reinvestProfit ==
                                                  false)
                                                const Text(
                                                  "(Does not reinvest extra cash)",
                                                  style: TextStyle(
                                                      color: Colors.blueAccent),
                                                ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 7,
                                    ),
                                    if (ladderData.ladders[i].isVisible)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: 7,
                                          ),
                                          Expanded(
                                            child: OutlinedButton(
                                              style: OutlinedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                side: const BorderSide(
                                                  color: Color(0xFF0099CC),
                                                ),
                                              ),
                                              onPressed: () {
                                                if (!modifyBtnClick) {
                                                  modifyBtnClick = true;
                                                  modifyLadder(
                                                      ladderData.ladders[i]);
                                                }
                                              },
                                              child: const Text(
                                                "Modify",
                                                style: TextStyle(
                                                    color: Color(0xFF0099CC)),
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
                                                  toggleLadderStatus(
                                                      ladderData.ladders[i],
                                                      ladderData
                                                          .ladders[i].status);
                                                }
                                              },
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor: ladderData
                                                              .ladders[i]
                                                              .status ==
                                                          FilterOption.inactive
                                                      ? Colors.blue
                                                      : Colors.red),
                                              child: Text(
                                                ladderData.ladders[i].status ==
                                                        FilterOption.inactive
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
                                ),
                              ],
                            ),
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
            : state.ladders.isEmpty
                ? Center(
                    child: Text(
                      "No ladders",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  )
                : ListView.builder(
                    itemBuilder: (context, index) {
                      return ladderUi(
                          ladderData: state.ladders[index],
                          value: value,
                          ladderState: state,
                          stockIndex: index);
                    },
                    itemCount: state.ladders.length,
                  );
      });
    });
  }
}
