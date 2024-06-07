import 'dart:ui';

import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:dozen_diamond/createLadder/models/ladder_details_request.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/global/services/num_formatting.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/widgets/error_dialog.dart';
import './createladder_step2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../models/stock_ladder_name_model.dart';
import '../services/rest_api_service.dart';
import '../models/ladder_details_response.dart';

class CreateLadderSelectStock extends StatefulWidget {
  const CreateLadderSelectStock({super.key});

  @override
  State<CreateLadderSelectStock> createState() =>
      _CreateLadderSelectStockState();
}

class _CreateLadderSelectStockState extends State<CreateLadderSelectStock> {
  CreateLadderProvider? stateProvider;
  ApiStateProvider? _apiStateProvider;
  RestApiService restApiService = RestApiService();
  bool isListReorderable = false;
  TextStyle normalHead = TextStyle(
    fontSize: 16,
  );
  bool _isBtnClicked = false;

  LaddersDetail? ladderDetails;

  void initState() {
    super.initState();
    stateProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    stateProvider!.index = 0;
  }

  Future<void> callInitialApi() async {
    try {
      bool stockListEmpty = await stateProvider!.getUserStockAndLadder();
      if (stockListEmpty) {
        Navigator.pop(context);
      }
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    }
  }

  void updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _getLadderDetails(
      LadderDetailsRequest ladderDetailsRequest) async {
    try {
      LadderDetailsResponse? value =
          await RestApiService().getLadderDetails(ladderDetailsRequest);
      ladderDetails = value.laddersDetail;
    } on HttpApiException catch (err) {
      restApiErrorDialog(context,
          error: err,
          action: () => _getLadderDetails(ladderDetailsRequest),
          apiState: _apiStateProvider!);
    }
  }

  Future<void> _deleteUserStockFromCreationStockList(int? userClipID) async {
    restApiService
        .deleteUserStockFromCreationStockList(userClipID)
        .then((value) {
      Fluttertoast.showToast(
          msg: "Stock excluded from ladder creation process");
      callInitialApi();
    }).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: () => _deleteUserStockFromCreationStockList(userClipID),
        apiState: _apiStateProvider!,
      );
    });
  }

  // Future<void> _copyLadderParameter(CopyLadderRequest copyLadderRequest) async {
  //   await restApiService.copyLadderParameters(copyLadderRequest).then((value) {
  //     if (value.status!) {
  //       print("Success in updating the ladder parameters");
  //       _getUserStockAndLadder();
  //     } else {
  //       print("error in copy Ladder Parameters ${value.msg}");
  //     }
  //   });
  // }

  Widget listWidget(
      BuildContext context, bool themeValue, LaddersDetail ladderDetails) {
    return SizedBox(
      child: Container(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("${ladderDetails.ladStockName} - ${ladderDetails.ladLadderName}",
              style: TextStyle(fontSize: 16)),
          Text(
              "Current Price: ${numToCurrency(double.parse(ladderDetails.ladInitialPurchasePrice ?? "0"))}",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Target Price: "),
              Text(
                  "${numToCurrency(double.parse(ladderDetails.ladTargetPrice ?? "0"))}"),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Minimum Price:"),
              Text(
                  "${numToCurrency(double.parse(ladderDetails.ladMinimumPrice ?? "0"))}"),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Cash Allocated:"),
              Text(
                  "${numToCurrency(double.parse(ladderDetails.ladCashInitialAllocated ?? "0"))}")
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Initial Buy Quantity:"),
              Text("${numToComma(ladderDetails.ladInitialBuyQuantity)}"),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Step Size: "),
              Text(
                  "${numToCurrency(double.parse(ladderDetails.ladStepSize ?? "0"))}"),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Default Buy/Sell Quantity:"),
              Text(" ${numToComma(ladderDetails.ladDefaultBuySellQuantity)}"),
            ],
          ),
        ],
      )),
    );
  }

  Future<void> displayDialog(BuildContext context,
      LadderDetailsRequest ladderDetailsRequest, int? stockId) async {
    stateProvider!.updateStockSubscribedId = stockId;

    _getLadderDetails(ladderDetailsRequest)
        .then((value) => showDialog(
              context: context,
              builder: (context) {
                return Consumer<ThemeProvider>(
                    builder: (context, themeValue, child) {
                  return AlertDialog(
                    backgroundColor: Color(0XFF121212),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.white),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    titlePadding: EdgeInsets.only(top: 0.5),
                    title: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _isBtnClicked = false;
                          },
                          icon: Icon(Icons.arrow_back),
                        ),
                        Text("Review Ladder"),
                      ],
                    ),
                    content: listWidget(
                        context, themeValue.defaultTheme, ladderDetails!),
                  );
                });
              },
            ))
        .catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: () => displayDialog(context, ladderDetailsRequest, stockId),
        apiState: _apiStateProvider!,
      );
    });
  }

//these function navigates to the SearchPage, it is used and called when there are no StockAndLadderList data available.
  void navigateToSearchPage(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) {
        return SearchPage(
          updateIndex: () {},
          refreshProviderState: true,
        );
      },
    ));
  }

  Widget stockAndLadderBuilder(
      List<StockLadderNameModel> listofData,
      StockLadderNameModel stockLadderProvData,
      int valueIndex,
      int stockListIndex) {
    return Container(
      key: Key("$stockListIndex"),
      margin: EdgeInsets.only(top: 7, bottom: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white,
          width: 2.0, // Specify the border width
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 20,
              ),
              Expanded(
                flex: 3,
                child: Text(
                  stockLadderProvData.clpStockName ?? "Stock name NA",
                  style: normalHead,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  stockLadderProvData.clpInitialPurchasePrice!.text,
                  style: normalHead,
                ),
              ),
              Expanded(
                child: IconButton(
                  onPressed: () async {
                    await _deleteUserStockFromCreationStockList(
                        stockLadderProvData.clpId);
                  },
                  icon: Icon(
                    Icons.remove_circle_outline,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(left: 10),
            child:
                Consumer<ThemeProvider>(builder: (context, themeValue, child) {
              return Column(
                children: [
                  for (int i = 0;
                      i < stockLadderProvData.stockLadders!.length;
                      i++)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          " ${stockLadderProvData.clpStockName} ${stockLadderProvData.stockLadders?[i].ladderName} - ${stockLadderProvData.stockLadders?[i].ladderStatus}",
                          style: TextStyle(fontSize: 15),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                if (!_isBtnClicked) {
                                  displayDialog(
                                    context,
                                    LadderDetailsRequest(
                                        ladId: stockLadderProvData
                                            .stockLadders?[i].ladId),
                                    stockLadderProvData.symSecurityCode,
                                  );
                                  _isBtnClicked = true;
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(0, 0),
                                fixedSize: Size(70, 20),
                              ),
                              child: Text("Review",
                                  style: TextStyle(fontSize: 12)),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            // Text('      Copy ladder parameters'),
                            // Checkbox(
                            //   shape: CircleBorder(),
                            //   side: MaterialStateBorderSide.resolveWith(
                            //     (states) => BorderSide(
                            //         width: 2.0,
                            //         color: themeValue.defaultTheme
                            //             ? Colors.black54
                            //             : Colors.grey),
                            //   ),
                            //   value: stockLadderProvData
                            //           .stockLadders?[i].copyCheckbox ??
                            //       false,
                            //   onChanged: (bool? value) {
                            //     print(
                            //         "these is the value in the onChanged Parameter $value");
                            //     // Update the state variable when the checkbox is changed
                            //     for (int j = 0;
                            //         j <
                            //             stockLadderProvData
                            //                 .stockLadders!.length;
                            //         j++) {
                            //       if (i == j) {
                            //         valueIndex = stockListIndex;

                            //         stockLadderProvData
                            //             .stockLadders?[i].copyCheckbox = value;

                            //         if (stockLadderProvData
                            //                 .stockLadders?[i].copyCheckbox ??
                            //             false) {
                            //           _copyLadderParameter(CopyLadderRequest(
                            //               clpId: stockLadderProvData.clpId,
                            //               ladId: stockLadderProvData
                            //                   .stockLadders?[i].ladId));
                            //         } else {
                            //           _copyLadderParameter(CopyLadderRequest(
                            //               clpId: stockLadderProvData.clpId,
                            //               ladId: null));
                            //         }
                            //         _getUserStockAndLadder();
                            //       } else {
                            //         stockLadderProvData
                            //             .stockLadders?[j].copyCheckbox = false;
                            //       }
                            //     }
                            //     setState(() {});
                            //   },
                            // ),
                          ],
                        ),
                      ],
                    ),
                ],
              );
            }),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  Widget itemIsBeingDraggedStyle(
      Widget child, int index, Animation<double> animation) {
    return Material(
      color: Color(0xFF0099CC).withOpacity(0.25),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 7),
        color: Colors.transparent,
        child: child,
      ),
      elevation: 0, // Elevation for shadow effect
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: AppBar().preferredSize.height * 1.2,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Text(
                    "Build Ladder",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    // textAlign: TextAlign.start,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Select sequence for building ladder",
                        style: TextStyle(fontSize: 16),
                        // textAlign: TextAlign.start,
                      ),
                    ),
                    Checkbox(
                        value: isListReorderable,
                        // activeColor: Colors.white,
                        fillColor: MaterialStateProperty.resolveWith((states) {
                          if (states.contains(MaterialState.selected)) {
                            return Color(0xFF0099CC); // Color when selected
                          }
                          return Color(0xFF0099CC);
                        }),
                        onChanged: (isReorderable) {
                          isListReorderable = isReorderable ?? true;
                          updateState();
                        }),
                  ],
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: Consumer<CreateLadderProvider>(
                    builder: (context, value, child) {
                      if (value.stockAndLadderList.isEmpty) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(child: CircularProgressIndicator()),
                          ],
                        );
                      }
                      return isListReorderable
                          ? Container(
                              height: MediaQuery.of(context).size.height * 0.6,
                              margin: EdgeInsets.all(18),
                              child: ReorderableListView(
                                onReorder: value.reorderStocksInList,
                                proxyDecorator: itemIsBeingDraggedStyle,
                                children: [
                                  for (int stockListIndex = 0;
                                      stockListIndex <
                                          value.stockAndLadderList.length;
                                      stockListIndex++)
                                    stockAndLadderBuilder(
                                        value.stockAndLadderList,
                                        value
                                            .stockAndLadderList[stockListIndex],
                                        value.index,
                                        stockListIndex),
                                ],
                              ),
                            )
                          : Container(
                              height: MediaQuery.of(context).size.height * 0.6,
                              margin: EdgeInsets.all(18),
                              child: ListView(
                                children: [
                                  for (int stockListIndex = 0;
                                      stockListIndex <
                                          value.stockAndLadderList.length;
                                      stockListIndex++)
                                    stockAndLadderBuilder(
                                        value.stockAndLadderList,
                                        value
                                            .stockAndLadderList[stockListIndex],
                                        value.index,
                                        stockListIndex),
                                ],
                              ),
                            );
                    },
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.1,
                  child: Consumer<CreateLadderProvider>(
                    builder: (context, value, child) {
                      if (value.stockAndLadderList.isEmpty) {
                        return Center(child: Container());
                      }
                      return Center(
                        child: ElevatedButton(
                          onPressed: () {
                            if (!_isBtnClicked) {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => CreateLadder2(
                                      value.stockAndLadderList[value.index]
                                          .clpId,
                                      value.stockAndLadderList[value.index]
                                          .clpStockName,
                                      value.stockAndLadderList[value.index]
                                                  .stockLadders?.isNotEmpty ??
                                              false
                                          ? value
                                                  .stockAndLadderList[
                                                      value.index]
                                                  .stockLadders![0]
                                                  .ladderName ??
                                              ""
                                          : "",
                                      0)));
                            }
                          },
                          child: Text(
                              "Select ${value.stockAndLadderList[value.index].clpStockName} Parameters"),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
            CustomHomeAppBarWithProvider(backButton: true),
            Center(
              child: Container(
                width: screenWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: AppBar().preferredSize.height * 1.2,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                      child: Text(
                        "Build Ladder",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                        // textAlign: TextAlign.start,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        "Select sequence for building ladder",
                        style: TextStyle(fontSize: 16),
                        // textAlign: TextAlign.start,
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height * 0.65,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Consumer<CreateLadderProvider>(
                              builder: (context, value, child) {
                                if (value.stockAndLadderList.isEmpty) {
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                          child: CircularProgressIndicator()),
                                    ],
                                  );
                                }
                                return Container(
                                  height:
                                      MediaQuery.of(context).size.height * 0.75,
                                  margin: EdgeInsets.all(18),
                                  child: ReorderableListView(
                                    onReorder: value.reorderStocksInList,
                                    proxyDecorator: itemIsBeingDraggedStyle,
                                    children: [
                                      for (int stockListIndex = 0;
                                          stockListIndex <
                                              value.stockAndLadderList.length;
                                          stockListIndex++)
                                        stockAndLadderBuilder(
                                            value.stockAndLadderList,
                                            value.stockAndLadderList[
                                                stockListIndex],
                                            value.index,
                                            stockListIndex),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height * 0.1,
                      child: Consumer<CreateLadderProvider>(
                        builder: (context, value, child) {
                          if (value.stockAndLadderList.isEmpty) {
                            return Center(child: Container());
                          }
                          return Center(
                            child: ElevatedButton(
                              onPressed: () {
                                if (!_isBtnClicked) {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => CreateLadder2(
                                          value.stockAndLadderList[value.index]
                                              .clpId,
                                          value.stockAndLadderList[value.index]
                                              .clpStockName,
                                          value
                                                      .stockAndLadderList[
                                                          value.index]
                                                      .stockLadders
                                                      ?.isNotEmpty ??
                                                  false
                                              ? value
                                                      .stockAndLadderList[
                                                          value.index]
                                                      .stockLadders![0]
                                                      .ladderName ??
                                                  ""
                                              : "",
                                          0)));
                                }
                              },
                              child: Text(
                                  "Select ${value.stockAndLadderList[value.index].clpStockName} Parameters"),
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
            CustomHomeAppBarWithProvider(
                backButton: true,
                widthOfWidget:
                    screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                )
          ],
        ),
      ),
      // ),
    );
  }
}
