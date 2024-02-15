import 'dart:convert';

import 'package:dozen_diamond/createLadder/screens/createLadderSelectStock.dart';
import 'package:dozen_diamond/createLadder/screens/createladder_step2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_stock_list_with_parameters.dart';
import 'package:dozen_diamond/createLadder/models/requests/ladder_creation_stock_list_update_values_request.dart';
import 'package:dozen_diamond/createLadder/models/provider_models/stock_ladder_name_model.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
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
      LadderCreationStockListUpdateValuesRequest
          ladderCreationStockListUpdateValuesRequest) async {
    print(json.encode(ladderCreationStockListUpdateValuesRequest.toJson()));
    await restApiService
        .updateLadderValuesForCreationStock(
            ladderCreationStockListUpdateValuesRequest)
        .then(
      (value) {
        if (value.status!) {
          successfullyUpdated(context);
        } else {
          print("here is the reason ${value.msg}");
        }
      },
    );
  }

  Future<void> successfullyUpdated(BuildContext context) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Consumer<CreateLadderSelectStockProvider>(
            builder: (context, value, child) {
              return AlertDialog(
                  backgroundColor: Colors.black,
                  title: Text("Updated Successfully"),
                  content: Text(
                      "You have successfully updated the values of a ladder"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        value.index = value.index + 1;
                        print("these is the index of the ${value.index}");
                        if (value.index <= value.stockAndLadderList.length) {
                          Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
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
                                      value.index)));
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
      BuildContext context, StockLadderNameModel stockLadderNameModel) async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return Consumer<CreateLadderSelectStockProvider>(
            builder: (context, value, child) {
              return AlertDialog(
                backgroundColor: Colors.black,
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

  InputDecoration allocatedAmountFieldDecoration() {
    return InputDecoration(
        errorMaxLines: 8,
        errorStyle: TextStyle(color: Colors.yellow, fontSize: 18),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
          ),
        ),
        hintStyle: TextStyle(color: Colors.grey),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(bottom: 2.0),
          child: Icon(
            Icons.currency_rupee_rounded,
            color: Colors.white,
            size: 18,
          ),
        ));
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
                                        child: Text("Select Initial Buy",
                                            style: TextStyle(fontSize: 18)),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(
                                            left: 30.0, right: 20.0),
                                        child: Column(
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
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.30,
                                                  child: TextFormField(
                                                    initialValue: value
                                                        .stockAndLadderList[
                                                            value.index]
                                                        .clpStepSize,
                                                    decoration:
                                                        allocatedAmountFieldDecoration(),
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
                                                  width: MediaQuery.of(context)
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
                                                        allocatedAmountFieldDecoration(),
                                                    keyboardType:
                                                        TextInputType.number,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Row(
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
                                          readyForUpdatingTheLadder(context,
                                              value.stockAndLadderList[0]);
                                        },
                                        child: Text(
                                            "Select next ladder Parameters"),
                                      ),
                                    ],
                                  ),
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
