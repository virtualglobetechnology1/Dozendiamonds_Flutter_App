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
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/functions/num_formatting.dart';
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
  CreateLadderProvider? _stateProvider;
  ThemeProvider? _themeProvider;
  TermsInfoConstant termsInfoConstant = TermsInfoConstant();

  void initState() {
    super.initState();
    _stateProvider = Provider.of(context, listen: false);
    _themeProvider = Provider.of(context, listen: false);
  }

  Future<void> _updateLadderValuesForCreationStock(
      bool themeValue,
      LadderCreationStockListUpdateValuesRequest
          ladderCreationStockListUpdateValuesRequest) async {
    await restApiService
        .updateLadderValuesForCreationStock(
            ladderCreationStockListUpdateValuesRequest)
        .then(
      (value) {
        if (value.status!) {
          successfullyUpdated(context, themeValue);
        } else {}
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
                        _stateProvider!.index++;
                        if (_stateProvider!.index <=
                            _stateProvider!.stockAndLadderList.length - 1) {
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

  Widget stepsizeUi() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              Text("Step Size", style: TextStyle(fontSize: 16)),
              InfoIconDisplay().infoIconDisplay(
                  context,
                  termsInfoConstant.titleStepSize,
                  termsInfoConstant.messageStepSize)
            ],
          ),
        ),
        SizedBox(
          width: 30,
        ),
        Expanded(
          flex: 3,
          child: TextFormField(
            controller: _stateProvider!.stepSizeController,
            onTap: () {
              List<String> splittedValues = doublValueSplitterBydot(
                  _stateProvider!.currentStockParameters.clpStepSize!.text);
              _stateProvider!.updateStepSize(
                splittedValues[0],
                splittedValues[1],
                _stateProvider!.currentStockParameters.clpStepSize!.text.length,
              );
            },
            onChanged: (inputStepSize) {
              List<String> splittedValues =
                  doublValueSplitterBydot(inputStepSize);
              _stateProvider!.updateStepSize(
                splittedValues[0],
                splittedValues[1],
                _stateProvider!.stepSizeController.selection.baseOffset,
              );
            },
            decoration: allocatedAmountFieldDecoration(
                Icon(
                  Icons.currency_rupee_sharp,
                  color: _themeProvider!.defaultTheme
                      ? Colors.black
                      : Colors.white,
                  size: 18,
                ),
                _themeProvider!.defaultTheme),
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }

  Widget stepsizeWarningUi() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Text(
        _stateProvider!.stepSizeWarning,
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Widget buySellQtyUi() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text("Def. buy/sell Qty", style: TextStyle(fontSize: 16)),
            InfoIconDisplay().infoIconDisplay(
                context,
                termsInfoConstant.titleDefaultBuySellQty,
                termsInfoConstant.messageDefaultBuySellQty)
          ],
        ),
        SizedBox(
          width: 30,
        ),
        Expanded(
          flex: 3,
          child: TextFormField(
            controller: _stateProvider!.buySellQtyController,
            onChanged: (inputBuySellQty) {
              _stateProvider!.updateBuySellQty(
                inputBuySellQty.replaceAll(',', ''),
                _stateProvider!.buySellQtyController.selection.baseOffset,
              );
            },
            decoration: allocatedAmountFieldDecoration(
                null, _themeProvider!.defaultTheme),
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }

  Widget buySellQtyWarningUi() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Text(
        _stateProvider!.buySellQtyWarning,
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Widget heading() {
    return Container(
      margin: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            "For ${widget.stockName}",
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }

  Widget subHeading() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, bottom: 20.0),
      child: Text("Select Steps", style: TextStyle(fontSize: 18)),
    );
  }

  Widget backBtn() {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: Text("Back"),
    );
  }

  Widget nextCreateLadderBtn() {
    return ElevatedButton(
        onPressed: () {
          // readyForUpdatingTheLadder(
          //   _themeProvider!.defaultTheme,
          //   context,
          //   _stateProvider!.stockAndLadderList[
          //       _stateProvider!.index],
          //   value,
          // );

          showDialog(
            context: context,
            builder: (context) {
              return EditRecommendedDialog(
                symSecurityId: _stateProvider!.stockSymSecurityId,
                stockName: _stateProvider!.stockSymSecurityId,
                tE: _stateProvider!.targetPrice.toString(),
                initialPurchasePrice:
                    _stateProvider!.initialBuyPrice.toString(),
                currentStockPrice: _stateProvider!.initialBuyPrice.toString(),
                allocatedCash:
                    double.parse(_stateProvider!.cashAllocated.toString()),
                isMarketOrder: true,
                minimumPriceForUpdateLadder: _stateProvider!.minimumPrice,
                updateLadder: true,
                editLadder: false,
                newLadder: true,
                symSecurityCode:
                    _stateProvider!.currentStockParameters.symSecurityCode,
                stepSize: _stateProvider!.stepSize,
              );
            },
          ).then((dialogBoxResponse) {
            if (dialogBoxResponse == "ladderCreated") {
              if (_stateProvider!.index ==
                  _stateProvider!.stockAndLadderList.length - 1) {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                  builder: (context) => BottomNavigationbar(
                    enableBackButton: false,
                    enableMenuButton: true,
                    switchIndex: 2,
                    goToIndex: 1,
                  ),
                ));
              } else {
                _stateProvider!.index = _stateProvider!.index + 1;
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => CreateLadder2(
                      _stateProvider!
                          .stockAndLadderList[_stateProvider!.index].clpId,
                      _stateProvider!.stockAndLadderList[_stateProvider!.index]
                          .clpStockName,
                      _stateProvider!.stockAndLadderList[_stateProvider!.index]
                                  .stockLadders?.isNotEmpty ??
                              false
                          ? _stateProvider!
                                  .stockAndLadderList[_stateProvider!.index]
                                  .stockLadders![0]
                                  .ladderName ??
                              ""
                          : "",
                      _stateProvider!.index,
                    ),
                  ),
                );
              }
            }
          });
        },
        child: Text("Create ladder"));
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
                      return _stateProvider!.stockAndLadderList.isEmpty
                          ? Center(child: CircularProgressIndicator())
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                heading(),
                                Container(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      subHeading(),
                                      Container(
                                        margin: EdgeInsets.only(
                                            left: 30.0, right: 20.0),
                                        child: Consumer<ThemeProvider>(builder:
                                            (context, themeValue, child) {
                                          return Column(
                                            children: [
                                              stepsizeUi(),
                                              if (value
                                                      .stepSizeWarning.length !=
                                                  0)
                                                stepsizeWarningUi(),
                                              SizedBox(height: 10),
                                              buySellQtyUi(),
                                              if (_stateProvider!
                                                      .buySellQtyWarning
                                                      .length !=
                                                  0)
                                                buySellQtyWarningUi()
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
                                          backBtn(),
                                          nextCreateLadderBtn()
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
            CustomHomeAppBarWithProvider(backButton: true),
          ],
        ),
      ),
    );
  }
}
