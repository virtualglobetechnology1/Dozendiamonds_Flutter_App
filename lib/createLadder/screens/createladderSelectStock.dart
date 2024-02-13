import 'package:dozen_diamond/createLadder/models/ladder_model.dart';

import '../../createLadder/screens/createladder_step2.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../createLadder/models/stock_ladder_name_model.dart';
import '../models/get_user_stock_and_ladder_response.dart';
import '../services/create_ladder_rest_api_service.dart';
import '../../createLadder/stateManagement/create_ladder_select_stock_provider.dart';

class CreateLadderSelectStock extends StatefulWidget {
  const CreateLadderSelectStock({super.key});

  @override
  State<CreateLadderSelectStock> createState() =>
      _CreateLadderSelectStockState();
}

class _CreateLadderSelectStockState extends State<CreateLadderSelectStock> {
  CreateLadderSelectStockProvider? stateProvider;
  CreateLadderRestApiService restApiService = CreateLadderRestApiService();
  TextStyle normalHead = TextStyle(
    fontSize: 20,
  );
  List<Data>? stockNameAndLadder;

  void initState() {
    super.initState();
    stateProvider ??=
        Provider.of<CreateLadderSelectStockProvider>(context, listen: false);
    _getUserStockAndLadder();
  }

  void updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _getUserStockAndLadder() async {
    await restApiService.getUserStockAndLadder().then((value) {
      if (value!.status!) {
        stockNameAndLadder = value.data!;
        List<StockLadderNameModel> stocksLaddersList = [];
        if (value.data != null && value.data!.isNotEmpty) {
          for (int i = 0; i < 10; i++) {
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
                  stockLadders: ladders,
                  stockName: stockAndLadderData.stockName);
            }).toList();
          }
        }

        stateProvider!.addListOfStocksAndLadders(stocksLaddersList);
        updateState();
      } else {
        print("Error: ${value.message}");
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
                  stockLadderProvData.stockName ?? "Stock name NA",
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
                    Fluttertoast.showToast(msg: "These feature is locked");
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
                  Text(
                      " ${stockLadderProvData.stockName} ${stockLadderProvData.stockLadders?[i].ladderName} - ${stockLadderProvData.stockLadders?[i].ladderStatus}",
                      style: TextStyle(fontSize: 15)),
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
    print("mattar");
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
                        Consumer<CreateLadderSelectStockProvider>(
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
                  child: Consumer<CreateLadderSelectStockProvider>(
                    builder: (context, value, child) {
                      if (value.stockAndLadderList.isEmpty) {
                        return Center(child: CircularProgressIndicator());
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
            ),
          ],
        ),
      ),
      // ),
    );
  }
}
