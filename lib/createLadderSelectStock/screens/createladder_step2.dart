import 'package:dozen_diamond/createLadderSelectStock/models/ladder_creation_parameter_values.dart';
import 'package:dozen_diamond/createLadderSelectStock/models/provider_models/stock_ladder_parameter_values.dart';
import 'package:dozen_diamond/createLadderSelectStock/models/requests/ladder_creation_parameter_values_request.dart';
import 'package:dozen_diamond/createLadderSelectStock/screens/experimentalFile.dart';
import 'package:dozen_diamond/createLadderSelectStock/services/rest_api_service.dart';
import 'package:dozen_diamond/createLadderSelectStock/stateManagement/create_ladder_select_stock_provider.dart';
import 'package:provider/provider.dart';

import './createladder_step3.dart';
import 'package:flutter/material.dart';
import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';

class CreateLadder2 extends StatefulWidget {
  final String? stockName;
  final String? ladStockName; // Declare the stockName parameter
  final int? clpId;
  const CreateLadder2(this.clpId, this.stockName, this.ladStockName, {Key? key})
      : super(key: key);
  @override
  State<CreateLadder2> createState() => _CreateLadder2State();
}

class _CreateLadder2State extends State<CreateLadder2> {
  RestApiService restApiService = RestApiService();
  bool properPricingCheck = false;
  final _formKey = GlobalKey<FormState>();
  String warningMessage = "";
  Data? ladderCreationParametersValues;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _minimumPriceFocusNode = FocusNode();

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

  //         Provider.of<CreateLadderSelectStockProvider>(context, listen: false)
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

  Future<void> _showAlert(BuildContext context, String message) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          title: Text("Price Error", style: TextStyle(color: Colors.red)),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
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
                          child: Consumer<CreateLadderSelectStockProvider>(
                            builder: (context, value, child) {
                              if (value.stockAndLadderList.isEmpty) {
                                return Center(
                                    child: CircularProgressIndicator());
                              }
                              // print(
                              //     "lets see the error ${value.}");
                              return Column(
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
                                          initialValue: value
                                              .stockAndLadderList[0]
                                              .clpTargetPrice,
                                          onChanged: (onChangeValue) {
                                            value.stockAndLadderList[0]
                                                .clpTargetPrice = onChangeValue;
                                            double? targetPrice =
                                                double.tryParse(onChangeValue);
                                            double? initialPrice =
                                                double.tryParse(value
                                                        .stockAndLadderList[0]
                                                        .clpInitialPurchasePrice ??
                                                    '');

                                            if (targetPrice != null &&
                                                initialPrice != null &&
                                                targetPrice < initialPrice) {
                                              warningMessage =
                                                  "Target price can't be smaller than Initial Price";
                                              properPricingCheck = true;
                                            } else {
                                              properPricingCheck = false;
                                            }
                                          },
                                          onEditingComplete: () {
                                            if (properPricingCheck) {
                                              _showAlert(
                                                  context, warningMessage);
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
                                          initialValue: value
                                              .stockAndLadderList[0]
                                              .clpInitialPurchasePrice,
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
                                          initialValue: value
                                              .stockAndLadderList[0]
                                              .clpMinimumPrice,
                                          onChanged: (onChangedValue) {
                                            value.stockAndLadderList[0]
                                                    .clpMinimumPrice =
                                                onChangedValue;
                                            double? minimumPrice =
                                                double.tryParse(onChangedValue);
                                            double? initialPrice =
                                                double.tryParse(value
                                                        .stockAndLadderList[0]
                                                        .clpInitialPurchasePrice ??
                                                    '');

                                            if (minimumPrice != null &&
                                                initialPrice != null &&
                                                minimumPrice >= initialPrice) {
                                              // Show alert box
                                              warningMessage =
                                                  "*Minimum price can't be  greater than Initial Price";
                                              properPricingCheck = true;
                                            } else {
                                              properPricingCheck = false;
                                            }
                                          },
                                          onEditingComplete: () {
                                            if (properPricingCheck) {
                                              _showAlert(
                                                  context, warningMessage);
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
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    )),
                    if (warningMessage.length != 0)
                      Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 5, horizontal: 25),
                        child: Text(
                          warningMessage,
                          style: TextStyle(color: Colors.yellowAccent),
                        ),
                      ),
                    SizedBox(
                      height: 30,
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
                              // If the form is valid, display a snackbar. In the real world,
                              // you'd often call a server or save the information in a database.
                              if (!properPricingCheck) {
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => CreateLadder3(
                                        widget.stockName,
                                        widget.ladStockName)));
                              } else {}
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
