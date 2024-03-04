import 'dart:convert';

import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/screens/main_page.dart';
import 'package:dozen_diamond/createLadder/screens/createladder_step2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dozen_diamond/createLadder/models/requests/ladder_creation_stock_list_update_values_request.dart';
import 'package:dozen_diamond/createLadder/models/provider_models/stock_ladder_name_model.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_select_stock_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';

class CreateLadder4 extends StatefulWidget {
  final String? stockName;
  final String? ladStockName; // Declare the stockName parameter

  const CreateLadder4(this.stockName, this.ladStockName, {Key? key})
      : super(key: key);

  @override
  State<CreateLadder4> createState() => _CreateLadder4State();
}

class _CreateLadder4State extends State<CreateLadder4> {
  RestApiService restApiService = RestApiService();

  Future<void> _updateLadderValuesForCreationStock(
      bool themeValue,
      LadderCreationStockListUpdateValuesRequest
          ladderCreationStockListUpdateValuesRequest) async {
    print(json.encode(ladderCreationStockListUpdateValuesRequest.toJson()));
    await restApiService
        .updateLadderValuesForCreationStock(
            ladderCreationStockListUpdateValuesRequest)
        .then(
      (value) {
        if (value.status!) {
          successfullyUpdated(context, themeValue);
        } else {
          print("here is the reason ${value.msg}");
        }
      },
    );
  }

  Future<void> successfullyUpdated(
      BuildContext context, bool themeValue) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Consumer<CreateLadderSelectStockProvider>(
            builder: (context, value, child) {
              return AlertDialog(
                  backgroundColor: themeValue ? Colors.white : Colors.black,
                  title: Text("Updated Successfully"),
                  content: Text(
                      "You have successfully updated the values of a ladder"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        value.index++;
                        print("these is the index of the ${value.index}");
                        if (value.index <=
                            value.stockAndLadderList.length - 1) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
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
                                value.index,
                              ),
                            ),
                          );
                        } else {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => MainPage(
                                enableBackButton: false,
                                enableMenuButton: true,
                                updateIndex: () {},
                                goToIndex: 1,
                                initiallyExpanded: true,
                                selectedTicker: "Select ticker",
                              ),
                            ),
                          );
                        }
                      },
                      child: Text("OK"),
                    ),
                  ]);
            },
          );
        });
  }

  Future<void> readyForUpdatingTheLadder(bool themeValue, BuildContext context,
      StockLadderNameModel stockLadderNameModel) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Consumer<CreateLadderSelectStockProvider>(
            builder: (context, value, child) {
              return AlertDialog(
                backgroundColor: themeValue ? Colors.white : Colors.black,
                title: Text(
                  "Are you Sure?",
                  style: TextStyle(color: Colors.blue),
                ),
                content: Text(
                    "Do you want to make a ladder from the values you have saved"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () {
                      print(stockLadderNameModel.clpId);
                      _updateLadderValuesForCreationStock(
                        themeValue,
                        LadderCreationStockListUpdateValuesRequest(
                          clpId: stockLadderNameModel.clpId,
                          clpMinimumPrice: double.parse(
                              stockLadderNameModel.clpMinimumPrice ?? "0.0"),
                          clpTargetPrice: double.parse(
                              stockLadderNameModel.clpTargetPrice ?? "0.0"),
                          clpDefaultBuySellQuantity:
                              stockLadderNameModel.clpDefaultBuySellQuantity,
                          clpInitialBuyQuantity:
                              stockLadderNameModel.clpInitialBuyQuantity,
                          clpCashAllocated: double.parse(
                              stockLadderNameModel.clpCashAllocated ?? "0.0"),
                          clpStepSize: double.parse(
                              stockLadderNameModel.clpStepSize ?? "0.0"),
                        ),
                      );
                    },
                    child: Text("Yes"),
                  ),
                ],
              );
            },
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: AppBar().preferredSize.height * 1.2,
                  ),
                  Consumer<CreateLadderSelectStockProvider>(
                    builder: (context, value, child) {
                      print("Step4 Index is ${value.index}");
                      return value.stockAndLadderList.isEmpty
                          ? Center(child: CircularProgressIndicator())
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      Text(
                                        "For ${widget.stockName} Ladder ${widget.ladStockName} ",
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 20.0, bottom: 20.0),
                                        child: Text("Select Steps",
                                            style: TextStyle(fontSize: 18)),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(
                                            left: 30.0, right: 20.0),
                                        child: Consumer<ThemeProvider>(builder:
                                            (context, themeValue, child) {
                                          return Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("Step Size",
                                                      style: TextStyle(
                                                          fontSize: 16)),
                                                  SizedBox(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.30,
                                                    child: TextFormField(
                                                      initialValue: value
                                                          .stockAndLadderList[
                                                              value.index]
                                                          .clpStepSize,
                                                      decoration:
                                                          allocatedAmountFieldDecoration(
                                                              Icon(
                                                                Icons
                                                                    .currency_rupee_sharp,
                                                                color: themeValue
                                                                        .defaultTheme
                                                                    ? Colors
                                                                        .black
                                                                    : Colors
                                                                        .white,
                                                                size: 18,
                                                              ),
                                                              themeValue
                                                                  .defaultTheme),
                                                      keyboardType:
                                                          TextInputType.number,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text("Def. buy/sell Qty",
                                                      style: TextStyle(
                                                          fontSize: 16)),
                                                  SizedBox(
                                                    width:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.30,
                                                    child: TextFormField(
                                                      initialValue: value
                                                          .stockAndLadderList[
                                                              value.index]
                                                          .clpDefaultBuySellQuantity
                                                          .toString(),
                                                      decoration:
                                                          allocatedAmountFieldDecoration(
                                                              Icon(
                                                                Icons
                                                                    .storage_outlined,
                                                                color: themeValue
                                                                        .defaultTheme
                                                                    ? Colors
                                                                        .black
                                                                    : Colors
                                                                        .white,
                                                                size: 18,
                                                              ),
                                                              themeValue
                                                                  .defaultTheme),
                                                      keyboardType:
                                                          TextInputType.number,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Consumer<ThemeProvider>(
                                      builder: (context, themeValue, child) {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: Text("Back"),
                                        ),
                                        ElevatedButton(
                                            onPressed: () {
                                              readyForUpdatingTheLadder(
                                                  themeValue.defaultTheme,
                                                  context,
                                                  value.stockAndLadderList[
                                                      value.index]);
                                            },
                                            style: value.index ==
                                                    value.stockAndLadderList
                                                            .length -
                                                        1
                                                ? ButtonStyle(
                                                    backgroundColor:
                                                        MaterialStateProperty
                                                            .all<Color>(
                                                                Colors.red))
                                                : null,
                                            child: value.index ==
                                                    value.stockAndLadderList
                                                            .length -
                                                        1
                                                ? Text("Start trading")
                                                : Text(
                                                    "Select next ladder Parameters")),
                                      ],
                                    );
                                  }),
                                ),
                              ],
                            );
                    },
                  ),
                ],
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: () {},
              backButton: true,
            ),
          ],
        ),
      ),
    );
  }
}
