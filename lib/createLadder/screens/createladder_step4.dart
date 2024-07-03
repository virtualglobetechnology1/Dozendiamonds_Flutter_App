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
                    _stateProvider!
                        .currentStockParameters.clpStepSize!.text.length,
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

  Widget buySellQtyUi() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text("Def. Buy/Sell Qty", style: TextStyle(fontSize: 16)),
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
        ),
        SizedBox(
          height: 30,
        ),
        Container(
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
                  "FLOOR ",
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  '(',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
                Column(
                  children: [
                    Text('Initial buy qty x Step size',
                        style: TextStyle(fontSize: 16)),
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
                    Text('Target price - Initial buy price',
                        style: TextStyle(fontSize: 16))
                  ],
                ),
                Text(
                  ')',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
              ],
            ),
          ),
        )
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
            "Stock ${_stateProvider!.index + 1} For ${widget.stockName}",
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
            _stateProvider!.compareBothIncreaseDecreaseBuySellQtyStrategy();
            showDialog(
              context: context,
              builder: (context) {
                print("Gajjar ${_stateProvider!.stepSize}");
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
                  symSecurityCode:
                      _stateProvider!.currentStockParameters.symSecurityCode,
                  stepSize: _stateProvider!.stepSize,
                );
              },
            ).then((dialogBoxResponse) async {
              refreshLadderActivities();

              if (dialogBoxResponse == "ladderCreated") {
                if (_stateProvider!.index ==
                    _stateProvider!.stockAndLadderList.length - 1) {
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
                            .stockAndLadderList[_stateProvider!.index].clpId,
                        _stateProvider!
                            .stockAndLadderList[_stateProvider!.index]
                            .clpStockName,
                        _stateProvider!
                                    .stockAndLadderList[_stateProvider!.index]
                                    .stockLadders
                                    ?.isNotEmpty ??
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
        child: Text("Create ladder"));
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
                                            child: Consumer<ThemeProvider>(
                                                builder: (context, themeValue,
                                                    child) {
                                              return Column(
                                                children: [
                                                  stepsizeUi(),
                                                  if (value.stepSizeWarning
                                                          .length !=
                                                      0)
                                                    stepsizeWarningUi(),
                                                  SizedBox(height: 20),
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
