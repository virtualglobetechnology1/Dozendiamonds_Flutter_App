import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:provider/provider.dart';

import '../../ZY_backendConnection/stateManagement/api_data_provider.dart';
import '../../ZZZZY_tradingMainPage/services/trade_main_rest_api_service.dart';
import '../../reusableConstantServices/notknown/helper.dart';
import '../models/get_updated_laddder_status_request.dart';
import '../../AB_ladder/models/update_ladder_request.dart';
// import 'package:dozen_diamond/screens/addFunds.dart';
import '../../AB_ladder/widgets/edit_recommended_dialog1.dart';
import 'package:flutter/material.dart';

import '../../global/services/num_formatting.dart';
import '../models/delete_ladder_request.dart';
import '../../AB_ladder/models/ladder_list_model.dart';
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

  void getLadderData() {
    if (mounted) {
      setState(() {
        widget.ladderlist.clear();
      });
    }
    LadderRestApiService().getLadder().then((res) {
      if (res?.status == true && res?.data != null) {
        if (res!.data!.isEmpty) {
          if (mounted) {
            setState(() {
              isError = true;
            });
          }
          return;
        }
        for (var i in res.data!) {
          List<LadderListModel> ladderListData = [];
          if (i.ladderData != null) {
            for (var j in i.ladderData!) {
              setState(() {
                ladderListData.add(LadderListModel(
                    initialPurchasePrice:
                        double.tryParse(j.initialPurchasePrice ?? "0.0") ?? 0.0,
                    ladCostForAllStock:
                        double.tryParse(j.ladCashGainForAllStock ?? "0.0") ??
                            0.0,
                    ladCashGainForNewStock:
                        double.tryParse(j.ladCashGainForNewStock ?? "0.0") ??
                            0.0,
                    ladName: j.ladLadderName.toString(),
                    ladStockName: j.ladStockName.toString(),
                    stockBoughtAfterInitialPurchase:
                        j.ladStocksBoughtAfterInitalPurchase ?? 0,
                    ladderId: j.ladId ?? 0,
                    title: j.ladStockName.toString(),
                    status: j.ladStatus.toString() == "INACTIVE"
                        ? "Inactive Ladder"
                        : "Active Ladder",
                    subTitle: j.ladLadderName.toString(),
                    trailingcolor: Colors.green,
                    ladCashInitialAllocated:
                        double.tryParse(j.ladCashInitialAllocated ?? "0.0") ??
                            0.0,
                    currentPrice:
                        double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                    defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                    iBq: j.ladInitialBuyQuantity ?? 0,
                    ladMaxPurchaseCashGain:
                        double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ??
                            0.0,
                    minimumPrice:
                        double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                    targetPrice:
                        double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                    stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                    reinvestProfit: j.ladReinvestProfit ?? false,
                    isVisible: false,
                    marketOrder: j.ladMarketOrder ?? false,
                    ladCashNeeded: j.ladCashNeeded ?? "",
                    ladCashAllocated: j.ladCashAllocated,
                    ladCashGain: j.ladCashGain ?? "0.0",
                    ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                    ladCashAvailable: j.ladAvailableCash ?? "0.0",
                    ladExtraCash: j.ladExtraCash ?? "0.0"));
              });
            }
          }
          if (mounted) {
            setState(() {
              widget.ladderlist.add(
                {
                  "Title": i.stockName,
                  "SelectedFilterOption": "both",
                  "Data": ladderListData,
                },
              );
            });
          }
        }
        // widget.initSocket();
      }
    });
  }

  Future<void> updateLadderData() async {
    widget.ladderlist.clear();

    final res = await LadderRestApiService().getLadder();
    if (res?.status == true && res?.data != null) {
      if (res!.data!.isEmpty) {
        if (mounted) {
          setState(() {
            isError = true;
          });
        }
        return;
      }
      for (var i in res.data!) {
        List<LadderListModel> ladderListData = [];
        if (i.ladderData != null) {
          for (var j in i.ladderData!) {
            ladderListData.add(LadderListModel(
                initialPurchasePrice:
                    double.tryParse(j.initialPurchasePrice ?? "0.0") ?? 0.0,
                ladCostForAllStock:
                    double.tryParse(j.ladCashGainForAllStock ?? "0.0") ?? 0.0,
                ladCashGainForNewStock:
                    double.tryParse(j.ladCashGainForNewStock ?? "0.0") ?? 0.0,
                ladName: j.ladLadderName.toString(),
                ladStockName: j.ladStockName.toString(),
                stockBoughtAfterInitialPurchase:
                    j.ladStocksBoughtAfterInitalPurchase ?? 0,
                ladderId: j.ladId ?? 0,
                title: j.ladStockName.toString(),
                status: j.ladStatus.toString() == "INACTIVE"
                    ? "Inactive Ladder"
                    : "Active Ladder",
                subTitle: j.ladLadderName.toString(),
                trailingcolor: Colors.green,
                ladCashInitialAllocated:
                    double.tryParse(j.ladCashInitialAllocated ?? "0.0") ?? 0.0,
                currentPrice: double.tryParse(j.currentPrice ?? "0.0") ?? 0.0,
                defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                iBq: j.ladInitialBuyQuantity ?? 0,
                ladMaxPurchaseCashGain:
                    double.tryParse(j.ladMaxPurchaseCashGain ?? "0.0") ?? 0.0,
                minimumPrice:
                    double.tryParse(j.ladMinimumPrice ?? "0.0") ?? 0.0,
                targetPrice: double.tryParse(j.ladTargetPrice ?? "0.0") ?? 0.0,
                stepSize: double.tryParse(j.ladStepSize ?? "0.0") ?? 0.0,
                reinvestProfit: j.ladReinvestProfit ?? false,
                isVisible: false,
                marketOrder: j.ladMarketOrder ?? false,
                ladCashNeeded: j.ladCashNeeded ?? "",
                ladCashAllocated: j.ladCashAllocated,
                ladCashGain: j.ladCashNeeded ?? "0.0",
                ladCurrentQuantiy: j.ladCurrentQuantity ?? 0,
                ladCashAvailable: j.ladAvailableCash ?? "0.0",
                ladExtraCash: j.ladExtraCash ?? "0.0"));
          }
        }
        if (mounted) {
          setState(() {
            widget.ladderlist.add(
              {
                "Title": i.stockName,
                "SelectedFilterOption": "both",
                "Data": ladderListData,
              },
            );
          });
        }
      }
    }
    // Future.delayed(Duration.zero).then((value) {
    // });
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    widget.ladderDataRequest(getLadderData);
    if (mounted) {
      setState(() {
        widget.ladderlist.clear();
      });
    }
    getLadderData();
  }

  Widget modifyLadderDialog(int i, int index) {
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
                            symSecurityId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                .ladStockName,
                            tE: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                .targetPrice
                                .toStringAsFixed(0),
                            currentStockPrice:
                                "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).currentPrice}",
                            setDefaultBuySellQty:
                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                    .defaultBuySellQty,
                            allocatedCash:
                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                    .ladCashInitialAllocated,
                            stockName: ((widget.ladderlist[index]["Data"] as List)[i]
                                    as LadderListModel)
                                .ladStockName,
                            initialPurchasePrice:
                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                    .initialPurchasePrice
                                    .toString(),
                            minimumPriceForUpdateLadder:
                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).minimumPrice,
                            updateLadder: true,
                            editLadder: true,
                            newLadder: false,
                            updateLadderList: refreshAfterDeleteLddr,
                            ladStatus: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).status,
                            ladderId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladderId,
                            ladderName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName);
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

  @override
  Widget build(BuildContext context) {
    return widget.ladderlist.isEmpty
        ? Center(
            child: isError
                ? const Text("No ladder available")
                : const CircularProgressIndicator(),
          )
        : Consumer<ThemeProvider>(builder: (context, value, child) {
            return ListView.builder(
              itemBuilder: (context, index) {
                bool modifyLadderDialogOpen = false;

                return widget.selectedTicker == null ||
                        widget.selectedTicker ==
                            widget.ladderlist[index]["Title"]
                    ? Theme(
                        data: ThemeData(unselectedWidgetColor: Colors.white),
                        child: ExpansionTile(
                          initiallyExpanded: widget.initiallyExpanded,
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    widget.ladderlist[index]["Title"]
                                        .toString(),
                                    style: TextStyle(
                                        color: !value.defaultTheme ?? false
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    "${numToCurrency(((widget.ladderlist[index]["Data"] as List)[0] as LadderListModel).currentPrice)}",
                                    style: TextStyle(
                                        color: !value.defaultTheme ?? false
                                            ? Colors.white
                                            : Colors.black),
                                  ),
                                ],
                              ),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    if (widget.ladderlist[index]
                                            ["SelectedFilterOption"] ==
                                        "both") {
                                      widget.ladderlist[index]
                                              ["SelectedFilterOption"] =
                                          "Active Ladder";
                                    } else if (widget.ladderlist[index]
                                            ["SelectedFilterOption"] ==
                                        "Active Ladder") {
                                      widget.ladderlist[index]
                                              ["SelectedFilterOption"] =
                                          "Inactive Ladder";
                                    } else {
                                      widget.ladderlist[index]
                                          ["SelectedFilterOption"] = "both";
                                    }
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: widget.ladderlist[index]
                                                    ["SelectedFilterOption"] ==
                                                "both"
                                            ? Colors.green
                                            : widget.ladderlist[index][
                                                        "SelectedFilterOption"] ==
                                                    "Active Ladder"
                                                ? Colors.orange
                                                : Colors.blue,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20))),
                                  child: Text(
                                    widget.ladderlist[index]
                                                ["SelectedFilterOption"] ==
                                            "both"
                                        ? "Both"
                                        : widget.ladderlist[index]
                                                    ["SelectedFilterOption"] ==
                                                "Active Ladder"
                                            ? "Active"
                                            : "Inactive",
                                    style: TextStyle(
                                      color: widget.ladderlist[index]
                                                  ["SelectedFilterOption"] ==
                                              "both"
                                          ? Colors.green
                                          : widget.ladderlist[index][
                                                      "SelectedFilterOption"] ==
                                                  "Active Ladder"
                                              ? Colors.orange
                                              : Colors.blue,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          children: [
                            for (var i = 0;
                                i <
                                    (widget.ladderlist[index]["Data"]
                                            as List<LadderListModel>)
                                        .length;
                                i++)
                              if (widget.ladderlist[index]
                                          ["SelectedFilterOption"] ==
                                      "both" ||
                                  widget.ladderlist[index]
                                          ["SelectedFilterOption"] ==
                                      (widget.ladderlist[index]["Data"]
                                              as List<LadderListModel>)[i]
                                          .status)
                                Column(
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      onTap: () {
                                        if (mounted) {
                                          setState(() {
                                            ((widget.ladderlist[index]["Data"]
                                                            as List)[i]
                                                        as LadderListModel)
                                                    .isVisible =
                                                !((widget.ladderlist[index]
                                                            ["Data"] as List)[i]
                                                        as LadderListModel)
                                                    .isVisible;
                                          });
                                        }
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            left: 20, right: 20),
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
                                                        "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).title} ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).subTitle}",
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          color:
                                                              !value.defaultTheme ??
                                                                      false
                                                                  ? Colors.white
                                                                  : Colors
                                                                      .black,
                                                          // fontWeight:
                                                          //     FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Text(
                                                        ((widget.ladderlist[index]["Data"]
                                                                            as List)[i]
                                                                        as LadderListModel)
                                                                    .status ==
                                                                "Active Ladder"
                                                            ? "(Active)"
                                                            : "(Inactive)",
                                                        style: TextStyle(
                                                          color: widget.ladderlist[
                                                                          index]
                                                                      [
                                                                      "SelectedFilterOption"] ==
                                                                  "Active Ladder"
                                                              ? Colors.orange
                                                              : widget.ladderlist[
                                                                              index]
                                                                          [
                                                                          "SelectedFilterOption"] ==
                                                                      "Inactive Ladder"
                                                                  ? Colors.blue
                                                                  : ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                                                              .status ==
                                                                          "Active Ladder"
                                                                      ? Colors
                                                                          .green
                                                                      : Colors
                                                                          .red,
                                                          fontSize: 16,
                                                          // fontWeight:
                                                          // FontWeight.bold,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // Container(
                                                //   alignment: Alignment.topLeft,
                                                //   child: Text(
                                                //     "IBQ: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).iBq}",
                                                //     style: TextStyle(
                                                //       fontSize: 20,
                                                //       color: ((widget.ladderlist[
                                                //                           index]
                                                //                       ["Data"]
                                                //                   as List)[i]
                                                //               as LadderListModel)
                                                //           .trailingcolor,
                                                //       fontWeight: FontWeight.bold,
                                                //     ),
                                                //   ),
                                                // ),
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors
                                                                  .yellow[200]
                                                              : Colors
                                                                  .purple[400],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).minimumPrice)}/${numToCurrency(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).initialPurchasePrice)}/${numToCurrency(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).targetPrice)}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors
                                                                  .yellow[200]
                                                              : Colors
                                                                  .purple[400],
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.green
                                                              : Colors
                                                                  .green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(double.parse(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCashGain ?? "0.0"))}/${numToCurrency(double.parse(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCashNeeded ?? "0.0"))}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.green
                                                              : Colors
                                                                  .green[800],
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.green
                                                              : Colors
                                                                  .green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${numToCurrency(double.parse(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCashAvailable ?? "0.0"))}/${numToCurrency(double.parse(((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladExtraCash ?? "0.0"))}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.green
                                                              : Colors
                                                                  .green[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Row(
                                            //   mainAxisAlignment:
                                            //       MainAxisAlignment.spaceBetween,
                                            //   children: [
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors
                                                                  .indigo[200]
                                                              : Colors
                                                                  .indigo[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladderId} ",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors
                                                                  .indigo[200]
                                                              : Colors
                                                                  .indigo[800],
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            // Container(
                                            //   alignment: Alignment.topLeft,
                                            //   child: Text(
                                            //     "Current Price: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).currentPrice.toStringAsFixed(2)}",
                                            //     style: const TextStyle(
                                            //       fontSize: 16,
                                            //       color: Colors.white,
                                            //       fontWeight:
                                            //           FontWeight.normal,
                                            //     ),
                                            //   ),
                                            // ),
                                            //   ],
                                            // ),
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.white
                                                              : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).stepSize}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.white
                                                              : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            // Container(
                                            //   alignment: Alignment.topLeft,
                                            //   child: Text(
                                            //     "Allocated Cash: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).allocatedCash}",
                                            //     style: const TextStyle(
                                            //       fontSize: 16,
                                            //       color: Colors.white,
                                            //       fontWeight: FontWeight.normal,
                                            //     ),
                                            //   ),
                                            // ),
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
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.white
                                                              : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).iBq}/ ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).defaultBuySellQty}/ ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCurrentQuantiy}",
                                                    style: TextStyle(
                                                      fontSize: 16,
                                                      color:
                                                          !value.defaultTheme ??
                                                                  false
                                                              ? Colors.white
                                                              : Colors.black,
                                                      fontWeight:
                                                          FontWeight.normal,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (((widget.ladderlist[index]
                                                            ["Data"] as List)[i]
                                                        as LadderListModel)
                                                    .status ==
                                                "Active Ladder") ...[
                                              if (((widget.ladderlist[index]
                                                                  ["Data"]
                                                              as List)[i]
                                                          as LadderListModel)
                                                      .reinvestProfit ==
                                                  true)
                                                const Text(
                                                  "(ReinvestProfit)",
                                                  style: TextStyle(
                                                      color: Colors.blueAccent),
                                                )
                                              else if (((widget.ladderlist[
                                                                  index]["Data"]
                                                              as List)[i]
                                                          as LadderListModel)
                                                      .reinvestProfit ==
                                                  false)
                                                const Text(
                                                  "(Does not ReinvestProfit)",
                                                  style: TextStyle(
                                                      color: Colors.blueAccent),
                                                ),
                                            ],
                                          ],
                                        ),

                                        // Container(
                                        //   alignment: Alignment.topLeft,
                                        //   child: Text(
                                        //     "Cash For Ladder: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).cashForladder}",
                                        //     style: const TextStyle(
                                        //       fontSize: 16,
                                        //       color: Colors.white70,
                                        //       fontWeight: FontWeight.normal,
                                        //     ),
                                        //   ),
                                        // ),
                                      ),
                                    ),
                                    if (((widget.ladderlist[index]["Data"]
                                            as List)[i] as LadderListModel)
                                        .isVisible)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: 5,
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
                                                TradeMainRestApiService()
                                                    .getStartTrading()
                                                    .then((res) {
                                                  if (res?.status == true) {
                                                    if (res?.data
                                                            ?.regTradingStatus ==
                                                        true) {
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            AlertDialog(
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          content: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                              top: 20,
                                                              bottom: 10,
                                                              left: 20,
                                                              right: 20,
                                                            ),
                                                            width:
                                                                double.infinity,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.black,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                20,
                                                              ),
                                                              border:
                                                                  Border.all(
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                            child: Column(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                const Text(
                                                                  "Trading Status is currently active. To Modify the Ladder please stop trading first.",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 20,
                                                                ),
                                                                TextButton(
                                                                  onPressed:
                                                                      () {
                                                                    Navigator.of(
                                                                            context)
                                                                        .pop();
                                                                  },
                                                                  child:
                                                                      const Text(
                                                                    "OK",
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      if (!modifyLadderDialogOpen) {
                                                        setState(() {
                                                          modifyLadderDialogOpen =
                                                              !modifyLadderDialogOpen;
                                                        });
                                                        showDialog(
                                                          barrierDismissible:
                                                              false,
                                                          context: context,
                                                          builder: (context) =>
                                                              modifyLadderDialog(
                                                                  i, index),
                                                        );
                                                      }
                                                    }
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                          "Something went wrong!",
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                });
                                              },
                                              child: const Text(
                                                "Modify",
                                                style: TextStyle(
                                                    color: Color(0xFF0099CC)),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 7,
                                          ),
                                          if (((widget.ladderlist[index]["Data"]
                                                          as List)[i]
                                                      as LadderListModel)
                                                  .status ==
                                              "Inactive Ladder")
                                            Expanded(
                                              child: ElevatedButton(
                                                onPressed: () async {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return AlertDialog(
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        content: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                top: 20,
                                                                bottom: 10,
                                                                left: 20,
                                                                right: 20,
                                                              ),
                                                              width: double
                                                                  .infinity,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .black,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                  20,
                                                                ),
                                                                border:
                                                                    Border.all(
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      const Text(
                                                                        "Reinvest Profit?",
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Colors.white,
                                                                        ),
                                                                      ),
                                                                      Theme(
                                                                        data: ThemeData(
                                                                            unselectedWidgetColor:
                                                                                Colors.white),
                                                                        child:
                                                                            StatefulBuilder(
                                                                          builder: (context, localSetState) =>
                                                                              Checkbox(
                                                                            activeColor:
                                                                                Colors.blue,
                                                                            value:
                                                                                (((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).reinvestProfit),
                                                                            onChanged:
                                                                                (value) {
                                                                              localSetState(() {
                                                                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).reinvestProfit = value;
                                                                                print("trudr$value");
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
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      TextButton(
                                                                        onPressed:
                                                                            () {
                                                                          Navigator.of(context)
                                                                              .pop();
                                                                        },
                                                                        child:
                                                                            const Text(
                                                                          "Cancel",
                                                                          style:
                                                                              TextStyle(color: Colors.red),
                                                                        ),
                                                                      ),
                                                                      TextButton(
                                                                        onPressed:
                                                                            () async {
                                                                          // Navigator.of(context)
                                                                          //     .pop();

                                                                          await LadderRestApiService()
                                                                              .getUpdatedLadderStatus(
                                                                            GetUpdatedLadderStatusRequest(
                                                                              ladLadderName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName,
                                                                              ladId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladderId,
                                                                              ladStatus: "ACTIVE",
                                                                              ladReinvestProfit: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).reinvestProfit,
                                                                              ladStockName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladStockName,
                                                                            ),
                                                                          )
                                                                              .then((res) {
                                                                            Navigator.of(context).pushReplacement(MaterialPageRoute(
                                                                              builder: (context) {
                                                                                return BottomNavigationbar(
                                                                                  enableBackButton: false,
                                                                                  enableMenuButton: true,
                                                                                  switchIndex: 2,
                                                                                  goToIndex: 1,
                                                                                );
                                                                              },
                                                                            ));
                                                                            if (res?.status ==
                                                                                true) {
                                                                              updateLadderData();
                                                                            } else {
                                                                              if (res?.msg != null) {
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
                                                                                                    Navigator.of(context).pop();
                                                                                                  },
                                                                                                  child: const Text(
                                                                                                    "Ok",
                                                                                                    style: TextStyle(color: Colors.cyanAccent),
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
                                                                                showCustomAlertDialogFromHelper(context, res?.msg ?? "");
                                                                              }
                                                                            }
                                                                          });
                                                                        },
                                                                        child:
                                                                            const Text(
                                                                          "Ok",
                                                                          style:
                                                                              TextStyle(color: Colors.cyanAccent),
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
                                                },
                                                child: const Text(
                                                  "Activate Ladder",
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            )
                                          else
                                            Expanded(
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                    backgroundColor:
                                                        Colors.red),
                                                onPressed: () async {
                                                  await LadderRestApiService()
                                                      .getPositionById(((widget
                                                                          .ladderlist[
                                                                      index]["Data"]
                                                                  as List)[i]
                                                              as LadderListModel)
                                                          .ladderId)
                                                      .then((response) {
                                                    String dialogMessage =
                                                        "Are you sure you want to deactivate the ladder ?";
                                                    showCustomAlertDialogFromHelper(
                                                        context, dialogMessage,
                                                        () async {
                                                      await LadderRestApiService()
                                                          .getUpdatedLadderStatus(
                                                        GetUpdatedLadderStatusRequest(
                                                            ladLadderName:
                                                                ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                                                    .ladName,
                                                            ladId: ((widget.ladderlist[index]["Data"]
                                                                        as List)[i]
                                                                    as LadderListModel)
                                                                .ladderId,
                                                            ladStatus:
                                                                "INACTIVE",
                                                            ladStockName: ((widget.ladderlist[index]
                                                                            ["Data"]
                                                                        as List)[i]
                                                                    as LadderListModel)
                                                                .ladStockName,
                                                            ladReinvestProfit:
                                                                ((widget.ladderlist[index]["Data"] as List)[i]
                                                                        as LadderListModel)
                                                                    .reinvestProfit),
                                                      )
                                                          .then((res) {
                                                        Navigator.of(context)
                                                            .pushReplacement(
                                                                MaterialPageRoute(
                                                          builder: (context) {
                                                            return BottomNavigationbar(
                                                              enableBackButton:
                                                                  false,
                                                              enableMenuButton:
                                                                  true,
                                                              switchIndex: 2,
                                                              goToIndex: 1,
                                                            );
                                                          },
                                                        ));
                                                        updateLadderData();
                                                      });
                                                    });
                                                  });
                                                },
                                                child: const Text(
                                                  "Deactivate Ladder",
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                        ],
                                      ),
                                    Divider(
                                      height: 20,
                                      thickness: 1,
                                      color: value.defaultTheme
                                          ? Colors.black
                                          : Colors.white54,
                                      indent: 15,
                                      endIndent: 15,
                                    )
                                  ],
                                ),
                            // const Divider(
                            //   height: 20,
                            //   thickness: 1,
                            //   color: Colors.white54,
                            //   indent: 15,
                            //   endIndent: 15,
                            // )
                          ],
                        ),
                      )
                    : Container();
              },
              // separatorBuilder: (context, index) => const Divider(
              //   color: Colors.white70,
              // ),
              itemCount: widget.ladderlist.length,
            );
          });
  }
}
