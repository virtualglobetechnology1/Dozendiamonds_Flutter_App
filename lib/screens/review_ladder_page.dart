import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/components/helper.dart';
import 'package:dozen_diamond/functions/num_formatting.dart';
import 'package:dozen_diamond/models/api_models/get_user_remaining_amount_request.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

import 'package:dozen_diamond/models/review_stock_model.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/api_models/get_review_purchase_request.dart';
import '../models/api_models/get_stocks_allocated_amount_request.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/edit_recommended_dialog1.dart';
// import '../widgets/help_dialog_box.dart';

class ReviewLadderPage extends StatefulWidget {
  const ReviewLadderPage({Key? key}) : super(key: key);

  @override
  State<ReviewLadderPage> createState() => _ReviewLadderPageState();
}

class _ReviewLadderPageState extends State<ReviewLadderPage> {
  bool allSelectedStockLadderExist = false;
  bool editLadder = false;
  var minimumPrice = 0.0;
  bool activeLadderExist = false;
  bool inactiveLadderExist = false;
  List<String> ladderFilter = ["Both", "Active ladder", "Inactive ladder"];
  String? selectedLadderFilter;
  int remainingAmount = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getUserRemainingAmount();
    selectedLadderFilter = ladderFilter[0];

    Future.delayed(Duration.zero).then((value) async {
      await getReviewPuchase();
    });
    getAllSelectedStockLadderExist();
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void _getUserRemainingAmount() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getUserRemainingAmount(GetUserRemainingAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        try {
          if (mounted) {
            setState(() {
              isLoading = false;

              remainingAmount = res!.data!;
              print("trackRecord:$remainingAmount");
            });
          }
        } catch (e) {
          print("Error of getting user remaining Amount ${e.toString()}");
        }
      });
    });
  }

  Future<void> getAllSelectedStockLadderExist() async {
    ApiDataProvider().allStockLadderExist().then((value) {
      if (value!.status!) {
        allSelectedStockLadderExist = value.isAllSelectedStockLadExist!;
      } else {
        allSelectedStockLadderExist = false;
      }
      _updateState();
    });
  }

  Future<void> refreshReviewAllocation() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getStocksAllocatedAmountList(GetStocksAllocatedAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        getReviewPuchase();
      });
    });
  }

  Future<void> getReviewPuchase() async {
    try {
      reviewStockList.clear();
      progressbar(context);
      final pref = await SharedPreferences.getInstance();
      final response =
          await ApiDataProvider().getReviewPurchase(GetReviewPurchaseRequest(
        regId: pref.getInt("reg_id") ?? 0,
      ));
      if (response != null && response.data != null) {
        int ladderCount = 0;
        for (var i = 0; i < response.data!.length; i++) {
          ladderCount++;
          TextEditingController allocatedAmountController =
              TextEditingController(
                  text: numToComma(double.tryParse(
                          response.data?[i].ladCashInitialAllocated ?? "0.0") ??
                      0.0));
          if (response.data![i].isNewLadder!) {
            inactiveLadderExist = true;
            Map<String, dynamic> calculatedLadderData = calculate(
                double.parse(response.data![i].ladCashInitialAllocated!),
                double.parse(response.data![i].ladTargetPrice!),
                double.parse(response.data![i].currentPrice!),
                0,
                double.parse(response.data![i].ladMinimumPrice ?? "0.0"),
                response.data![i].ladMarketOrder ?? true);
            // print("Mixer: ${calculatedLadderData['ladStepSize'].runtimeType}");

            reviewStockList.add(
              ReviewStocksModel(
                  allocatedAmountController: allocatedAmountController,
                  currentPrice: response.data![i].currentPrice!,
                  isNewLadder: response.data![i].isNewLadder,
                  ladCashInitialAllocated:
                      response.data![i].ladCashInitialAllocated,
                  ladCashGainForInitialPurchase:
                      calculatedLadderData['ladCashGainForInitialPurchase'],
                  ladMarketOrder: response.data![i].ladMarketOrder,
                  ladInitialBuyQuantity:
                      calculatedLadderData['ladInitialBuyQuantity'],
                  ladDefaultBuySellQuantity:
                      calculatedLadderData['ladDefaultBuySellQuantity'],
                  ladMinimumPrice:
                      double.parse(response.data![i].ladMinimumPrice ?? "0")
                          .toStringAsFixed(0),
                  ladStepSize: calculatedLadderData['ladStepSize'],
                  ladTargetPrice:
                      double.parse(response.data![i].ladTargetPrice!)
                          .toStringAsFixed(0),
                  ladInitialPurchasePrice:
                      calculatedLadderData['ladInitialPurchasePrice'],
                  ladStockName: response.data![i].ladStockName,
                  ladMaxPurchaseCashGain:
                      calculatedLadderData['ladMaxPurchaseCashGain'],
                  ladCashNeeded: calculatedLadderData['ladCashNeeded'],
                  userId: response.data![i].userId),
            );
          } else {
            activeLadderExist = true;
            reviewStockList.add(
              ReviewStocksModel(
                allocatedAmountController: allocatedAmountController,
                createdAt: response.data![i].createdAt,
                currentPrice: response.data![i].currentPrice,
                isNewLadder: response.data![i].isNewLadder,
                ladCashInitialAllocated:
                    response.data![i].ladCashInitialAllocated,
                ladCashNeeded: response.data![i].ladCashNeeded,
                ladCashGainForAllStock:
                    response.data![i].ladCashGainForAllStock,
                ladCashGainForNewStock:
                    response.data![i].ladCashGainForNewStock,
                ladCreatedAt: response.data![i].ladCreatedAt,
                ladDefaultBuySellQuantity:
                    response.data![i].ladDefaultBuySellQuantity,
                ladId: response.data![i].ladId,
                ladInitialBuyQuantity: response.data![i].ladInitialBuyQuantity,
                ladCashGainForInitialPurchase:
                    response.data![i].ladCashGainForInitialPurchase,
                ladInitialPurchasePrice:
                    response.data![i].ladInitialPurchasePrice,
                ladLadderName: response.data![i].ladLadderName,
                ladMarketOrder: response.data![i].ladMarketOrder,
                ladAvailableCash: response.data![i].ladAvailableCash,
                ladMaxPurchaseCashGain:
                    response.data![i].ladMaxPurchaseCashGain,
                ladMinimumPrice: response.data![i].ladMinimumPrice,
                ladReinvestProfit: response.data![i].ladReinvestProfit,
                ladStatus: response.data![i].ladStatus,
                ladStepSize: response.data![i].ladStepSize,
                ladStockName: response.data![i].ladStockName,
                ladStocksBoughtAfterInitalPurchase:
                    response.data![i].ladStocksBoughtAfterInitalPurchase,
                ladTargetPrice: response.data![i].ladTargetPrice,
                ladTradingStatus: response.data![i].ladTradingStatus,
                ladderExist: response.data![i].ladderExist,
                updatedAt: response.data![i].updatedAt,
                userId: response.data![i].userId,
              ),
            );
          }
        }

        if (mounted) {
          setState(() {
            Navigator.of(context).pop();
          });
        }
      }
    } catch (e) {}
  }
  //we have replaced these function with other function in a functions/num_formatting.dart file
  // String amountToInrFormat(double amount) {
  //   return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
  // }

  Map<String, dynamic> calculate([
    double allocatedCash = 0.0,
    double targetPrice = 0.0,
    double _firstPurchasePrice = 0.0,
    int defaultBuySellQty = 0,
    double minimumPrice = 0.0,
    bool marketOrder = true,
  ]) {
    // final targetPrice = double.tryParse(widget.tE.trim()) ?? 0.0;
    // final targetPrice =
    // double.tryParse(targetPriceEditingController.text) ?? 0.0;
    try {
      double k = targetPrice / _firstPurchasePrice;

      int _initialBuyQty =
          ((allocatedCash / _firstPurchasePrice) * ((2 * k - 2) / (2 * k - 1)))
              .floor();

      int _defaultBuySellQty = defaultBuySellQty != 0
          ? defaultBuySellQty
          : (_initialBuyQty / 10).floor();

      int _noOfStepsAbovePurchasePrice =
          (_initialBuyQty / _defaultBuySellQty).floor();

//  int  _buySellQty = (_initialBuyQty / _noOfStepsAbovePurchasePrice).floor();

      double _stepSize =
          (targetPrice - _firstPurchasePrice) / _noOfStepsAbovePurchasePrice;

      int _noOfStepsBelowPurchasePrice =
          ((_firstPurchasePrice - minimumPrice) / _stepSize).floor();

      double _avgPrice = (_firstPurchasePrice + minimumPrice) / 2;

      int _noOfStocksAfterFirstPurchase =
          _noOfStepsBelowPurchasePrice * _defaultBuySellQty;

      double _cashForLadder = _noOfStocksAfterFirstPurchase * _avgPrice;

      double _initialPurchaseCost = _firstPurchasePrice * _initialBuyQty;

      double _maxPurchaseCost = _initialPurchaseCost + _cashForLadder;
      return {
        "ladAvailableCash": allocatedCash.toString(),
        "ladInitialBuyQuantity": _initialBuyQty,
        "ladCashGainForInitialPurchase": _initialPurchaseCost.toString(),
        "ladInitialPurchasePrice": _firstPurchasePrice.toString(),
        "ladMaxPurchaseCashGain": _maxPurchaseCost.toString(),
        "ladStepSize": _stepSize.toString(),
        "ladTargetPrice": targetPrice.toString(),
        "ladDefaultBuySellQuantity": _defaultBuySellQty,
        "ladMinimumPrice": minimumPrice.toString(),
        "ladMarketOrder": marketOrder,
        "ladCashNeeded": _cashForLadder.toString()
      };
    } catch (e) {
      rethrow;
    }
  }

  final List<ReviewStocksModel> reviewStockList = [];

  void onAllStockPressedfun() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BottomNavigationbar(),
      ),
    );
  }

  Widget header(String title, String button) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          // width: MediaQuery.of(context).size.width * 0.6,
          margin:
              const EdgeInsets.only(left: 10, top: 20, right: 0, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
            ),
          ),
        ),
        Container(
          child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
            onChanged: (String? value) {
              selectedLadderFilter = value;
              _updateState();
            },
            dropdownColor: Colors.black,
            value: selectedLadderFilter,
            items: ladderFilter
                .map((ladderType) => DropdownMenuItem<String>(
                      child: Text(ladderType),
                      value: ladderType,
                    ))
                .toList(),
          )),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(5)),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          height: 45,
        ),
      ],
    );
  }

  Widget checkBox(bool values, void Function(bool?)? onChanges) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: 20,
        height: 20,
        child: Theme(
          data: ThemeData(unselectedWidgetColor: Colors.white),
          child: Checkbox(
            value: values,
            onChanged: onChanges,
          ),
        ),
      ),
    );
  }

  Widget validatorAlertDialog(String msg,
      {bool enableProceed = false, int index = 0}) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      content: Container(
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
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  // debugPrint("horse");
                  // if (enableProceed) {
                  //   setState(() {
                  //     reviewStockList[index].highlightTargetPrice = true;
                  //   });
                  // }
                },
                child: const Text(
                  "Ok",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget textfeilds(int index, bool targethighlight, String? targetPrice,
      Color color, bool enabled) {
    return Container(
      margin: const EdgeInsets.only(left: 5),
      width: double.infinity,
      height: 25,
      child: Text(
          // controller: reviewStockList[index].targetPriceEditingController,
          targetPrice!),
    );
  }

  final cellWidth = 100.0;
  final cellheight = 30.0;

  Widget tableContent() {
    return ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        primary: false,
        shrinkWrap: true,
        itemCount: reviewStockList.length,
        itemBuilder: (context, index) {
          if (selectedLadderFilter == "Both" ||
              (selectedLadderFilter == "Active ladder" &&
                  !reviewStockList[index].isNewLadder!) ||
              (selectedLadderFilter == "Inactive ladder" &&
                  reviewStockList[index].isNewLadder!)) {
            return Container(
              width: cellWidth * 7,
              margin: EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                width: 1,
                color: Colors.white54,
              ))),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Name',
                            maxLines: 1,
                            // textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          '${reviewStockList[index].ladStockName}',
                          maxLines: 1,
                          // textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Current price',
                            // textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(
                                  reviewStockList[index].currentPrice ??
                                      "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Allocated amount',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Container(
                          height: cellheight,
                          width: cellWidth,
                          constraints: BoxConstraints(
                              minWidth: cellWidth,
                              maxHeight:
                                  MediaQuery.of(context).size.width * 0.5),
                          child: TextFormField(
                            controller: reviewStockList[index]
                                .allocatedAmountController,
                            onChanged: (newValue) {
                              Map<String, dynamic> updatedValues;
                              double secondValue =
                                  double.parse(newValue.replaceAll(",", ""));
                              if (secondValue > (remainingAmount)) {
                                Fluttertoast.showToast(
                                    msg: "You dont have enough amount");
                              }
                              if (reviewStockList[index].isNewLadder!) {
                                updatedValues = calculate(
                                    double.parse(newValue),
                                    double.parse(
                                        reviewStockList[index].ladTargetPrice!),
                                    double.parse(
                                        reviewStockList[index].currentPrice!),
                                    0,
                                    double.tryParse(reviewStockList[index]
                                                .ladMinimumPrice ??
                                            "0.0") ??
                                        0.0,
                                    true);
                              } else {
                                updatedValues = calculate(
                                    double.parse(newValue),
                                    double.parse(
                                        reviewStockList[index].ladTargetPrice!),
                                    double.parse(reviewStockList[index]
                                        .ladInitialPurchasePrice!),
                                    0,
                                    0,
                                    true);
                              }
                              reviewStockList[index].ladCashInitialAllocated =
                                  newValue;
                              reviewStockList[index]
                                      .ladCashGainForInitialPurchase =
                                  updatedValues[
                                      'ladCashGainForInitialPurchase'];
                              reviewStockList[index].ladInitialBuyQuantity =
                                  updatedValues['ladInitialBuyQuantity'];
                              reviewStockList[index].ladDefaultBuySellQuantity =
                                  updatedValues['ladDefaultBuySellQuantity'];
                              reviewStockList[index].ladCashNeeded =
                                  updatedValues['ladCashNeeded'];
                              reviewStockList[index].ladStepSize =
                                  updatedValues['ladStepSize'];
                              reviewStockList[index].ladInitialPurchasePrice =
                                  updatedValues['ladInitialPurchasePrice'];
                              reviewStockList[index].ladMaxPurchaseCashGain =
                                  updatedValues['ladMaxPurchaseCashGain'];
                              _updateState();
                            },
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                            keyboardType: TextInputType.number,
                            // inputFormatters: <TextInputFormatter>[
                            //   FilteringTextInputFormatter.allow(
                            //       RegExp(r'^[0-9,\.]+$')),
                            //   // Add the formatter below to allow commas and format numbers
                            //   NumberToCurrencyFormatter(),

                            //   // MaxValueFormatter(
                            //   //   1000,
                            //   //   (maxValue) {
                            //   //     // Display a SnackBar when the entered value exceeds 1000
                            //   //     ScaffoldMessenger.of(context).showSnackBar(
                            //   //       SnackBar(
                            //   //         content: Text(
                            //   //             'Please enter a value less than or equal to $maxValue.'),
                            //   //       ),
                            //   //     );
                            //   //   },
                            //   // ),
                            // ],
                            decoration: InputDecoration(
                              errorStyle: const TextStyle(
                                color: Colors.white,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 0.7,
                                  color: Colors.white,
                                  // color: targethighlight ? Colors.red : Colors.white,
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 0.7,
                                  color: Colors.white,
                                ),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 1,
                                  color: Colors.white,
                                ),
                              ),
                              hintStyle: const TextStyle(color: Colors.white),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 0,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Market order',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        checkBox(
                            reviewStockList[index].ladMarketOrder!, (p0) {}),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Initial purchase price',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(reviewStockList[index]
                                      .ladInitialPurchasePrice ??
                                  "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Target price',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(
                                  reviewStockList[index].ladTargetPrice ??
                                      "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Minimum price',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(
                                  reviewStockList[index].ladMinimumPrice ??
                                      "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Initial buy quantity',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToComma(
                              reviewStockList[index].ladInitialBuyQuantity ??
                                  "0.0"),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Default Buy/Sell qty.',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToComma(reviewStockList[index]
                                  .ladDefaultBuySellQuantity ??
                              "0.0"),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Step size',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(
                                  reviewStockList[index].ladStepSize ??
                                      "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Maximum purchase cost',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(reviewStockList[index]
                                      .ladMaxPurchaseCashGain ??
                                  "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Initial purchase cost',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(reviewStockList[index]
                                      .ladCashGainForInitialPurchase ??
                                  "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Cash for ladder',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Text(
                          numToCurrency(double.tryParse(
                                  reviewStockList[index].ladCashNeeded ??
                                      "0.0") ??
                              0.0),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (reviewStockList[index].isNewLadder!)
                          Expanded(
                              child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Click",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: InkWell(
                                  onTap: () {
                                    // final enteredTp =
                                    //     reviewStockList[index].ladTargetPrice;
                                    // final enteredIpp =
                                    //     reviewStockList[index].ladInitialPurchasePrice;
                                    // final iPP = double.tryParse(enteredIpp!) ?? 0.0;
                                    // final cP = double.tryParse(
                                    //         reviewStockList[index].currentPrice!) ??
                                    //     0.0;

                                    // final isMO = reviewStockList[index].ladMarketOrder;

                                    // final tP = double.tryParse(enteredTp!) ?? 0.0;
                                    // if (_targetPriceHighLightCell)

                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          if (reviewStockList[index]
                                              .isNewLadder!) {
                                            return EditRecommendedDialog(
                                              symSecurityId:
                                                  reviewStockList[index]
                                                      .ladStockName!,
                                              stockName: reviewStockList[index]
                                                  .ladStockName!,
                                              tE: reviewStockList[index]
                                                  .ladTargetPrice!,
                                              initialPurchasePrice:
                                                  reviewStockList[index]
                                                      .ladInitialPurchasePrice,
                                              currentStockPrice:
                                                  reviewStockList[index]
                                                      .currentPrice!,
                                              allocatedCash: double.parse(
                                                  reviewStockList[index]
                                                      .ladCashInitialAllocated!),
                                              isMarketOrder:
                                                  reviewStockList[index]
                                                      .ladMarketOrder,
                                              minimumPriceForUpdateLadder: 0,
                                              updateLadder: true,
                                              editLadder: false,
                                              newLadder: true,
                                            );
                                          } else {
                                            return EditRecommendedDialog(
                                                symSecurityId:
                                                    reviewStockList[index]
                                                        .ladStockName!,
                                                newLadder: false,
                                                tE: reviewStockList[index]
                                                    .ladTargetPrice!,
                                                currentStockPrice:
                                                    reviewStockList[index]
                                                        .currentPrice!,
                                                allocatedCash: double.parse(
                                                    reviewStockList[index]
                                                        .ladCashInitialAllocated!),
                                                setDefaultBuySellQty:
                                                    reviewStockList[index]
                                                        .ladDefaultBuySellQuantity,
                                                stockName: reviewStockList[index]
                                                    .ladStockName!,
                                                initialPurchasePrice:
                                                    reviewStockList[index]
                                                        .ladInitialPurchasePrice,
                                                minimumPriceForUpdateLadder:
                                                    double.parse(
                                                        reviewStockList[index]
                                                            .ladMinimumPrice!),
                                                updateLadder: true,
                                                editLadder: true,
                                                updateLadderList: () {},
                                                ladStatus: reviewStockList[index]
                                                    .ladStatus,
                                                ladderId:
                                                    reviewStockList[index].ladId,
                                                isMarketOrder: reviewStockList[index].ladMarketOrder,
                                                ladderName: reviewStockList[index].ladLadderName);
                                          }
                                        }).then((value) {
                                      refreshReviewAllocation();
                                      getAllSelectedStockLadderExist();
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.centerRight,
                                    width: double.infinity,
                                    height: double.infinity,
                                    child: Image.asset(
                                      "lib/assets/icons/ladder4.png",
                                      height: 27,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                "   to create ladder",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                            ],
                          )),
                        if (!reviewStockList[index].isNewLadder!)
                          Expanded(
                              child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Click",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                              SizedBox(
                                height: 40,
                                width: 40,
                                child: InkWell(
                                  onTap: () {
                                    // final enteredTp =
                                    //     reviewStockList[index].ladTargetPrice;
                                    // final enteredIpp =
                                    //     reviewStockList[index].ladInitialPurchasePrice;
                                    // final iPP = double.tryParse(enteredIpp!) ?? 0.0;
                                    // final cP = double.tryParse(
                                    //         reviewStockList[index].currentPrice!) ??
                                    //     0.0;

                                    // final isMO = reviewStockList[index].ladMarketOrder;

                                    // final tP = double.tryParse(enteredTp!) ?? 0.0;
                                    // if (_targetPriceHighLightCell)

                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          if (reviewStockList[index]
                                              .isNewLadder!) {
                                            return EditRecommendedDialog(
                                              symSecurityId:
                                                  reviewStockList[index]
                                                      .ladStockName!,
                                              stockName: reviewStockList[index]
                                                  .ladStockName!,
                                              tE: reviewStockList[index]
                                                  .ladTargetPrice!,
                                              initialPurchasePrice:
                                                  reviewStockList[index]
                                                      .ladInitialPurchasePrice,
                                              currentStockPrice:
                                                  reviewStockList[index]
                                                      .currentPrice!,
                                              allocatedCash: double.parse(
                                                  reviewStockList[index]
                                                      .ladCashInitialAllocated!),
                                              isMarketOrder:
                                                  reviewStockList[index]
                                                      .ladMarketOrder,
                                              minimumPriceForUpdateLadder: 0,
                                              updateLadder: true,
                                              editLadder: false,
                                              newLadder: true,
                                            );
                                          } else {
                                            return EditRecommendedDialog(
                                                symSecurityId:
                                                    reviewStockList[index]
                                                        .ladStockName!,
                                                newLadder: false,
                                                tE: reviewStockList[index]
                                                    .ladTargetPrice!,
                                                currentStockPrice:
                                                    reviewStockList[index]
                                                        .currentPrice!,
                                                allocatedCash: double.parse(
                                                    reviewStockList[index]
                                                        .ladCashInitialAllocated!),
                                                setDefaultBuySellQty:
                                                    reviewStockList[index]
                                                        .ladDefaultBuySellQuantity,
                                                stockName: reviewStockList[index]
                                                    .ladStockName!,
                                                initialPurchasePrice:
                                                    reviewStockList[index]
                                                        .ladInitialPurchasePrice,
                                                minimumPriceForUpdateLadder:
                                                    double.parse(
                                                        reviewStockList[index]
                                                            .ladMinimumPrice!),
                                                updateLadder: true,
                                                editLadder: true,
                                                updateLadderList: () {},
                                                ladStatus: reviewStockList[index]
                                                    .ladStatus,
                                                ladderId:
                                                    reviewStockList[index].ladId,
                                                isMarketOrder: reviewStockList[index].ladMarketOrder,
                                                ladderName: reviewStockList[index].ladLadderName);
                                          }
                                        }).then((value) {
                                      refreshReviewAllocation();
                                      getAllSelectedStockLadderExist();
                                    });
                                  },
                                  child: Container(
                                    alignment: Alignment.centerRight,
                                    width: double.infinity,
                                    height: double.infinity,
                                    child: Image.asset(
                                      "lib/assets/icons/ladder4.png",
                                      height: 27,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                "   to edit ladder",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17),
                              ),
                            ],
                          )),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Container();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            // Padding(
            //   padding: const EdgeInsets.only(top: 60.0),
            //   child:
            Container(
              margin: const EdgeInsets.only(top: 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  header("Review ladder", "Reset ladder"),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      primary: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.0),
                            child: Divider(
                              thickness: 1,
                              color: Colors.white24,
                            ),
                          ),
                          // const SizedBox(
                          //   height: 10,
                          // ),
                          SizedBox(
                              // height:
                              //     MediaQuery.of(context).size.height - 320,
                              // width: cellWidth * 7,
                              child: tableContent()),

                          if (selectedLadderFilter == "Inactive ladder" &&
                              !inactiveLadderExist)
                            Text("No Inactive ladder"),
                          if (selectedLadderFilter == "Active ladder" &&
                              !activeLadderExist)
                            Text("No active ladder"),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            backgroundColor: Color(0xFF0099CC),
                          ),
                          onPressed: (() {
                            {
                              Navigator.of(context).pop();
                            }
                          }),
                          child: const Text(
                            "Review Allocation",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: allSelectedStockLadderExist
                                  ? Colors.green
                                  : Colors.grey),
                          onPressed: (() {
                            {
                              if (allSelectedStockLadderExist) {
                                Navigator.of(context)
                                    .pushReplacement(MaterialPageRoute(
                                  builder: (context) => BottomNavigationbar(
                                    enableBackButton: false,
                                    enableMenuButton: true,
                                    switchIndex: 3,
                                    goToIndex: 0,
                                  ),
                                ));
                              } else {
                                Fluttertoast.showToast(
                                    msg:
                                        "Create ladder for all selected stocks to start trading!");
                              }
                            }
                          }),
                          child: const Text(
                            "Start trading",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            // ),
            const CustomAppBar()
          ],
        ),
      ),
    );
  }
}

class MaxValueFormatter extends TextInputFormatter {
  final double maxValue;
  final Function(double) onExceedMaxValue;

  MaxValueFormatter(this.maxValue, this.onExceedMaxValue);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Parse the entered value as a double
    double enteredValue = double.tryParse(newValue.text) ?? 0.0;

    // Check if the entered value is greater than the maximum allowed value
    if (enteredValue > maxValue) {
      // If it is greater, set the value to the maximum allowed value
      enteredValue = maxValue;

      // Show a SnackBar with a message
      onExceedMaxValue(maxValue);
    }

    // Return the updated TextEditingValue
    return TextEditingValue(
      text: enteredValue.toString(),
      selection: newValue.selection,
    );
  }
}
