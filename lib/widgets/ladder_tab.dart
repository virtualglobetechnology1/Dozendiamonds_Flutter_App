import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/components/helper.dart';
import 'package:dozen_diamond/models/api_models/get_updated_laddder_status_request.dart';
import 'package:dozen_diamond/models/api_models/update_ladder_request.dart';
import 'package:dozen_diamond/widgets/edit_recommended_dialog1.dart';
import 'package:flutter/material.dart';

import '../models/api_models/delete_ladder_request.dart';
import '../models/ladder_list_model.dart';
import 'bottom_nav_bar.dart';

// ignore: must_be_immutable
class LadderTab extends StatefulWidget {
  LadderTab({
    super.key,
    required this.initiallyExpanded,
    required this.ladderlist,
    required this.ladderDataRequest,
  });

  final bool initiallyExpanded;
  List ladderlist;
  Function ladderDataRequest;

  @override
  State<LadderTab> createState() => _LadderTabState();
}

class _LadderTabState extends State<LadderTab> {
  late bool value1 = true;
  bool? tradingStatus;
  bool isError = false;

  void deleteLadder(int ladderId) async {
    try {
      final res = await ApiDataProvider().deleteLadder(DeleteLadderRequest(
        ladId: ladderId,
      ));
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => BottomNavigationbar(
          enableBackButton: false,
          enableMenuButton: true,
          switchIndex: 3,
          goToIndex: 4,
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

  void getLadderData() {
    if (mounted) {
      setState(() {
        widget.ladderlist.clear();
      });
    }
    ApiDataProvider().getLadder().then((res) {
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
                  initialPurchasePrice: j.ladInitialPurchasePrice ?? 0.0,
                  ladCostForAllStock: j.ladCostForAllStock ?? 0.0,
                  ladCostForNewStock: j.ladCostForNewStock ?? 0.0,
                  ladName: j.ladLadderName.toString(),
                  ladStockName: j.ladStockName.toString(),
                  stockBoughtAfterInitialPurchase:
                      j.ladStocksBoughtAfterInitalPurchase ?? 0.0,
                  ladderId: j.ladId ?? 0,
                  title: j.ladStockName.toString(),
                  status: j.ladStatus.toString() == "INACTIVE"
                      ? "Inactive Ladder"
                      : "Active Ladder",
                  subTitle: j.ladLadderName.toString(),
                  trailingcolor: Colors.green,
                  allocatedCash: j.ladAllowcatedCash ?? 0.0,
                  cashForladder: j.ladCash ?? 0.0,
                  currentPrice: j.ladInitialPurchasePrice ?? 0.0,
                  defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
                  iBq: j.ladInitialBuyQuantity ?? 0,
                  initialPurchaseCost: j.ladInitialPurchaseCost ?? 0.0,
                  maxPurchaseCost: j.ladMaxPurchaseCost ?? 0.0,
                  minimumPrice: j.ladMinimumPrice ?? 0.0,
                  targetPrice: j.ladTargetPrice ?? 0.0,
                  stepSize: j.ladStepSize ?? 0.0,
                  reinvestProfit: j.ladReinvestProfit ?? false,
                  isVisible: false,
                  marketOrder: j.ladMarketOrder ?? false,
                  tradePrice: j.ladInitialPurchasePrice ?? 0.0,
                  ladCashSpent: j.ladCashSpent ?? "",
                  ladCashSpentFrom: j.ladCashSpentFrom ?? "",
                ));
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
    final res = await ApiDataProvider().getLadder();
    if (res?.status == true && res?.data != null) {
      if (res!.data!.isEmpty) {
        if (mounted) {
          setState(() {
            isError = true;
          });
        }
        return;
      }
      widget.ladderlist.clear();
      for (var i in res.data!) {
        List<LadderListModel> ladderListData = [];
        if (i.ladderData != null) {
          for (var j in i.ladderData!) {
            ladderListData.add(LadderListModel(
              initialPurchasePrice: j.ladInitialPurchasePrice ?? 0.0,
              ladCostForAllStock: j.ladCostForAllStock ?? 0.0,
              ladCostForNewStock: j.ladCostForNewStock ?? 0.0,
              ladName: j.ladLadderName.toString(),
              ladStockName: j.ladStockName.toString(),
              stockBoughtAfterInitialPurchase:
                  j.ladStocksBoughtAfterInitalPurchase ?? 0.0,
              ladderId: j.ladId ?? 0,
              title: j.ladStockName.toString(),
              status: j.ladStatus.toString() == "INACTIVE"
                  ? "Inactive Ladder"
                  : "Active Ladder",
              subTitle: j.ladLadderName.toString(),
              trailingcolor: Colors.green,
              allocatedCash: j.ladAllowcatedCash ?? 0.0,
              cashForladder: j.ladCash ?? 0.0,
              currentPrice: j.ladInitialPurchasePrice ?? 0.0,
              defaultBuySellQty: j.ladDefaultBuySellQuantity ?? 0,
              iBq: j.ladInitialBuyQuantity ?? 0,
              initialPurchaseCost: j.ladInitialPurchaseCost ?? 0.0,
              maxPurchaseCost: j.ladMaxPurchaseCost ?? 0.0,
              minimumPrice: j.ladMinimumPrice ?? 0.0,
              targetPrice: j.ladTargetPrice ?? 0.0,
              stepSize: j.ladStepSize ?? 0.0,
              reinvestProfit: j.ladReinvestProfit ?? false,
              isVisible: false,
              marketOrder: j.ladMarketOrder ?? false,
              tradePrice: j.ladInitialPurchasePrice ?? 0.0,
              ladCashSpent: j.ladCashSpent ?? "",
              ladCashSpentFrom: j.ladCashSpentFrom ?? "",
            ));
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
    Future.delayed(Duration.zero).then((value) {
      setState(() {});
    });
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
                    Navigator.of(context).pop();
                    showDialog(
                      barrierDismissible: false,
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
                                      "Are you sure you want to edit the ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladStockName} ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName} ladder ?",
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return EditRecommendedDialog(
                                                    symSecurityId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                                        .ladStockName,
                                                    tE: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                                        .targetPrice
                                                        .toString(),
                                                    currentStockPrice:
                                                        "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).currentPrice}",
                                                    allocatedCash:
                                                        ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel)
                                                            .allocatedCash,
                                                    stockName: ((widget.ladderlist[index]["Data"] as List)[i]
                                                            as LadderListModel)
                                                        .ladStockName,
                                                    initialPurchasePrice:
                                                        ((widget.ladderlist[index]["Data"] as List)[i]
                                                                as LadderListModel)
                                                            .initialPurchasePrice
                                                            .toString(),
                                                    minimumPriceForUpdateLadder:
                                                        ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).minimumPrice,
                                                    updateLadder: true,
                                                    editLadder: true,
                                                    updateLadderList: updateLadderData,
                                                    ladStatus: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).status,
                                                    ladderId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladderId,
                                                    ladderName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName);
                                              },
                                            );
                                          },
                                          child: const Text(
                                            "Proceed",
                                            style:
                                                TextStyle(color: Colors.cyan),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text(
                                            "Cancel",
                                            style:
                                                TextStyle(color: Colors.white),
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
                const Divider(
                  thickness: 0.7,
                  color: Colors.white54,
                ),
                ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    showDialog(
                      barrierDismissible: false,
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
                                      "Are you sure you want to delete the ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladStockName} ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName} ladder ?",
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            deleteLadder(
                                              ((widget.ladderlist[index]["Data"]
                                                          as List)[i]
                                                      as LadderListModel)
                                                  .ladderId,
                                            );
                                          },
                                          child: const Text(
                                            "Delete ladder",
                                            style: TextStyle(color: Colors.red),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text(
                                            "Cancel",
                                            style:
                                                TextStyle(color: Colors.cyan),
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
                  leading: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  title: const Text(
                    "Delete ladder",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                )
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
        : ListView.separated(
            itemBuilder: (context, index) {
              bool modifyLadderDialogOpen = false;
              return Theme(
                data: ThemeData(unselectedWidgetColor: Colors.white),
                child: ExpansionTile(
                  initiallyExpanded: widget.initiallyExpanded,
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.ladderlist[index]["Title"].toString(),
                        style: const TextStyle(color: Colors.white),
                      ),
                      InkWell(
                        onTap: () {
                          setState(() {
                            if (widget.ladderlist[index]
                                    ["SelectedFilterOption"] ==
                                "both") {
                              widget.ladderlist[index]["SelectedFilterOption"] =
                                  "Active Ladder";
                            } else if (widget.ladderlist[index]
                                    ["SelectedFilterOption"] ==
                                "Active Ladder") {
                              widget.ladderlist[index]["SelectedFilterOption"] =
                                  "Inactive Ladder";
                            } else {
                              widget.ladderlist[index]["SelectedFilterOption"] =
                                  "both";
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
                                    : widget.ladderlist[index]
                                                ["SelectedFilterOption"] ==
                                            "Active Ladder"
                                        ? Colors.orange
                                        : Colors.blue,
                              ),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(20))),
                          child: Text(
                            widget.ladderlist[index]["SelectedFilterOption"] ==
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
                                  : widget.ladderlist[index]
                                              ["SelectedFilterOption"] ==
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
                      if (widget.ladderlist[index]["SelectedFilterOption"] ==
                              "both" ||
                          widget.ladderlist[index]["SelectedFilterOption"] ==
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
                                            as List)[i] as LadderListModel)
                                        .isVisible = !((widget.ladderlist[index]
                                                ["Data"] as List)[i]
                                            as LadderListModel)
                                        .isVisible;
                                  });
                                }
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.only(left: 20, right: 20),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Row(
                                            children: [
                                              Text(
                                                "${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).title} ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).subTitle}",
                                                style: const TextStyle(
                                                  fontSize: 20,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text(
                                                ((widget.ladderlist[index]
                                                                        ["Data"]
                                                                    as List)[i]
                                                                as LadderListModel)
                                                            .status ==
                                                        "Active Ladder"
                                                    ? "(A)"
                                                    : "(I)",
                                                style: TextStyle(
                                                  color: widget.ladderlist[
                                                                  index][
                                                              "SelectedFilterOption"] ==
                                                          "Active Ladder"
                                                      ? Colors.orange
                                                      : widget.ladderlist[index]
                                                                  [
                                                                  "SelectedFilterOption"] ==
                                                              "Inactive Ladder"
                                                          ? Colors.blue
                                                          : Colors.green,
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            "IBQ: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).iBq}",
                                            style: TextStyle(
                                              fontSize: 20,
                                              color: ((widget.ladderlist[index]
                                                          ["Data"] as List)[i]
                                                      as LadderListModel)
                                                  .trailingcolor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            "Target Price: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).targetPrice}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white70,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                        if (((widget.ladderlist[index]["Data"]
                                                        as List)[i]
                                                    as LadderListModel)
                                                .status ==
                                            "Active Ladder") ...[
                                          if (((widget.ladderlist[index]["Data"]
                                                          as List)[i]
                                                      as LadderListModel)
                                                  .reinvestProfit ==
                                              true)
                                            const Text(
                                              "(ReinvestProfit)",
                                              style: TextStyle(
                                                  color: Colors.blueAccent),
                                            )
                                          else if (((widget.ladderlist[index]
                                                          ["Data"] as List)[i]
                                                      as LadderListModel)
                                                  .reinvestProfit ==
                                              false)
                                            const Text(
                                              "(Does not ReinvestProfit)",
                                              style: TextStyle(
                                                  color: Colors.blueAccent),
                                            )
                                        ]
                                      ],
                                    ),
                                    Container(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        "Step Size: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).stepSize}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white70,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    // Container(
                                    //   alignment: Alignment.topLeft,
                                    //   child: Text(
                                    //     "Allocated Cash: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).allocatedCash}",
                                    //     style: const TextStyle(
                                    //       fontSize: 16,
                                    //       color: Colors.white70,
                                    //       fontWeight: FontWeight.normal,
                                    //     ),
                                    //   ),
                                    // ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            "Current Price: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).currentPrice.toStringAsFixed(2)}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white70,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          alignment: Alignment.topLeft,
                                          child: Text(
                                            "BuySellQty: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).defaultBuySellQty}",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white70,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Container(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        "Minimum Price: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).minimumPrice}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white70,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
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
                                    Container(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        "Cash Status: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCashSpent} amount spent from ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladCashSpentFrom}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.white70,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    if (((widget.ladderlist[index]["Data"]
                                            as List)[i] as LadderListModel)
                                        .isVisible)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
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
                                                ApiDataProvider()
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
                                              child: const Text("Modify"),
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
                                                                          await ApiDataProvider().updateLadder(UpdateLadderRequest(
                                                                              ladId: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladderId,
                                                                              ladStockName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladStockName,
                                                                              ladReinvestProfit: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).reinvestProfit,
                                                                              ladLadderName: ((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).ladName));
                                                                          await ApiDataProvider()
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
                                                                                  switchIndex: 3,
                                                                                  goToIndex: 4,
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
                                                  await ApiDataProvider()
                                                      .getPositionById(((widget
                                                                          .ladderlist[
                                                                      index]["Data"]
                                                                  as List)[i]
                                                              as LadderListModel)
                                                          .ladderId)
                                                      .then((response) {
                                                    String dialogMessage = response
                                                            .status!
                                                        ? "Are you sure you want to deactivate the ladder\nAll your stocks would be sold\n\n*Current Price: ${((widget.ladderlist[index]["Data"] as List)[i] as LadderListModel).currentPrice}"
                                                        : "Are you sure you want to deactivate the ladder ?";
                                                    showCustomAlertDialogFromHelper(
                                                        context, dialogMessage,
                                                        () async {
                                                      await ApiDataProvider()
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
                                                              switchIndex: 3,
                                                              goToIndex: 4,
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
                                  ],
                                ),
                              ),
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
              );
            },
            separatorBuilder: (context, index) => const Divider(
              color: Colors.white70,
            ),
            itemCount: widget.ladderlist.length,
          );
  }
}
