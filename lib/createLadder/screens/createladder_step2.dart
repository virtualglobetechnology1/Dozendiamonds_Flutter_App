import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/createLadder/models/ladder_creation_parameter_values.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/createLadder/widgets/warning_dialog.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import 'package:provider/provider.dart';

import '../../global/functions/num_formatting.dart';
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
  CreateLadderProvider? stateProvider;
  RestApiService restApiService = RestApiService();
  bool properPricingCheck = false;
  String warningMessage = "";
  Data? ladderCreationParametersValues;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _minimumPriceFocusNode = FocusNode();
  bool minimumPriceCheck = true;
  bool targetPriceCheck = true;

  void initState() {
    super.initState();
    stateProvider ??= Provider.of<CreateLadderProvider>(context, listen: false);
    stateProvider!.listenLtpOfStock(context);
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
                          Text("For ${widget.stockName}",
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
                              if (value.stockAndLadderList.isEmpty) {
                                return Center(
                                    child: CircularProgressIndicator());
                              }
                              return Consumer<ThemeProvider>(
                                  builder: (context, themeValue, child) {
                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text("Target Price",
                                              style: TextStyle(fontSize: 16)),
                                        ),
                                        SizedBox(
                                          width: 30,
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: TextFormField(
                                            controller:
                                                value.targetPriceController,
                                            onTap: () {
                                              List<String> splittedValues =
                                                  doublValueSplitterBydot(value
                                                      .currentStockParameters
                                                      .clpTargetPrice!
                                                      .text);
                                              value.updateTargetPrice(
                                                splittedValues[0],
                                                splittedValues[1],
                                                value
                                                    .currentStockParameters
                                                    .clpTargetPrice!
                                                    .text
                                                    .length,
                                              );
                                            },
                                            onChanged: (onChangeValue) {
                                              List<String> splittedValues =
                                                  doublValueSplitterBydot(
                                                      onChangeValue);
                                              value.updateTargetPrice(
                                                splittedValues[0],
                                                splittedValues[1],
                                                value.targetPriceController
                                                    .selection.baseOffset,
                                              );
                                            },
                                            decoration:
                                                allocatedAmountFieldDecoration(
                                                    Icon(
                                                        Icons
                                                            .currency_rupee_sharp,
                                                        size: 18,
                                                        color: themeValue
                                                                .defaultTheme
                                                            ? Colors.black
                                                            : Colors.white),
                                                    themeValue.defaultTheme),
                                            keyboardType: TextInputType.number,
                                            focusNode: _focusNode,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text("Target Price Multiplier",
                                              style: TextStyle(fontSize: 16)),
                                        ),
                                        // SizedBox(
                                        //   width: 30,
                                        // ),
                                        Expanded(
                                          flex: 1,
                                          child: TextFormField(
                                            controller: value
                                                .targetPriceMultiplierController,
                                            maxLength: 6,
                                            onTap: () {
                                              value.updateTargetPriceMultiplier(
                                                value
                                                    .currentStockParameters
                                                    .targetPriceMultiplier!
                                                    .text,
                                                value
                                                    .currentStockParameters
                                                    .targetPriceMultiplier!
                                                    .text
                                                    .length,
                                              );
                                            },
                                            onChanged: (onChangeValue) {
                                              value.updateTargetPriceMultiplier(
                                                onChangeValue,
                                                value
                                                    .targetPriceMultiplierController
                                                    .selection
                                                    .baseOffset,
                                              );
                                            },
                                            decoration:
                                                allocatedAmountFieldDecoration(
                                              Icon(Icons.close,
                                                  size: 14,
                                                  color: themeValue.defaultTheme
                                                      ? Colors.black
                                                      : Colors.white),
                                              themeValue.defaultTheme,
                                            ),
                                            keyboardType: TextInputType.number,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text("Initial Buy Price",
                                              style: TextStyle(fontSize: 16)),
                                        ),
                                        SizedBox(
                                          width: 30,
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: TextFormField(
                                            controller:
                                                value.initialBuyPriceController,
                                            decoration:
                                                allocatedAmountFieldDecoration(
                                                    Icon(
                                                        Icons
                                                            .currency_rupee_sharp,
                                                        size: 18,
                                                        color: themeValue
                                                                .defaultTheme
                                                            ? Colors.black
                                                            : Colors.white),
                                                    themeValue.defaultTheme),
                                            keyboardType: TextInputType.number,
                                            enabled: false,
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text("Minimum Price",
                                              style: TextStyle(fontSize: 16)),
                                        ),
                                        SizedBox(
                                          width: 30,
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: TextFormField(
                                            controller:
                                                value.minimumPriceController,
                                            onTap: () {
                                              List<String> splittedValues =
                                                  doublValueSplitterBydot(value
                                                      .currentStockParameters
                                                      .clpMinimumPrice!
                                                      .text);
                                              value.updateMinimumPrice(
                                                splittedValues[0],
                                                splittedValues[1],
                                                value
                                                    .currentStockParameters
                                                    .clpMinimumPrice!
                                                    .text
                                                    .length,
                                              );
                                            },
                                            onChanged: (onChangedValue) {
                                              List<String> splittedValues =
                                                  doublValueSplitterBydot(
                                                      onChangedValue);
                                              value.updateMinimumPrice(
                                                splittedValues[0],
                                                splittedValues[1],
                                                value.minimumPriceController
                                                    .selection.baseOffset,
                                              );
                                            },
                                            decoration:
                                                allocatedAmountFieldDecoration(
                                                    Icon(
                                                        Icons
                                                            .currency_rupee_sharp,
                                                        size: 18,
                                                        color: themeValue
                                                                .defaultTheme
                                                            ? Colors.black
                                                            : Colors.white),
                                                    themeValue.defaultTheme),
                                            keyboardType: TextInputType.number,
                                            focusNode: _minimumPriceFocusNode,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: 10,
                                        ),
                                        if (value.targetPriceWarning.length !=
                                            0)
                                          Text(
                                            value.targetPriceWarning,
                                            style:
                                                TextStyle(color: Colors.yellow),
                                          ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        if (value.minimumPriceWarning.length !=
                                            0)
                                          Text(
                                            value.minimumPriceWarning,
                                            style:
                                                TextStyle(color: Colors.yellow),
                                          ),
                                      ],
                                    )
                                  ],
                                );
                              });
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
