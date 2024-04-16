import 'dart:convert';

import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/screens/main_page.dart';
import 'package:dozen_diamond/createLadder/constants/terms_info_contant.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_stock_list_update_values_request.dart';
import 'package:dozen_diamond/createLadder/screens/createladder_step2.dart';
import 'package:dozen_diamond/createLadder/widgets/info_icon_display.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dozen_diamond/createLadder/models/stock_ladder_name_model.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import '../../AB_ladder/widgets/edit_recommended_dialog1.dart';
import '../../DD_Navigation/widgets/bottom_nav_bar.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../global/functions/num_formatting.dart';
import '../models/ladder_creation_stock_list_update_values_request.dart';
import '../stateManagement/create_ladder_provider.dart';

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
  TermsInfoConstant termsInfoConstant = TermsInfoConstant();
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
          return Consumer<CreateLadderProvider>(
            builder: (context, value, child) {
              // return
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

  Future<void> readyForUpdatingTheLadder(
    bool themeValue,
    BuildContext context,
    StockLadderNameModel stockLadderNameModel,
    CreateLadderProvider providerValue,
  ) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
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
                onPressed: () {},
                child: Text("Yes"),
              ),
            ],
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
                  Consumer<CreateLadderProvider>(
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
                                        "For ${widget.stockName}",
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
                                                  Expanded(
                                                    flex: 2,
                                                    child: Row(
                                                      children: [
                                                        Text("Step Size",
                                                            style: TextStyle(
                                                                fontSize: 16)),
                                                        InfoIconDisplay()
                                                            .infoIconDisplay(
                                                                context,
                                                                termsInfoConstant
                                                                    .titleStepSize,
                                                                termsInfoConstant
                                                                    .messageStepSize)
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 30,
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: TextFormField(
                                                      controller: value
                                                          .stepSizeController,
                                                      onTap: () {
                                                        List<String>
                                                            splittedValues =
                                                            doublValueSplitterBydot(value
                                                                .currentStockParameters
                                                                .clpStepSize!
                                                                .text);
                                                        value.updateStepSize(
                                                          splittedValues[0],
                                                          splittedValues[1],
                                                          value
                                                              .currentStockParameters
                                                              .clpStepSize!
                                                              .text
                                                              .length,
                                                        );
                                                      },
                                                      onChanged:
                                                          (inputStepSize) {
                                                        List<String>
                                                            splittedValues =
                                                            doublValueSplitterBydot(
                                                                inputStepSize);
                                                        value.updateStepSize(
                                                          splittedValues[0],
                                                          splittedValues[1],
                                                          value
                                                              .stepSizeController
                                                              .selection
                                                              .baseOffset,
                                                        );
                                                      },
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
                                              if (value
                                                      .stepSizeWarning.length !=
                                                  0)
                                                Container(
                                                  margin: EdgeInsets.symmetric(
                                                      vertical: 5),
                                                  child: Text(
                                                    value.stepSizeWarning,
                                                    style: TextStyle(
                                                        color: Colors.yellow),
                                                  ),
                                                ),
                                              SizedBox(height: 10),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      Text("Def. buy/sell Qty",
                                                          style: TextStyle(
                                                              fontSize: 16)),
                                                      InfoIconDisplay().infoIconDisplay(
                                                          context,
                                                          termsInfoConstant
                                                              .titleDefaultBuySellQty,
                                                          termsInfoConstant
                                                              .messageDefaultBuySellQty)
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    width: 30,
                                                  ),
                                                  Expanded(
                                                    flex: 3,
                                                    child: TextFormField(
                                                      controller: value
                                                          .buySellQtyController,
                                                      onChanged:
                                                          (inputBuySellQty) {
                                                        value.updateBuySellQty(
                                                          inputBuySellQty
                                                              .replaceAll(
                                                                  ',', ''),
                                                          value
                                                              .buySellQtyController
                                                              .selection
                                                              .baseOffset,
                                                        );
                                                      },
                                                      decoration:
                                                          allocatedAmountFieldDecoration(
                                                              null,
                                                              themeValue
                                                                  .defaultTheme),
                                                      keyboardType:
                                                          TextInputType.number,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (value.buySellQtyWarning
                                                      .length !=
                                                  0)
                                                Container(
                                                  margin: EdgeInsets.symmetric(
                                                      vertical: 5),
                                                  child: Text(
                                                    value.buySellQtyWarning,
                                                    style: TextStyle(
                                                        color: Colors.yellow),
                                                  ),
                                                )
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
                                    return Consumer<CreateLadderProvider>(
                                        builder: (ctx, value, chil) {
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
                                                // readyForUpdatingTheLadder(
                                                //   themeValue.defaultTheme,
                                                //   context,
                                                //   value.stockAndLadderList[
                                                //       value.index],
                                                //   value,
                                                // );

                                                showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return EditRecommendedDialog(
                                                      symSecurityId: value
                                                          .stockSymSecurityId,
                                                      stockName: value
                                                          .stockSymSecurityId,
                                                      tE: value.targetPrice
                                                          .toString(),
                                                      initialPurchasePrice:
                                                          value.initialBuyPrice
                                                              .toString(),
                                                      currentStockPrice: value
                                                          .initialBuyPrice
                                                          .toString(),
                                                      allocatedCash:
                                                          double.parse(value
                                                              .cashAllocated
                                                              .toString()),
                                                      isMarketOrder: true,
                                                      minimumPriceForUpdateLadder:
                                                          value.minimumPrice,
                                                      updateLadder: true,
                                                      editLadder: false,
                                                      newLadder: true,
                                                      symSecurityCode: value
                                                          .currentStockParameters
                                                          .symSecurityCode,
                                                      stepSize: value.stepSize,
                                                    );
                                                  },
                                                ).then((dialogBoxResponse) {
                                                  if (dialogBoxResponse ==
                                                      "ladderCreated") {
                                                    if (value.index ==
                                                        value.stockAndLadderList
                                                                .length -
                                                            1) {
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      Navigator.of(context)
                                                          .pushReplacement(
                                                              MaterialPageRoute(
                                                        builder: (context) =>
                                                            BottomNavigationbar(
                                                          enableBackButton:
                                                              false,
                                                          enableMenuButton:
                                                              true,
                                                          switchIndex: 2,
                                                          goToIndex: 1,
                                                        ),
                                                      ));
                                                    } else {
                                                      value.index =
                                                          value.index + 1;
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      Navigator.pop(context);
                                                      Navigator.of(context)
                                                          .pushReplacement(
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              CreateLadder2(
                                                            value
                                                                .stockAndLadderList[
                                                                    value.index]
                                                                .clpId,
                                                            value
                                                                .stockAndLadderList[
                                                                    value.index]
                                                                .clpStockName,
                                                            value
                                                                        .stockAndLadderList[value
                                                                            .index]
                                                                        .stockLadders
                                                                        ?.isNotEmpty ??
                                                                    false
                                                                ? value
                                                                        .stockAndLadderList[value
                                                                            .index]
                                                                        .stockLadders![
                                                                            0]
                                                                        .ladderName ??
                                                                    ""
                                                                : "",
                                                            value.index,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  }
                                                });
                                              },
                                              child: Text("Create ladder")),
                                        ],
                                      );
                                    });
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
