import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:dozen_diamond/createLadder/models/copy_ladder_request.dart';
import 'package:dozen_diamond/createLadder/models/ladder_details_request.dart';
import 'package:dozen_diamond/createLadder/models/ladder_model.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/global/functions/num_formatting.dart';
import './createladder_step2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../models/ladder_creation_stock_list_with_parameters.dart';
import '../models/stock_ladder_name_model.dart';
import '../services/rest_api_service.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../models/ladder_details_response.dart';

class CreateLadderSelectStock extends StatefulWidget {
  const CreateLadderSelectStock({super.key});

  @override
  State<CreateLadderSelectStock> createState() =>
      _CreateLadderSelectStockState();
}

class _CreateLadderSelectStockState extends State<CreateLadderSelectStock> {
  CreateLadderProvider? stateProvider;

  RestApiService restApiService = RestApiService();
  TextStyle normalHead = TextStyle(
    fontSize: 20,
  );
  List<Data>? stockNameAndLadder;
  LaddersDetail? ladderDetails;

  void initState() {
    super.initState();
    stateProvider ??= Provider.of<CreateLadderProvider>(context, listen: false);
    stateProvider!.index = 0;
    _getUserStockAndLadder();
    // _getLadderDetails();
  }

  void updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _getLadderDetails(
      LadderDetailsRequest ladderDetailsRequest) async {
    await RestApiService().getLadderDetails(ladderDetailsRequest).then((value) {
      print(
          "here is the value ${value.laddersDetail!.ladCashInitialAllocated}");
      if (value.status ?? false) {
        print("here is your ladder Details ${value.laddersDetail}");
        if (value.laddersDetail == null) {
          print("something is wrong");
        } else {
          ladderDetails = value.laddersDetail;
        }
      } else {
        print("Error in the getladderDetails api as ${value.msg}");
      }
    });
  }

  Future<void> _deleteUserStockFromCreationStockList(int? userClipID) async {
    await restApiService
        .deleteUserStockFromCreationStockList(userClipID)
        .then((value) {
      if (value!.status!) {
        Fluttertoast.showToast(
            msg: "Stock excluded from ladder creation process");
        _getUserStockAndLadder();
      } else {
        Fluttertoast.showToast(msg: "Error while deleting the stock");
      }
    });
  }

  Future<void> _getUserStockAndLadder() async {
    await restApiService.getUserStockAndLadderWithParameters().then((value) {
      if (value!.status!) {
        stockNameAndLadder = value.data;
        List<StockLadderNameModel> stocksLaddersList = [];
        if (value.data != null && value.data!.isNotEmpty) {
          stocksLaddersList = value.data!.map((stockAndLadderData) {
            List<LadderModel> ladders = [];
            if (stockAndLadderData.ladderName != null &&
                stockAndLadderData.ladderName!.isNotEmpty) {
              ladders = stockAndLadderData.ladderName!.map((ladderData) {
                return LadderModel(
                    ladId: ladderData.ladId,
                    ladderName: ladderData.ladLadderName,
                    ladderStatus: ladderData.ladStatus);
              }).toList();
            }

            return StockLadderNameModel(
                clpStockName: stockAndLadderData.clpStockName,
                stockLadders: ladders,
                ladId: stockAndLadderData.ladId,
                clpId: stockAndLadderData.clpId,
                clpStockId: stockAndLadderData.clpStockId,
                isLadderCreated: stockAndLadderData.isLadderCreated,
                clpTargetPrice: TextEditingController(
                    text: amountStringSplittedFormatted(
                        stockAndLadderData.clpTargetPrice)),
                clpMinimumPrice: TextEditingController(
                    text: amountStringSplittedFormatted(
                        stockAndLadderData.clpMinimumPrice)),
                clpInitialPurchasePrice: TextEditingController(
                    text: amountStringSplittedFormatted(
                        stockAndLadderData.clpInitialPurchasePrice)),
                clpDefaultBuySellQuantity: TextEditingController(
                    text: intToUnits(
                        stockAndLadderData.clpDefaultBuySellQuantity!)),
                clpInitialBuyQuantity: TextEditingController(
                    text: intToUnits(
                        stockAndLadderData.clpInitialBuyQuantity ?? 0)),
                clpCashAllocated: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpCashAllocated),
                ),
                clpStepSize: TextEditingController(
                  text: amountStringSplittedFormatted(
                      stockAndLadderData.clpStepSize),
                ),
                targetPriceMultiplier: TextEditingController(
                  text: "2.00",
                ),
                symSecurityCode: stockAndLadderData.symSecurityCode);
          }).toList();

          stateProvider!.addListOfStocksAndLadders(stocksLaddersList);
          stateProvider!.listenLtpOfStock(context);
        } else {
          // navigateToSearchPage(context);
          Navigator.pop(context);
        }

        // updateState();
      } else {
        print("Error: ${value.msg}");
      }
    });
  }

  Future<void> _copyLadderParameter(CopyLadderRequest copyLadderRequest) async {
    await restApiService.copyLadderParameters(copyLadderRequest).then((value) {
      if (value.status!) {
        print("Success in updating the ladder parameters");
        _getUserStockAndLadder();
      } else {
        print("error in copy Ladder Parameters ${value.msg}");
      }
    });
  }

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
              // "Current Price: ${numToCurrency(double.parse(ladderDetails.ladInitialPurchasePrice ?? "0"))}, real ${Provider.of<CreateLadderProvider>(context, listen: true).subscribedStockPrice}",
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Target Price: "),
              Text(
                  "${numToCurrency(double.parse(ladderDetails.ladTargetPrice ?? "0"))}"),
              // TextFormField(
              //   initialValue: '200',
              //   decoration: allocatedAmountFieldDecoration(
              //       Icon(Icons.currency_rupee_sharp,
              //           size: 18,
              //           color: themeValue ? Colors.black : Colors.white),
              //       themeValue),
              //   keyboardType: TextInputType.number,
              //   enabled: false,
              // ),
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

    await _getLadderDetails(ladderDetailsRequest);
    return showDialog(
      context: context,
      builder: (context) {
        return Consumer<ThemeProvider>(builder: (context, themeValue, child) {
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
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                Text("Review Ladder"),
              ],
            ),
            content:
                listWidget(context, themeValue.defaultTheme, ladderDetails!),
          );
        });
      },
    );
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
    // if (stockLadderProvData.stockLadders!.length > 0) {
    //   stockLadderProvData.stockLadders?[0].copyCheckbox = true;
    // }

    return Container(
      margin: EdgeInsets.only(top: 7, bottom: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          // Specify the border color
          color: Colors.white,
          width: 2.0, // Specify the border width
        ),
        // color: Colors.purple,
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
                child: TextField(
                  controller: stockLadderProvData.clpInitialPurchasePrice,
                  style: normalHead,
                  decoration: InputDecoration(border: InputBorder.none),
                  // overflow: TextOverflow.ellipsis,
                ),
              ),
              // SizedBox(
              //   width: 150,
              // ),
              Expanded(
                child: IconButton(
                  onPressed: () async {
                    await _deleteUserStockFromCreationStockList(
                        stockLadderProvData.clpId);

                    // After the deletion is complete, check if the list is empty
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
                                displayDialog(
                                  context,
                                  LadderDetailsRequest(
                                      ladId: stockLadderProvData
                                          .stockLadders?[i].ladId),
                                  stockLadderProvData.symSecurityCode,
                                );
                                // Navigator.of(context).push(MaterialPageRoute(
                                //     builder: (context) => DisplayDialog()));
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:
            // Expanded(
            //   child:
            Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: AppBar().preferredSize.height * 1.2,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Text(
                    "Build Ladders for",
                    style: normalHead,
                    textAlign: TextAlign.start,
                  ),
                ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Expanded(
                        // child:
                        Consumer<CreateLadderProvider>(
                          builder: (context, value, child) {
                            // value.index = 0;
                            if (value.stockAndLadderList.isEmpty) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Center(child: CircularProgressIndicator()),
                                ],
                              );
                            }
                            return Container(
                              margin: EdgeInsets.all(18),
                              child: Column(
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
                        // stockNameAndLadder == null
                        //     ? CircularProgressIndicator()
                        //     : Container(
                        //         margin: EdgeInsets.all(18),
                        //         child: Column(
                        //           children: [
                        //             for (int k = value.index; k <= 10; k++)
                        //               for (int j = value.index;
                        //                   j < stockNameAndLadder!.length;
                        //                   j++)
                        //                 stockAndLadderBuilder(j)
                        //           ],
                        //         )),

                        // ),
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
                            // if (value.stockAndLadderList[value.index].ladId !=
                            //     null) {

                            //   // _getLadderDetails(LadderDetailsRequest(
                            //   //     ladId: value
                            //   //         .stockAndLadderList[value.index].ladId));
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpTargetPrice =
                            //   //     ladderDetails?.ladTargetPrice ?? "0.0";
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpInitialPurchasePrice =
                            //   //     ladderDetails?.ladInitialPurchasePrice;
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpMinimumPrice =
                            //   //     ladderDetails?.ladMinimumPrice;
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpCashAllocated =
                            //   //     ladderDetails?.ladCashInitialAllocated;
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpInitialBuyQuantity =
                            //   //     ladderDetails?.ladDefaultBuySellQuantity;
                            //   // value.stockAndLadderList[value.index]
                            //   //     .clpStepSize = ladderDetails?.ladStepSize;
                            //   // value.stockAndLadderList[value.index]
                            //   //         .clpDefaultBuySellQuantity =
                            //   //     ladderDetails?.ladDefaultBuySellQuantity;
                            // } else {
                            //   print("the else statement is executing now");
                            //   _resetCreationStockList();
                            //   _getUserStockAndLadder();
                            // }
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => CreateLadder2(
                                    value.stockAndLadderList[value.index].clpId,
                                    value.stockAndLadderList[value.index]
                                        .clpStockName,
                                    value.stockAndLadderList[value.index]
                                                .stockLadders?.isNotEmpty ??
                                            false
                                        ? value.stockAndLadderList[value.index]
                                                .stockLadders![0].ladderName ??
                                            ""
                                        : "",
                                    0)));
                          },
                          child: Text(
                              "Select ${value.stockAndLadderList[value.index].clpStockName} Parameters"),
                        ),
                      );
                    },
                  ),
                )
                //   child:
                // ),
              ],
            ),
            CustomHomePageAppBar(
              leadingAction: () {},
              backButton: true,
              // reset: true,
            ),
          ],
        ),
      ),
      // ),
    );
  }
}
