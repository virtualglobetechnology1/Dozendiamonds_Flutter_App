import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../DD_Navigation/stateManagement/navigation_provider.dart';
import '../../DD_Navigation/widgets/nav_drawer.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import '../../global/constants/currency_constants.dart';
import '../stateManagement/create_ladder_easy_provider.dart';
import '../utils/utility.dart';
import '../widgets/my_text_field.dart';

class CreateLadderEasyScreen extends StatefulWidget {
  const CreateLadderEasyScreen({Key? key}) : super(key: key);

  @override
  State<CreateLadderEasyScreen> createState() => _CreateLadderEasyScreenState();
}

class _CreateLadderEasyScreenState extends State<CreateLadderEasyScreen> {
  late CreateLadderEasyProvider createLadderEasyProvider;
  late NavigationProvider navigationProvider;
  late CurrencyConstants _currencyConstantsProvider;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  late TradeMainProvider tradeMainProvider;
  ScrollController _scrollbar = ScrollController();
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      prepareScreen();
    });
  }

  void _triggerDrawer() {
    print("acjar");
    _key.currentState!.openDrawer();
  }

  Future<void> prepareScreen() async {
    print("inside prepareScreen");

    createLadderEasyProvider =
        Provider.of<CreateLadderEasyProvider>(context, listen: false);
    navigationProvider =
        Provider.of<NavigationProvider>(context, listen: false);

    if (createLadderEasyProvider.ladderDetailsList.isNotEmpty) {
      createLadderEasyProvider.tickerId =
          createLadderEasyProvider.ladderDetailsList[0].ladTickerId!.toString();
      createLadderEasyProvider.ticker =
          createLadderEasyProvider.ladderDetailsList[0].ladTicker!;
      createLadderEasyProvider.tickerPrice = double.parse(
          createLadderEasyProvider.ladderDetailsList[0].ladInitialBuyPrice!
              .replaceAll(",", ""));
      createLadderEasyProvider.initialBuyPrice = double.parse(
          createLadderEasyProvider.ladderDetailsList[0].ladInitialBuyPrice!
              .replaceAll(",", ""));
      createLadderEasyProvider.priorCashAllocation = double.parse(
          createLadderEasyProvider.ladderDetailsList[0].ladCashAllocated!
              .replaceAll(",", ""));
    }
  }

  @override
  Widget build(BuildContext context) {
    createLadderEasyProvider = Provider.of(context);
    navigationProvider = Provider.of(context);
    tradeMainProvider = Provider.of(context);
    _currencyConstantsProvider = Provider.of(context);
    double screenWidth = screenWidthRecognizer(context);
    return WillPopScope(
      onWillPop: () async {
        navigationProvider.selectedIndex =
            navigationProvider.previousSelectedIndex;
        navigationProvider.previousSelectedIndex = 3;
        return false;
      },
      child: Scaffold(
        key: _key,
        drawer: const NavigationDrawerWidget(),
        body: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: screenWidth,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: AppBar().preferredSize.height * 1.2,
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: const Text(
                                    'Create Ladder (Easy)',
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Ticker (${createLadderEasyProvider.ticker}) and Current Price (${_currencyConstantsProvider.currency}${Utility.amountFormat(createLadderEasyProvider.tickerPrice)})",
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "Prior Cash Allocation : ${_currencyConstantsProvider.currency}${Utility.amountFormat(createLadderEasyProvider.priorCashAllocation)}",
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            RawScrollbar(
                              controller: _scrollbar,
                              thumbVisibility: true,
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.58,
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: SingleChildScrollView(
                                  controller: _scrollbar,
                                  child: Column(
                                    children: [
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      buildLabelAndFieldSection(context),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      buildCheckBoxAndSaveLadderButton(context),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      buildBottomLabelSection(context),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
              CustomHomeAppBarWithProvider(
                backButton: false,
                leadingAction: _triggerDrawer,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget rangeForParametersTarget(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Range for Target Price"),
              Text(
                  "${_currencyConstantsProvider.currency}${(createLadderEasyProvider.tickerPrice * 1.2).toStringAsFixed(2)}  to  ${_currencyConstantsProvider.currency}${(createLadderEasyProvider.tickerPrice * 50).toStringAsFixed(2)}"),
            ],
          ),
        ],
      ),
    );
  }

  Widget rangeForParametersInitialBuyQuantity() {
    return Consumer<CreateLadderEasyProvider>(builder: (context, value, child) {
      return value.isTargetPriceAvailable
          ? Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Range for Initial Buy Quantity"),
                    Text("20 to ${Utility().calculateInitialBuyQuantityMaxValue(
                      createLadderEasyProvider.targetValue,
                      createLadderEasyProvider.tickerPrice!,
                      createLadderEasyProvider.priorCashAllocation!,
                      createLadderEasyProvider.tickerPrice!,
                    )}"),
                  ],
                )
              ],
            )
          : SizedBox();
    });
  }

  Widget rangeForParameterNa() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("Range for Number of Steps Above"),
        Text("20 to 100"),
      ],
    );
  }

  Widget buildLabelAndFieldSection(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Target",
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextField(
                    controller:
                        createLadderEasyProvider.targetTextEditingController,
                    borderRadius: 5,

                    currencyFormat: true,
                    isFilled: true,
                    elevation: 0,
                    isLabelEnabled: false,
                    borderWidth: 1,
                    fillColor: Colors.transparent,
                    contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 5),

                    onChanged: (value) {
                      print(value);
                      print(createLadderEasyProvider
                          .targetTextEditingController.text);
                      createLadderEasyProvider.validateTargetValue(
                          createLadderEasyProvider
                              .targetTextEditingController.text);
                    },
                    borderColor: Colors.white,
                    labelText: "Enter Target",
                    hintText: "Enter Target",
                    maxLength: 9,
                    counterText: "",

                    overrideHintText: true,

                    focusedBorderColor: Colors.white,
                    isPasswordField: false,
                    trailing: Icon(
                      Icons.check_circle,
                      color: (createLadderEasyProvider.enableTargetButton)
                          ? Colors.green
                          : Colors.white,
                      size: 25,
                    ),
                    trailingFunction: () {
                      if (createLadderEasyProvider
                              .targetTextEditingController.text !=
                          "") {
                        createLadderEasyProvider.targetValue = double.parse(
                            createLadderEasyProvider
                                .targetTextEditingController.text);
                      }
                    },
                    isEnabled: true,
                    // showLeadingWidget: true,

                    keyboardType: TextInputType.number,

                    validator: (value) {
                      print("inside of validator");
                      if (value!.isNotEmpty && value != "") {
                        print("inside if of validator");
                        if (double.parse(value) <=
                            Utility().multiplyBy1Point2(
                                createLadderEasyProvider.tickerPrice ?? 0.0)) {
                          print("insdie this0");
                          createLadderEasyProvider.targetErrorText =
                              "Target Can not be less then 1.2 times of current price";
                          // return "Can't be less then 1.2 times of current price";
                        }
                      }
                      return null;
                    },
                  ),
                  (createLadderEasyProvider.targetErrorText == "")
                      ? Container()
                      : Text(
                          createLadderEasyProvider.targetErrorText,
                        )
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        rangeForParametersTarget(context),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Initial Buy Quantity",
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextField(
                    controller: createLadderEasyProvider
                        .initialBuyQuantityTextEditingController,
                    borderRadius: 5,
                    isFilled: true,
                    maxLength: 9,
                    counterText: "",
                    elevation: 0,
                    isLabelEnabled: false,
                    borderWidth: 1,
                    fillColor: Colors.transparent,
                    contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                    onChanged: (value) {
                      createLadderEasyProvider
                          .validateInitialBuyQuantityValue(value);
                    },
                    borderColor: Colors.white,
                    labelText: "Enter Initial Buy Quantity",
                    hintText: "Enter Initial Buy Quantity",
                    overrideHintText: true,
                    focusedBorderColor: Colors.white,
                    isPasswordField: false,
                    trailing: Icon(
                      Icons.check_circle,
                      color: (createLadderEasyProvider
                              .enableInitialBuyQuantityButton)
                          ? Colors.green
                          : Colors.white,
                      size: 25,
                    ),
                    isEnabled: true,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isNotEmpty && value != "") {
                        if (int.parse(value) >
                            Utility().calculateInitialBuyQuantityMaxValue(
                              createLadderEasyProvider.targetValue,
                              createLadderEasyProvider.tickerPrice!,
                              createLadderEasyProvider.priorCashAllocation!,
                              createLadderEasyProvider.tickerPrice!,
                            )) {
                          createLadderEasyProvider.initialBuyErrorText =
                              "Invalid Initial Buy Quantity";
                        }
                      }
                      return null;
                    },
                  ),
                  (createLadderEasyProvider.initialBuyErrorText == "")
                      ? Container()
                      : Text(
                          createLadderEasyProvider.initialBuyErrorText,
                        )
                ],
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        rangeForParametersInitialBuyQuantity(),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Number of Steps Above",
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextField(
                    controller: createLadderEasyProvider
                        .numberOfStepsAboveTextEditingController,
                    borderRadius: 5,
                    isFilled: true,
                    maxLength: 4,
                    elevation: 0,
                    counterText: "",
                    isLabelEnabled: false,
                    borderWidth: 1,
                    fillColor: Colors.transparent,
                    contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                    onChanged: (value) {
                      if (createLadderEasyProvider
                              .numberOfStepsAboveTextEditingController.text !=
                          "") {
                        if (int.parse(createLadderEasyProvider
                                    .numberOfStepsAboveTextEditingController
                                    .text) <=
                                0 ||
                            int.parse(createLadderEasyProvider
                                    .numberOfStepsAboveTextEditingController
                                    .text) >
                                createLadderEasyProvider
                                    .initialBuyQuantityValue) {
                          createLadderEasyProvider.numberOfStepAboveErrorText =
                              "Invalid number of steps above";
                        } else {
                          createLadderEasyProvider.numberOfStepAboveErrorText =
                              "";
                          createLadderEasyProvider
                              .enableNumberOfStepsAboveButton = true;
                          createLadderEasyProvider.numberOfStepsAboveValue =
                              int.parse(createLadderEasyProvider
                                  .numberOfStepsAboveTextEditingController
                                  .text);
                        }
                      } else {
                        createLadderEasyProvider.numberOfStepAboveErrorText =
                            "";
                        createLadderEasyProvider
                            .enableNumberOfStepsAboveButton = false;
                      }
                      createLadderEasyProvider.updateCheckbox = false;
                    },
                    borderColor: Colors.white,
                    labelText: "Enter Number of Steps Above",
                    hintText: "Enter Number of Steps Above",
                    overrideHintText: true,
                    focusedBorderColor: Colors.white,
                    isPasswordField: false,
                    trailing: Icon(
                      Icons.check_circle,
                      color: (createLadderEasyProvider
                              .enableNumberOfStepsAboveButton)
                          ? Colors.green
                          : Colors.white,
                      size: 25,
                    ),
                    isEnabled: true,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      return null;
                    },
                  ),
                  (createLadderEasyProvider.numberOfStepAboveErrorText == "")
                      ? Container()
                      : Text(
                          createLadderEasyProvider.numberOfStepAboveErrorText,
                        )
                ],
              ),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        rangeForParameterNa(),
      ],
    );
  }

  Widget buildCheckBoxAndSaveLadderButton(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            SizedBox(
              width: 30,
              height: 30,
              child: Checkbox(
                tristate: true, // Example with tristate
                value: createLadderEasyProvider.updateCheckbox,
                activeColor: Colors.blue,
                fillColor:
                    MaterialStateColor.resolveWith((states) => Colors.blue),
                onChanged: (bool? newValue) {
                  createLadderEasyProvider.updateCheckbox = newValue ?? false;

                  if (createLadderEasyProvider.updateCheckbox) {
                    createLadderEasyProvider.calculateLadderParameter(context);
                  }
                },
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            const Text(
              "Note : Update value by clicking the checkbox!",
            )
          ],
        ),
        SizedBox(
          height: (createLadderEasyProvider.updateCheckbox) ? 10 : 0,
        ),
        (createLadderEasyProvider.updateCheckbox)
            ? ElevatedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFF0099CC),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  side: const BorderSide(
                    color: Color(0xFF0099CC),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return saveLadderAlertDialog("Save the ladder?", context);
                    },
                  ).then((dialogBoxResponse) {
                    if (dialogBoxResponse == "ladderCreated") {
                      createLadderEasyProvider.refreshLadderValues();

                      if (createLadderEasyProvider
                          .ladderDetailsList.isNotEmpty) {
                        createLadderEasyProvider.ladderDetailsList.removeAt(0);
                      }

                      if (createLadderEasyProvider
                          .ladderDetailsList.isNotEmpty) {
                        createLadderEasyProvider.tickerId =
                            createLadderEasyProvider
                                .ladderDetailsList[0].ladTickerId!
                                .toString();
                        createLadderEasyProvider.ticker =
                            createLadderEasyProvider
                                .ladderDetailsList[0].ladTicker!;
                        createLadderEasyProvider.tickerPrice = double.parse(
                            createLadderEasyProvider
                                .ladderDetailsList[0].ladInitialBuyPrice!
                                .replaceAll(",", ""));
                        createLadderEasyProvider.initialBuyPrice = double.parse(
                            createLadderEasyProvider
                                .ladderDetailsList[0].ladInitialBuyPrice!
                                .replaceAll(",", ""));
                        createLadderEasyProvider.priorCashAllocation =
                            double.parse(createLadderEasyProvider
                                .ladderDetailsList[0].ladCashAllocated!
                                .replaceAll(",", ""));
                      } else {
                        tradeMainProvider.updateTabBarIndex = 1;
                        navigationProvider.selectedIndex = 1;
                      }
                    }
                  }).catchError((err) {
                    print(err);
                  });
                },
                child: const Text(
                  'Save Ladder',
                  textAlign: TextAlign.center,
                ),
              )
            : Container()
      ],
    );
  }

  Widget buildBottomLabelSection(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Target",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  (createLadderEasyProvider.targetValue == 0.0)
                      ? "0.0"
                      : Utility.amountFormat(
                          createLadderEasyProvider.targetValue),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Initial Buy Quantity",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  createLadderEasyProvider.initialBuyQuantityValue.toString(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Initial Buy Cash",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  (createLadderEasyProvider.initialBuyCash == 0.0)
                      ? "0.0"
                      : Utility.amountFormat(
                          createLadderEasyProvider.initialBuyCash),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 2,
              child: Text(
                "Calculated Number of Steps Above",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  createLadderEasyProvider.numberOfStepsAboveValue
                      .toStringAsFixed(2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 2,
              child: Text(
                "Calculated Number of Steps Below",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  createLadderEasyProvider.numberOfStepsBelow
                      .toStringAsFixed(2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Step Size",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  createLadderEasyProvider.stepSizeValue.toStringAsFixed(2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Default buy sell quantity",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  createLadderEasyProvider.buySellQuantityValue
                      .toStringAsFixed(2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Cash Needed",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  (createLadderEasyProvider.cashNeeded == 0.0)
                      ? "0.0"
                      : Utility.amountFormat(
                          createLadderEasyProvider.cashNeeded),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "Final Cash Allocation",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  (createLadderEasyProvider.finalCashAllocation == 0.0)
                      ? "0.0"
                      : Utility.amountFormat(
                          createLadderEasyProvider.finalCashAllocation),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 25,
        ),
      ],
    );
  }

  Widget saveLadderAlertDialog(String msg, BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  msg,
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () async {
                        if (createLadderEasyProvider.targetTextEditingController.text != "" &&
                            createLadderEasyProvider
                                    .initialBuyQuantityTextEditingController
                                    .text !=
                                "" &&
                            createLadderEasyProvider
                                    .numberOfStepsAboveTextEditingController
                                    .text !=
                                "") {
                          createLadderEasyProvider.createLadderRequest(context);
                        }
                      },
                      child: const Text(
                        "Save",
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
