import 'package:dozen_diamond/createLadder/models/ladder_creation_parameter_values.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/createLadder/widgets/warning_dialog.dart';
import 'package:provider/provider.dart';

import '../stateManagement/create_ladder_provider.dart';
import './createladder_step3.dart';
import 'package:flutter/material.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';

class CreateLadder2 extends StatefulWidget {
  final String? stockName;
  final String? ladStockName; // Declare the stockName parameter
  final int? clpId;
  final int? index;
  const CreateLadder2(this.clpId, this.stockName, this.ladStockName, this.index,
      {Key? key})
      : super(key: key);
  @override
  State<CreateLadder2> createState() => _CreateLadder2State();
}

class _CreateLadder2State extends State<CreateLadder2> {
  RestApiService restApiService = RestApiService();
  bool properPricingCheck = false;
  String warningMessage = "";
  Data? ladderCreationParametersValues;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _minimumPriceFocusNode = FocusNode();
  bool minimumPriceCheck = true;
  bool targetPriceCheck = true;
  int storingIndex = 0;

  void initState() {
    super.initState();
  }

  // Future<void> _getLadderPrices() async {
  //   try {
  //     LadderCreationParameterValues value =
  //         await restApiService.getLadderPrices(
  //       LadderCreationParameterValuesRequest(clpId: widget.clpId),
  //     );

  //     if (value.status!) {
  //       ladderCreationParametersValues = value.data;

  //       if (value.data != null) {
  //         StockLadderParameterValues stockLadderParameterValues =
  //             StockLadderParameterValues(
  //           clpId: value.data!.clpId,
  //           clpUserId: value.data!.clpUserId,
  //           clpStockId: value.data!.clpStockId,
  //           isLadderCreated: value.data!.isLadderCreated,
  //           clpTargetPrice: value.data!.clpTargetPrice,
  //           clpMinimumPrice: value.data!.clpMinimumPrice,
  //           clpInitialPurchasePrice: value.data!.clpInitialPurchasePrice,
  //           clpDefaultBuySellQuantity: value.data!.clpDefaultBuySellQuantity,
  //           clpInitialBuyQuantity: value.data!.clpInitialBuyQuantity,
  //           clpCashAllocated: value.data!.clpCashAllocated,
  //           clpStockName: value.data!.clpStockName,
  //         );

  //         Provider.of<createLadderProvider>(context, listen: false)
  //             .addStockLadderParameterValues([stockLadderParameterValues]);
  //       }
  //       print(" your initial purchase price is ");
  //     } else {
  //       print("your initial purchase price is none");
  //     }
  //   } catch (e) {
  //     print("something went wrong: $e");
  //   }
  // }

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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                              "For ${widget.stockName} Ladder ${widget.ladStockName} ",
                              style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ),
                    Container(
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 20.0, bottom: 20.0),
                          child: Text("Select Price",
                              style: TextStyle(fontSize: 18)),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 30.0, right: 20.0),
                          child: Consumer<CreateLadderProvider>(
                            builder: (context, value, child) {
                              storingIndex = value.index;
                              if (value.stockAndLadderList.isEmpty) {
                                return Center(
                                    child: CircularProgressIndicator());
                              }
                              // print(
                              //     "lets see the error ${value.}");
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Target Price",
                                          style: TextStyle(fontSize: 16)),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.30,
                                        child: TextFormField(
                                          initialValue:
                                              value.targetPrice.toString(),
                                          onChanged: (onChangeValue) {
                                            value.updateTargetPrice =
                                                onChangeValue;
                                          },
                                          onEditingComplete: () {
                                            if (properPricingCheck) {
                                              showAlert(context, {
                                                "title": "Minimum Price Error",
                                                // "content": value.warningMessage
                                              });
                                            } else {
                                              // Hide the keyboard when editing is complete
                                              _focusNode.unfocus();
                                            }
                                          },
                                          decoration:
                                              allocatedAmountFieldDecoration(),
                                          keyboardType: TextInputType.number,
                                          focusNode: _focusNode,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // or any other Widget you want to use when there's no warningMessage

                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Initial Buy Price",
                                          style: TextStyle(fontSize: 16)),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.30,
                                        child: TextFormField(
                                          initialValue:
                                              value.initialBuyPrice.toString(),
                                          decoration:
                                              allocatedAmountFieldDecoration(),
                                          keyboardType: TextInputType.number,
                                          enabled: false,
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text("Minimum Price",
                                          style: TextStyle(fontSize: 16)),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.30,
                                        child: TextFormField(
                                          initialValue:
                                              value.minimumPrice.toString(),
                                          onChanged: (onChangedValue) {
                                            value.updateMinimumPrice =
                                                onChangedValue;
                                          },
                                          onEditingComplete: () {
                                            if (properPricingCheck) {
                                              showAlert(context, {
                                                "title": "Target Price Error",
                                                // "content": value.warningMessage
                                              });
                                            } else {
                                              _minimumPriceFocusNode.unfocus();
                                            }
                                          },
                                          decoration:
                                              allocatedAmountFieldDecoration(),
                                          keyboardType: TextInputType.number,
                                          focusNode: _minimumPriceFocusNode,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  if (value.targetPriceWarning.length != 0)
                                    Text(
                                      value.targetPriceWarning,
                                      style: TextStyle(color: Colors.yellow),
                                    ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  if (value.minimumPriceWarning.length != 0)
                                    Text(
                                      value.minimumPriceWarning,
                                      style: TextStyle(color: Colors.yellow),
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    )),

                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Back"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              print("value of storingIndex is $storingIndex");
                              // If the form is valid, display a snackbar. In the real world,
                              // you'd often call a server or save the information in a database.
                              if (!properPricingCheck) {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => CreateLadder3(
                                        widget.stockName,
                                        widget.ladStockName)));
                              } else {
                                showAlert(context, {
                                  "title": "Alert",
                                  "content":
                                      "You have not Entered a valid price"
                                });
                              }
                            },
                            child: Text("Select ladder Initial Buy"),
                          ),
                        ],
                      ),
                    ),
                    // ElevatedButton(
                    //     onPressed: () {
                    //       Navigator.of(context).push(
                    //           MaterialPageRoute(builder: (context) => MyApp()));
                    //     },
                    //     child: Text("Click here to open the experimental File"))
                  ],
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
    ));
  }
}
