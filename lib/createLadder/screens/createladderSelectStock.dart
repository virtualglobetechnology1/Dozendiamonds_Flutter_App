import 'package:dozen_diamond/createLadder/models/ladder_model.dart';

import '../stateManagement/create_ladder_provider.dart';
import './createladder_step2.dart';
import 'package:flutter/material.dart';
// import 'package:dozen_diamond/models/api_models/get_user_stock_and_ladder_response.dart';
// import 'package:dozen_diamond/models/api_models/get_user_stock_and_ladder_response.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../models/ladder_creation_stock_list_with_parameters.dart';
import '../models/provider_models/stock_ladder_name_model.dart';
import '../services/rest_api_service.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';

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
  List<bool> copychoose = List.filled(10, false);

  void initState() {
    super.initState();
    stateProvider ??= Provider.of<CreateLadderProvider>(context, listen: false);

    _getUserStockAndLadder();
  }

  void updateState() {
    if (mounted) {
      setState(() {});
    }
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
                    ladderName: ladderData.ladLadderName,
                    ladderStatus: ladderData.ladStatus);
              }).toList();
            }
            return StockLadderNameModel(
                clpStockName: stockAndLadderData.clpStockName,
                stockLadders: ladders,
                clpId: stockAndLadderData.clpId,
                clpStockId: stockAndLadderData.clpStockId,
                isLadderCreated: stockAndLadderData.isLadderCreated,
                clpTargetPrice: stockAndLadderData.clpTargetPrice,
                clpMinimumPrice: stockAndLadderData.clpMinimumPrice,
                clpInitialPurchasePrice:
                    stockAndLadderData.clpInitialPurchasePrice,
                clpDefaultBuySellQuantity:
                    stockAndLadderData.clpDefaultBuySellQuantity,
                clpInitialBuyQuantity: stockAndLadderData.clpInitialBuyQuantity,
                clpCashAllocated: stockAndLadderData.clpCashAllocated,
                clpStepSize: stockAndLadderData.clpStepSize,
                symSecurityCode: stockAndLadderData.symSecurityCode);
          }).toList();
        }

        stateProvider!.addListOfStocksAndLadders(stocksLaddersList);
        stateProvider!.listenLtpOfStock();
        // updateState();
      } else {
        print("Error: ${value.msg}");
      }
    });
  }

  Widget stockAndLadderBuilder(StockLadderNameModel stockLadderProvData) {
    return Container(
      margin: EdgeInsets.only(top: 7, bottom: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.white, // Specify the border color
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
                flex: 2,
                child: Text(
                  stockLadderProvData.clpStockName ?? "Stock name NA",
                  style: normalHead,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Text(
                  stockLadderProvData.clpInitialPurchasePrice ?? "0.00",
                  style: normalHead,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              // SizedBox(
              //   width: 150,
              // ),
              Expanded(
                child: IconButton(
                  onPressed: () {
                    _deleteUserStockFromCreationStockList(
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
            margin: EdgeInsets.only(left: 60),
            child: Column(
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
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(0, 0),
                              fixedSize: Size(70, 20),
                            ),
                            child:
                                Text("Review", style: TextStyle(fontSize: 12)),
                          ),
                          Checkbox(
                              value: copychoose[i],
                              onChanged: (bool? value) {
                                // Update the state variable when the checkbox is changed
                                if (copychoose[i]) {
                                  setState(() {
                                    copychoose[i] = false;
                                  });
                                } else {
                                  setState(() {
                                    for (int j = 0;
                                        j <
                                            stockLadderProvData
                                                .stockLadders!.length;
                                        j++) {
                                      copychoose[j] = false;
                                    }
                                    copychoose[i] = true;
                                  });
                                }
                              }),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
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
                            value.index = 0;
                            print("the value of k ${value.k}");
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
                                  children: value.stockAndLadderList
                                      .map((e) => stockAndLadderBuilder(e))
                                      .toList(),
                                ));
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
              backWarning: true,
              // reset: true,
            ),
          ],
        ),
      ),
      // ),
    );
  }
}
