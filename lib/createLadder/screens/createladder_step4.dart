import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/AE_Activity/stateManagement/activity_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/createLadder/constants/terms_info_contant.dart';
import 'package:dozen_diamond/createLadder/screens/createladder_step2.dart';
import 'package:dozen_diamond/createLadder/widgets/info_icon_display.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import '../../AB_ladder/widgets/edit_recommended_dialog1.dart';
import '../../DD_Navigation/widgets/bottom_nav_bar.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/services/num_formatting.dart';
import '../../global/widgets/error_dialog.dart';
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
  TradeMainProvider? _tradeMainProvider;
  ApiStateProvider? _apiStateProvider;
  LadderProvider? _ladderProvider;
  ActivityProvider? _activityProvider;
  bool _isBtnClicked = false;

  TermsInfoConstant termsInfoConstant = TermsInfoConstant();

  void initState() {
    super.initState();
    _stateProvider = Provider.of(context, listen: false);
    _themeProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    _activityProvider = Provider.of(context, listen: false);
  }

  Widget stepsizeUi() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Text("Step Size", style: TextStyle(fontSize: 16)),
                  SizedBox(
                    width: 27,
                    height: 27,
                    child: InfoIconDisplay().infoIconDisplay(
                        context,
                        termsInfoConstant.titleStepSize,
                        termsInfoConstant.messageStepSize),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 30,
            ),
            SizedBox(
              width: 100,
              height: 30,
              child: TextFormField(
                controller: _stateProvider!.stepSizeController,
                onTap: () {
                  List<String> splittedValues = doublValueSplitterBydot(
                      _stateProvider!
                          .ladderCreationParametersScreen3.clpStepSize!.text);
                  _stateProvider!.updateStepSize(
                    splittedValues[0],
                    splittedValues[1],
                    _stateProvider!.ladderCreationParametersScreen3.clpStepSize!
                        .text.length,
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

  Widget numberOfStepsBelowUi() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text("Number of Steps Below (NB)",
                    style: TextStyle(fontSize: 16)),
                SizedBox(
                  width: 27,
                  height: 27,
                  child: InfoIconDisplay().infoIconDisplay(
                      context,
                      termsInfoConstant.titleNumberOfStepsBelow,
                      termsInfoConstant.messageNumberOfStepsBelow),
                )
              ],
            ),
            SizedBox(
              width: 30,
            ),
            Container(
              height: 30,
              width: 50,
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                  color: Colors.grey, borderRadius: BorderRadius.circular(5)),
              child: Text(
                " ${_stateProvider!.numberOfStepsBelow}",
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buySellQtyUi(CreateLadderProvider value) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("Def. Buy/Sell Qty", style: TextStyle(fontSize: 16)),
                    SizedBox(
                      height: 27,
                      width: 27,
                      child: InfoIconDisplay().infoIconDisplay(
                          context,
                          termsInfoConstant.titleDefaultBuySellQty,
                          termsInfoConstant.messageDefaultBuySellQty),
                    ),
                  ],
                ),
                ceilOrFloorBuySellQtyUi(value)
              ],
            ),
            SizedBox(
              width: 30,
            ),
            Container(
              height: 30,
              width: 70,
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
        ),
      ],
    );
  }

  Widget numberOfPriceStepBetweenInitialBuyAndTarget() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                        "Number of price steps btw initial buy and target ( Na )",
                        style: TextStyle(fontSize: 16)),
                  ),
                  SizedBox(
                    width: 27,
                    height: 27,
                    child: InfoIconDisplay().infoIconDisplay(
                        context,
                        termsInfoConstant.titleDefaultBuySellQty,
                        termsInfoConstant.messageDefaultBuySellQty),
                  )
                ],
              ),
            ),
            SizedBox(
              width: 10,
            ),
            SizedBox(
              height: 30,
              width: 50,
              child: TextFormField(
                controller: _stateProvider!.numberOfStepsAboveController,
                onChanged: (inputNumberOfStepsAbove) {
                  print("input number of steps $inputNumberOfStepsAbove");
                  _stateProvider!.updateNumberOfStepsAbove(
                    inputNumberOfStepsAbove,
                    _stateProvider!
                        .numberOfStepsAboveController.selection.baseOffset,
                  );
                },
                decoration: allocatedAmountFieldDecoration(
                    null, _themeProvider!.defaultTheme),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buySellQtyFormulaUi(bool ceilValue) {
    return Container(
      width: 500,
      child: FittedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Def. Buy/Sell Qty ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "=  ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              ceilValue ? "Ceil" : "FLOOR ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '(',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
            ),
            Column(
              children: [
                Text('Initial buy qty', style: TextStyle(fontSize: 16)),
                SizedBox(
                  height: 2,
                ),
                Container(
                  width: 201,
                  child: Divider(
                    color: Colors.white,
                    indent: 10,
                    thickness: 1,
                    endIndent: 10,
                    height: 1,
                  ),
                ),
                SizedBox(
                  height: 2,
                ),
                Text('Na', style: TextStyle(fontSize: 16))
              ],
            ),
            Text(
              ')',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
            ),
          ],
        ),
      ),
    );
  }

  Widget cashNeeded() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text("Cash Needed", style: TextStyle(fontSize: 16)),
                InfoIconDisplay().infoIconDisplay(
                    context,
                    termsInfoConstant.titleInitial,
                    termsInfoConstant.messageInitial)
              ],
            ),
            SizedBox(
              width: 30,
            ),
            Container(
              height: 30,
              width: 150,
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                  color: Colors.grey, borderRadius: BorderRadius.circular(5)),
              child: Text(
                "₹ ${numToComma(_stateProvider!.cashNeeded)}",
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        Container(
          width: 500,
          child: FittedBox(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Cash Needed ",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  "=  ",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  "Def. buy/Sell Qty * Nb ",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  '(',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
                Column(
                  children: [
                    Text('Recent buy price', style: TextStyle(fontSize: 16)),
                    SizedBox(
                      height: 2,
                    ),
                    Container(
                      width: 201,
                      child: Divider(
                        color: Colors.white,
                        indent: 10,
                        thickness: 1,
                        endIndent: 10,
                        height: 1,
                      ),
                    ),
                    SizedBox(
                      height: 2,
                    ),
                    Text('2', style: TextStyle(fontSize: 16))
                  ],
                ),
                Text(
                  ')',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget cashLeft() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text("Cash Left", style: TextStyle(fontSize: 16)),
                InfoIconDisplay().infoIconDisplay(
                    context,
                    termsInfoConstant.titleInitial,
                    termsInfoConstant.messageInitial)
              ],
            ),
            SizedBox(
              width: 30,
            ),
            Container(
              height: 30,
              width: 150,
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                  color: Colors.grey, borderRadius: BorderRadius.circular(5)),
              child: Text(
                "₹ ${numToComma(_stateProvider!.cashLeft)}",
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        Container(
          width: 500,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Cash Left ",
                style: TextStyle(fontSize: 14),
              ),
              Text(
                "=  ",
                style: TextStyle(fontSize: 14),
              ),
              Text(
                "Cash Allocated - Actual initial buy cash",
                style: TextStyle(fontSize: 14),
              ),
            ],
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

  Widget numberOfStepsAboveWarningUi() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Text(
        _stateProvider!.numberOfStepsAboveWarning,
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Widget heading() {
    return Container(
      margin: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Select steps for ${widget.stockName} ladder",
                style: TextStyle(fontSize: 20),
              ),
              Text(
                "₹ ${_stateProvider!.initialBuyPrice}",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget limitCashNeededCheckBox(CreateLadderProvider createLadderProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          value: createLadderProvider.limitCashNeeded,
          onChanged: (bool? limitCashNeeded) {
            createLadderProvider
                .updateLimitCashNeeded(limitCashNeeded ?? false);
          },
          fillColor: MaterialStateColor.resolveWith((states) => Colors.blue),
        ),
        SizedBox(
          width: 10,
        ),
        Text("Limit Cash needed to a less than cash left")
      ],
    );
  }

  Widget actualCashAllocatedUi() {
    return Column(
      children: [
        FittedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text("Actual Cash Allocated", style: TextStyle(fontSize: 16)),
                  InfoIconDisplay().infoIconDisplay(
                      context,
                      termsInfoConstant.titleInitial,
                      termsInfoConstant.messageInitial)
                ],
              ),
              SizedBox(
                width: 30,
              ),
              Container(
                height: 30,
                width: 150,
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(5)),
                child: Text(
                  "₹ ${numToComma(_stateProvider!.actualCashAllocated)}",
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ],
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

  Future<void> refreshLadderActivities() async {
    try {
      await _ladderProvider!.fetchAllLadder();
      await _activityProvider!.fetchActivities();
      await _tradeMainProvider!.initialGetLadderData();
      await _tradeMainProvider!.getTradeMenuButtonsVisibilityStatus();
    } on HttpApiException catch (err) {
      throw err;
    }
  }

  Widget nextCreateLadderBtn() {
    return ElevatedButton(
        onPressed: () {
          if (!_isBtnClicked) {
            _isBtnClicked = true;
            showDialog(
              context: context,
              builder: (context) {
                _isBtnClicked = false;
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
                  setDefaultBuySellQty: _stateProvider!.buySellQty,
                  newLadder: true,
                  symSecurityCode: _stateProvider!
                      .ladderCreationParametersScreen1.symSecurityCode,
                  stepSize: _stateProvider!.stepSize,
                );
              },
            ).then((dialogBoxResponse) async {
              refreshLadderActivities();

              if (dialogBoxResponse == "ladderCreated") {
                if (_stateProvider!.index ==
                    _stateProvider!.ladderCreationScreen3.length - 1) {
                  if (_stateProvider!.index == 0) {
                    Navigator.pop(context);
                  }
                  _tradeMainProvider!.updateTabBarIndex = 1;

                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => BottomNavigationbar(
                      enableBackButton: false,
                      enableMenuButton: true,
                      bottomNavigatonIndex: 2,
                      goToIndex: 1,
                    ),
                  ));
                } else {
                  if (_stateProvider!.index == 0) {
                    Navigator.pop(context);
                  }
                  _stateProvider!.index = _stateProvider!.index + 1;

                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => CreateLadder2(
                        _stateProvider!
                            .ladderCreationScreen1[_stateProvider!.index].clpId,
                        _stateProvider!
                            .ladderCreationScreen1[_stateProvider!.index]
                            .clpStockName,
                        _stateProvider!
                                    .ladderCreationScreen1[
                                        _stateProvider!.index]
                                    .stockLadders
                                    ?.isNotEmpty ??
                                false
                            ? _stateProvider!
                                    .ladderCreationScreen1[
                                        _stateProvider!.index]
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
            }).catchError((err) {
              restApiErrorDialog(
                context,
                error: err,
                errorAction: ErrorAction.closeDialog,
                apiState: _apiStateProvider!,
              );
            });
          }
        },
        child: Text("Show ladder"));
  }

  Widget ceilOrFloorBuySellQtyUi(CreateLadderProvider createLadderProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Ceil",
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(
          width: 10,
        ),
        SizedBox(
          height: 15,
          width: 15,
          child: Checkbox(
              value: createLadderProvider.ceilBuySellQty,
              onChanged: (bool? ceil) {
                print("ceil is here $ceil");
                createLadderProvider.updateCeilingBuySellQtyBool =
                    ceil ?? false;
              },
              fillColor:
                  MaterialStateColor.resolveWith((states) => Colors.blue)),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Center(
                child: Container(
                  width: screenWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppBar().preferredSize.height * 1.2,
                      ),
                      Consumer<CreateLadderProvider>(
                        builder: (context, value, child) {
                          return _stateProvider!.ladderCreationScreen3.isEmpty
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
                                          Container(
                                            margin: EdgeInsets.only(
                                                left: 30.0, right: 20.0),
                                            child: Consumer<ThemeProvider>(
                                                builder: (context, themeValue,
                                                    child) {
                                              return Column(
                                                children: [
                                                  numberOfPriceStepBetweenInitialBuyAndTarget(),
                                                  if (_stateProvider!
                                                          .numberOfStepsAboveWarning
                                                          .length !=
                                                      0)
                                                    numberOfStepsAboveWarningUi(),
                                                  SizedBox(height: 5),
                                                  stepsizeUi(),
                                                  if (value.stepSizeWarning
                                                          .length !=
                                                      0)
                                                    stepsizeWarningUi(),
                                                  SizedBox(height: 5),
                                                  numberOfStepsBelowUi(),
                                                  SizedBox(height: 5),
                                                  buySellQtyUi(value),
                                                  if (_stateProvider!
                                                          .buySellQtyWarning
                                                          .length !=
                                                      0)
                                                    buySellQtyWarningUi(),
                                                  SizedBox(height: 5),
                                                  buySellQtyFormulaUi(
                                                      value.ceilBuySellQty),
                                                  SizedBox(height: 5),
                                                  cashNeeded(),
                                                  SizedBox(
                                                    height: 5,
                                                  ),
                                                  cashLeft(),
                                                  limitCashNeededCheckBox(
                                                      value),
                                                  actualCashAllocatedUi(),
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
                                      child: Consumer<ThemeProvider>(builder:
                                          (context, themeValue, child) {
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
              ),
            ),
            CustomHomeAppBarWithProvider(
                backButton: true,
                widthOfWidget:
                    screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                )
          ],
        ),
      ),
    );
  }
}
