import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/constants/ladder_data.dart';
import 'package:dozen_diamond/models/api_models/create_ladder_request.dart';
import 'package:dozen_diamond/models/api_models/update_ladder_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../Provider/buy_sell_provider.dart';
import '../models/ladder_list_model.dart';
import 'line_chart_sample4.dart';
import 'stockladder1.dart';

class CurrentStepSize {
  double currentStepSize = 5.0;
}

// const _currentStockPrice = 190.00;

bool _isVisible = true;

var noOfSharesBoughtAndSoldAtEveryStep = 2.0;

class EditRecommendedDialog extends StatefulWidget {
  final String tE;
  final String stockName;
  final String? initialPurchasePrice;
  final String currentStockPrice;
  final bool updateLadder;
  final double minimumPriceForUpdateLadder;
  final String symSecurityId;
  final double allocatedCash;
  final Function? updateLadderList;
  final int? ladderId;
  final String? ladStatus;
  final String? ladderName;
  final bool? editLadder;
  final bool? isMarketOrder;

  const EditRecommendedDialog(
      {Key? key,
      required this.tE,
      this.initialPurchasePrice,
      required this.currentStockPrice,
      required this.allocatedCash,
      required this.stockName,
      this.updateLadder = false,
      this.minimumPriceForUpdateLadder = 0.0,
      this.updateLadderList,
      this.ladderId,
      this.ladStatus,
      this.ladderName,
      required this.symSecurityId,
      required this.editLadder,
      this.isMarketOrder = false})
      : super(key: key);

  @override
  State<EditRecommendedDialog> createState() => _EditRecommendedDialogState();
}

class _EditRecommendedDialogState extends State<EditRecommendedDialog> {
  final CurrentStepSize _currentStepSize = CurrentStepSize();
  var graphicalModeEnable = false;
  final iBQTEditingContoller = TextEditingController();
  final minimumPriceEditingContoller = TextEditingController();
  final targetPriceEditingController = TextEditingController();
  final maxPurchaseCostEditingContoller = TextEditingController();
  final defaultBuySellQtyController = TextEditingController();
  var defaultBuySellQty = 0;
  var _initialBuyQty = 0;
  var minimumPrice = 0.0;
  var _maxPurchaseCost = 0.0;
  var _avgPrice = 0.0;
  var _stepSize = 0.0;
  var _noOfStocksAfterFirstPurchase = 0;
  var _cashForLadder = 0.0;
  var _initialPurchaseCost = 0.0;
  var k = 0.0;
  var _defaultBuySellQuantityAdjustmentDone = false;

  //stockLadder1 variables
  final List<double> _ladderLinesValueAboveCP = [];
  final List<double> _ladderLinesValueBelowCP = [];
  final List<String> _stoocksBoughtSoldQtyAboveCp = [];
  final List<String> _stoocksBoughtSoldQtyBelowCp = [];
  final List<int> _stocksHeldAboveCP = [];
  final List<int> _stocksHeldBelowCP = [];
  var _firstPurchasePrice = 0.0;
  int _noOfStepsAbovePurchasePrice = 0;
  int _buySellQty = 0;
  int _noOfStepsBelowPurchasePrice = 0;
  VoidCallback? _updateSrollToCpCellFunction;

  void updateCpCellSrollFunction(VoidCallback fun) {
    _updateSrollToCpCellFunction = fun;
  }

  void ladderLinesValue() {
    _ladderLinesValueAboveCP.add(_firstPurchasePrice.toDouble());
    var tempSum = _firstPurchasePrice + _stepSize;
    print("celest$_stepSize");
    _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
    for (var i = 1; i < _noOfStepsAbovePurchasePrice; i++) {
      tempSum += _stepSize;
      _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
    }
    var tempSum1 = _firstPurchasePrice - _stepSize;
    _ladderLinesValueBelowCP.add(tempSum1.toDouble());
    for (var i = 1; i < _noOfStepsBelowPurchasePrice; i++) {
      tempSum1 -= _stepSize;
      if (tempSum1 > 0) {
        if (tempSum1 >= minimumPrice) {
          _ladderLinesValueBelowCP.add(tempSum1.toDouble());
        }
      }
    }
    _stocksHeldAboveCP.add(_initialBuyQty.toInt());
    var tempSum2 = _initialBuyQty.toInt() - _buySellQty;

    _stocksHeldAboveCP.insert(0, tempSum2);
    for (var i = 1; i < _noOfStepsAbovePurchasePrice; i++) {
      tempSum2 -= _buySellQty;
      _stocksHeldAboveCP.insert(0, tempSum2);
    }
    var tempSum3 = _initialBuyQty.toInt() + _buySellQty;
    _stocksHeldBelowCP.add(tempSum3);
    for (var i = 1; i < _noOfStepsBelowPurchasePrice; i++) {
      tempSum3 += _buySellQty;
      _stocksHeldBelowCP.add(tempSum3);
    }

    for (var i = 0; i < _ladderLinesValueAboveCP.length; i++) {
      _stoocksBoughtSoldQtyAboveCp.add(defaultBuySellQty.toString());
    }
    for (var i = 0; i < _ladderLinesValueBelowCP.length; i++) {
      _stoocksBoughtSoldQtyBelowCp.add(defaultBuySellQty.toString());
    }
    if (_stocksHeldAboveCP.first < 0) {
      final tempSb = _stocksHeldAboveCP[1].toString();
      _stocksHeldAboveCP.replaceRange(0, 1, [0]);
      _stoocksBoughtSoldQtyAboveCp.replaceRange(0, 1, [tempSb]);
    } else if ((_stocksHeldAboveCP.first != 0 &&
        _stocksHeldAboveCP.first <
            double.parse(_stoocksBoughtSoldQtyAboveCp.first))) {
      _stocksHeldAboveCP.first = 0;
      _stoocksBoughtSoldQtyAboveCp.first = _stocksHeldAboveCP[1].toString();
    }
    final lastLLV = _ladderLinesValueBelowCP.last;
    final result = lastLLV - minimumPrice;
    final halfStepSize = _stepSize / 2;
    if (result > halfStepSize) {
      final tempLastShbcp = _stocksHeldBelowCP.last;
      _stocksHeldBelowCP.add(tempLastShbcp + _buySellQty);
      _stoocksBoughtSoldQtyBelowCp.add(defaultBuySellQty.toString());
      _ladderLinesValueBelowCP.add(minimumPrice);
    }
  }

  @override
  void initState() {
    super.initState();

    targetPriceEditingController.text = widget.tE;
    minimumPriceEditingContoller.text = 0.toString();
    double iPP;
    if (widget.initialPurchasePrice != null) {
      iPP = double.tryParse(widget.initialPurchasePrice!) ?? 0.0;
    } else {
      iPP = 0.0;
    }
    final cP = double.tryParse(widget.currentStockPrice) ?? 0.0;
    if (widget.updateLadder) {
      print("dfkjkkdjf");
      _defaultBuySellQuantityAdjustmentDone = true;
      minimumPriceEditingContoller.text =
          widget.minimumPriceForUpdateLadder.toStringAsFixed(2);
    }
    setState(() {
      _firstPurchasePrice = widget.initialPurchasePrice != null ? iPP : cP;
      final targetPrice = double.tryParse(widget.tE) ?? 0.0;
      k = targetPrice / _firstPurchasePrice;
      _initialBuyQty = ((widget.allocatedCash / _firstPurchasePrice) *
              ((2 * k - 2) / (2 * k - 1)))
          .floor();
      defaultBuySellQty = (_initialBuyQty / 10).floor();
      defaultBuySellQtyController.text = defaultBuySellQty.toString();
      if (defaultBuySellQty < 5) {
        defaultBuySellQty = 5;
      }
      if (widget.updateLadder) {
        _updateLadder(true);
      } else {
        calculate();
      }
    });
  }

  void calculate([bool updateLadder = false]) {
    // final targetPrice = double.tryParse(widget.tE.trim()) ?? 0.0;
    final targetPrice =
        double.tryParse(targetPriceEditingController.text) ?? 0.0;
    print("targetPrice: $targetPrice");
    print("_firstPurchasePrice: $_firstPurchasePrice");
    k = targetPrice / _firstPurchasePrice;
    print("k: $k");
    _initialBuyQty = ((widget.allocatedCash / _firstPurchasePrice) *
            ((2 * k - 2) / (2 * k - 1)))
        .floor();
    print("_initialBuyQty: $_initialBuyQty");
    if (!updateLadder) {
      defaultBuySellQty = (_initialBuyQty / 10).floor();
      print("defaultBuySellQty: $defaultBuySellQty");
    }
    _noOfStepsAbovePurchasePrice = (_initialBuyQty / defaultBuySellQty).floor();
    print("_noOfStepsAbovePurchasePrice: $_noOfStepsAbovePurchasePrice");
    _buySellQty = (_initialBuyQty / _noOfStepsAbovePurchasePrice).floor();
    print("_buySellQty: $_buySellQty");
    _stepSize =
        (targetPrice - _firstPurchasePrice) / _noOfStepsAbovePurchasePrice;
    print("_stepSize: $_stepSize");
    _noOfStepsBelowPurchasePrice =
        ((_firstPurchasePrice - minimumPrice) / _stepSize).floor();
    print("_noOfStepsBelowPurchasePrice: $_noOfStepsBelowPurchasePrice");
    _avgPrice = (_firstPurchasePrice + minimumPrice) / 2;
    print("_avgPrice: $_avgPrice");
    _noOfStocksAfterFirstPurchase =
        _noOfStepsBelowPurchasePrice * defaultBuySellQty;
    print("_noOfStocksAfterFirstPurchase: $_noOfStocksAfterFirstPurchase");
    _cashForLadder = _noOfStocksAfterFirstPurchase * _avgPrice;
    print("area0: $_cashForLadder");
    _initialPurchaseCost = _firstPurchasePrice * _initialBuyQty;
    print("_initialPurchaseCost: $_initialPurchaseCost");
    _maxPurchaseCost = _initialPurchaseCost + _cashForLadder;
    print("_maxPurchaseCost: $_maxPurchaseCost");
    maxPurchaseCostEditingContoller.text = _maxPurchaseCost.toStringAsFixed(2);
    print("maxPurchaseCostEditingContoller: $maxPurchaseCostEditingContoller");
  }

  // void adjustQuantity() {
  //   final adjustInitialBuyQuantity =
  //       _initialBuyQty * widget.allocatedCash / _maxPurchaseCost;
  //   final adjustBuySellQuantity =
  //       defaultBuySellQty * widget.allocatedCash / _maxPurchaseCost;
  //   iBQTEditingContoller.text = adjustInitialBuyQuantity.floor().toString();
  //   _initialBuyQty = adjustInitialBuyQuantity.floor();
  //   defaultBuySellQty = adjustBuySellQuantity.floor();
  //   if (defaultBuySellQty < 5) {
  //     defaultBuySellQty = 5;
  //   }
  //   calculate();
  // }

  void _updateLadder([bool updateLadder = false]) {
    _ladderLinesValueAboveCP.clear();
    _ladderLinesValueBelowCP.clear();
    _stoocksBoughtSoldQtyAboveCp.clear();
    _stoocksBoughtSoldQtyBelowCp.clear();
    _stocksHeldAboveCP.clear();
    _stocksHeldBelowCP.clear();
    calculate(updateLadder);
    ladderLinesValue();
    graphicalModeEnable = false;
    print("game");
    if (_updateSrollToCpCellFunction != null) {
      print("game123");
      _updateSrollToCpCellFunction!();
      Future.delayed(const Duration(milliseconds: 100))
          .then((value) => setState(_updateSrollToCpCellFunction!));
    }
  }

  List<LadderListModel> ladderList = [];

  Widget saveLadderAlertDialog(String msg) {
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
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        debugPrint("horse");
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.red,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        print(":flvadb ifvbasdm");
                        // Navigator.of(context).pop();
                        Navigator.of(context).pop();
                        if (widget.updateLadder && widget.editLadder!) {
                          await ApiDataProvider()
                              .updateLadder(
                            UpdateLadderRequest(
                              ladDefaultBuySellQuantity: defaultBuySellQty,
                              ladInitialBuyQuantity: _initialBuyQty,
                              ladInitialPurchasePrice: _firstPurchasePrice,
                              ladMinimumPrice: minimumPrice,
                              ladTargetPrice: (double.tryParse(
                                      targetPriceEditingController.text) ??
                                  0.0),
                              ladStockName: widget.stockName,
                              ladAllowcatedCash: widget.allocatedCash,
                              ladMaxPurchaseCost: _maxPurchaseCost,
                              ladStocksBoughtAfterInitalPurchase:
                                  defaultBuySellQty.toDouble(),
                              ladCash: _cashForLadder,
                              ladCostForNewStock: (Provider.of<BuySellProvider>(
                                          context,
                                          listen: false)
                                      .diff /
                                  defaultBuySellQty),
                              ladCostForAllStock: (((_initialBuyQty *
                                              Provider.of<BuySellProvider>(
                                                      context,
                                                      listen: false)
                                                  .firstBuyingTrade) +
                                          Provider.of<BuySellProvider>(context,
                                                  listen: false)
                                              .diff) /
                                      _initialBuyQty +
                                  defaultBuySellQty),
                              ladInitialPurchaseCost: _initialPurchaseCost,
                              ladStepSize: _stepSize,
                              ladId: widget.ladderId,
                              ladLadderName: widget.ladderName,
                              ladStatus: "",
                              ladMarketOrder: widget.isMarketOrder,
                            ),
                          )
                              .then((res) {
                            if (res?.status == true) {
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${res?.msg}",
                                  ),
                                ),
                              );
                              widget.updateLadderList!();
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    backgroundColor: Colors.transparent,
                                    content: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                                "${res?.msg}",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                                child: const Text(
                                                  "Ok",
                                                  style: TextStyle(
                                                      color: Colors.cyanAccent),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            }
                          });
                        } else {
                          await ApiDataProvider()
                              .createLadder(
                            CreateLadderRequest(
                              ladDefaultBuySellQuantity: defaultBuySellQty,
                              ladInitialBuyQuantity: _initialBuyQty,
                              ladInitialPurchasePrice: _firstPurchasePrice,
                              ladMinimumPrice: minimumPrice,
                              ladTargetPrice:
                                  (double.tryParse(widget.tE) ?? 0.0),
                              ladStockName: widget.symSecurityId,
                              ladAllowcatedCash: widget.allocatedCash,
                              ladMaxPurchaseCost: _maxPurchaseCost,
                              ladStocksBoughtAfterInitalPurchase:
                                  defaultBuySellQty.toDouble(),
                              ladCash: _cashForLadder,
                              ladCostForNewStock: double.tryParse(
                                      (Provider.of<BuySellProvider>(context,
                                                      listen: false)
                                                  .diff /
                                              defaultBuySellQty)
                                          .toStringAsFixed(2)) ??
                                  0.0,
                              ladCostForAllStock: double.tryParse((((_initialBuyQty *
                                                      Provider.of<BuySellProvider>(
                                                              context,
                                                              listen: false)
                                                          .firstBuyingTrade) +
                                                  Provider.of<BuySellProvider>(
                                                          context,
                                                          listen: false)
                                                      .diff) /
                                              _initialBuyQty +
                                          defaultBuySellQty)
                                      .toStringAsFixed(2)) ??
                                  0.0,
                              ladInitialPurchaseCost: _initialPurchaseCost,
                              ladStepSize: _stepSize,
                              ladMarketOrder: widget.isMarketOrder,
                            ),
                          )
                              .then((res) {
                            print("objectasljdkbgfakd;snf");
                            if (res?.status == true) {
                              Navigator.of(context).pop();

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${res?.msg}",
                                  ),
                                ),
                              );
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    backgroundColor: Colors.transparent,
                                    content: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                                "${res?.msg}",
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                                child: const Text(
                                                  "Ok",
                                                  style: TextStyle(
                                                      color: Colors.cyanAccent),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            }
                          });
                        }
                      },
                      child: const Text(
                        "Save",
                        style: TextStyle(
                          color: Colors.white,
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

  Widget generatedRowWithTextFeild(
      {required String title,
      String? hint,
      TextEditingController? tEC,
      void Function(String)? onSubmit,
      void Function(String)? onChange}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white70,
            fontSize: 16,
          ),
        ),
        SizedBox(
          height: 30,
          width: 80,
          child: TextFormField(
            onChanged: onChange,
            controller: tEC,
            onFieldSubmitted: onSubmit,
            style: const TextStyle(
              color: Colors.white,
            ),
            keyboardType: TextInputType.datetime,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            decoration: InputDecoration(
              hintText: hint,
              errorStyle: const TextStyle(
                color: Colors.white,
              ),
              enabledBorder: const OutlineInputBorder(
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
    );
  }

  Widget generatedRowWithTextFeildaAndButton(String title,
      [String? hint, String? initialValue]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white70,
            fontSize: 16,
          ),
        ),
        Row(
          children: [
            SizedBox(
              height: 30,
              width: 80,
              child: TextFormField(
                onFieldSubmitted: (value) {
                  setState(() {
                    _currentStepSize.currentStepSize = double.parse(value);
                    _isVisible = false;
                  });
                  Future.delayed(const Duration(milliseconds: 300)).then((_) {
                    setState(() {
                      _isVisible = true;
                    });
                  });
                },
                style: const TextStyle(
                  color: Colors.white,
                ),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: hint,
                  errorStyle: const TextStyle(
                    color: Colors.white,
                  ),
                  enabledBorder: const OutlineInputBorder(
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
        )
      ],
    );
  }

  Widget generatedRowWithPlusMinusContainer(String title,
      [String? hint, String? initialValue]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            // textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: Colors.blueAccent,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // InkWell(
              //   onTap: () {
              //     setState(() {
              //       defaultBuySellQty--;
              //       defaultBuySellQtyController.text =
              //           defaultBuySellQty.toString();
              //     });
              //   },
              //   child: const Padding(
              //     padding: EdgeInsets.fromLTRB(5, 5, 5, 4),
              //     child: Icon(
              //       Icons.remove,
              //       color: Colors.white,
              //       size: 22,
              //     ),
              //   ),
              // ),
              Container(
                // height: 30,
                // width: 100,
                constraints: BoxConstraints(maxWidth: 100),
                // padding: const EdgeInsets.fromLTRB(5, 5, 5, 4),
                decoration: const BoxDecoration(
                  border: Border.symmetric(
                    vertical: BorderSide(
                      width: 1,
                      style: BorderStyle.solid,
                      color: Colors.blue,
                    ),
                  ),
                ),
                child: TextFormField(
                  controller: defaultBuySellQtyController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    NumericalRangeFormatter(
                        max: _initialBuyQty.toDouble(), min: minimumPrice),
                  ],
                  onChanged: (value) {
                    if (int.tryParse(value)! <= _initialBuyQty &&
                        int.tryParse(value)! >= minimumPrice) {
                      defaultBuySellQty = int.parse(value);
                    }
                  },
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      focusedBorder: InputBorder.none,
                      isDense: true),
                ),
              ),
              // InkWell(
              //   onTap: () {
              //     setState(() {
              //       defaultBuySellQty++;
              //       defaultBuySellQtyController.text =
              //           defaultBuySellQty.toString();
              //     });
              //   },
              //   child: const Padding(
              //     padding: EdgeInsets.fromLTRB(5, 5, 5, 4),
              //     child: Icon(
              //       Icons.add,
              //       color: Colors.white,
              //       size: 22,
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }

  Widget noOfTradesProfit(String title, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          val,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.cyanAccent,
            fontSize: 18,
          ),
        ),
      ],
    );
  }

  Widget generateRowWithText(
      [String? title1, String? title2, String? val1, String? val2]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            "$title1/$title2",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ),
        Flexible(
          flex: 1,
          child: Text(
            "$val1/$val2",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: AlertDialog(
        titlePadding: EdgeInsets.only(bottom: 3, top: 7, left: 7, right: 7),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
          side: const BorderSide(
            color: Colors.white,
            width: 1,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        backgroundColor: const Color(0xFF15181F),
        actions: [
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(5),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      side: const BorderSide(
                        color: Color(0xFF0099CC),
                      ),
                    ),
                    onPressed: () {
                      setState(
                        () {
                          _updateLadder(true);
                        },
                      );
                    },
                    child: const Text(
                      'Update Ladder',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF0099CC)),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(5),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      side: const BorderSide(
                        color: Color(0xFF0099CC),
                      ),
                    ),
                    onPressed: () {
                      Fluttertoast.showToast(
                          msg: "This feature will unlock soon!");
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: const Text(
                            'Req Review',
                            // textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF0099CC)),
                          ),
                        ),
                        Icon(Icons.lock, color: Color(0xFF0099CC), size: 15),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(5),
                  child: ElevatedButton(
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      side: const BorderSide(
                        color: Color(0xFF0099CC),
                      ),
                    ),
                    onPressed: () {
                      print("form");
                      showDialog(
                        context: context,
                        builder: (context) {
                          return saveLadderAlertDialog(
                              "Are you Sure you want to save the ladder");
                        },
                      );
                    },
                    child: const Text(
                      'Save Ladder',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
        title: Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                )),
            Text(
              "Simulation / Review Ladder",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        ),
        content: StatefulBuilder(
          builder: (BuildContext context,
              void Function(void Function()) localsetState) {
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.stockName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          "Price: ${widget.currentStockPrice}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            graphicalModeEnable
                                ? "Tabular View"
                                : "Graphical View",
                            textAlign: TextAlign.end,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                          Switch(
                            inactiveTrackColor: Colors.grey,
                            inactiveThumbColor: Colors.white,
                            activeColor: const Color(0xFF0099CC),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            value: graphicalModeEnable,
                            onChanged: (value) {
                              if (_ladderLinesValueAboveCP.isNotEmpty ||
                                  _ladderLinesValueBelowCP.isNotEmpty) {
                                setState(() {
                                  graphicalModeEnable = value;
                                  Future.delayed(
                                          const Duration(milliseconds: 100))
                                      .then((value) => setState(() {}));
                                });
                              } else {
                                Fluttertoast.showToast(
                                    msg: "Please update ladder!");
                              }
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (graphicalModeEnable)
                    Visibility(
                      visible: _isVisible,
                      child: Container(
                        margin: const EdgeInsets.only(right: 13),
                        height: MediaQuery.of(context).size.height * 0.35,
                        child: Theme(
                          data: ThemeData.dark(),
                          child: LineChartSample4(
                            ladderLineValuesAboveCp: _ladderLinesValueAboveCP,
                            ladderLineValuesBelowCp: _ladderLinesValueBelowCP,
                            currentStepSize: _currentStepSize.currentStepSize,
                            firstPurchasePrice: _firstPurchasePrice,
                            currentStockPrice:
                                double.tryParse(widget.currentStockPrice) ??
                                    0.0,
                            historicalData: historicalValues,
                            stepSize: _stepSize,
                          ),
                        ),
                      ),
                    )
                  else
                    Visibility(
                      visible: _isVisible,
                      child: StockLadder1(
                        updateScrollToCpCellFunction: updateCpCellSrollFunction,
                        currentStepSize: _currentStepSize.currentStepSize,
                        currentStockPrice:
                            double.tryParse(widget.currentStockPrice) ?? 0.0,
                        noOfSteps: noOfSharesBoughtAndSoldAtEveryStep,
                        targetPrice: double.tryParse(widget.tE) ?? 0.0,
                        initialBuyQty: _initialBuyQty,
                        buySellQty: _buySellQty,
                        firstPurchasePrice: _firstPurchasePrice,
                        ladderLinesValueAboveCP: _ladderLinesValueAboveCP,
                        ladderLinesValueBelowCP: _ladderLinesValueBelowCP,
                        noOfStepsAbovePurchasePrice:
                            _noOfStepsAbovePurchasePrice,
                        noOfStepsBelowPurchasePrice:
                            _noOfStepsBelowPurchasePrice,
                        stocksHeldAboveCP: _stocksHeldAboveCP,
                        stocksHeldBelowCP: _stocksHeldBelowCP,
                        stoocksBoughtSoldQtyBelowCp:
                            _stoocksBoughtSoldQtyBelowCp,
                        stoocksBoughtSoldQtyAboveCp:
                            _stoocksBoughtSoldQtyAboveCp,
                        defaultBuySellQty: defaultBuySellQty,
                        initialBuySellQty: _initialBuyQty,
                      ),
                    ),
                  const SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        if (!graphicalModeEnable) ...[
                          generatedRowWithTextFeild(
                            title: "Target Price",
                            hint: "0",
                            onSubmit: (p0) {
                              setState(() {
                                widget.tE;
                              });
                            },
                            tEC: targetPriceEditingController,
                            onChange: (p0) {
                              if (p0.isEmpty) {
                                setState(() {});
                              } else {
                                calculate();
                              }
                            },
                          ),
                        ],
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Initial Buy Qty",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                )),
                            Text(_initialBuyQty.toStringAsFixed(0),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white70,
                                  fontSize: 16,
                                )),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: generatedRowWithPlusMinusContainer(
                                  "Default Buy/Sell Qty"),
                            ),
                            if (!_defaultBuySellQuantityAdjustmentDone)
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _defaultBuySellQuantityAdjustmentDone =
                                          true;
                                    });
                                  },
                                  child: const Icon(
                                    Icons.done,
                                    color: Colors.lightGreenAccent,
                                  ),
                                ),
                              )
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        if (_defaultBuySellQuantityAdjustmentDone) ...[
                          generatedRowWithTextFeild(
                            title: "Minimum Price",
                            hint: "0",
                            onSubmit: (p0) {
                              print("kaa");
                              setState(() {
                                final minPrice = double.tryParse(
                                        minimumPriceEditingContoller.text) ??
                                    0.0;
                                minimumPrice = (minPrice);
                              });
                            },
                            tEC: minimumPriceEditingContoller,
                            onChange: (p0) {
                              if (p0.isEmpty) {
                                setState(() {});
                              }
                            },
                          ),
                          if (graphicalModeEnable) ...[
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Trades(Buys/Sells)",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  "${Provider.of<BuySellProvider>(context).buy} / ${Provider.of<BuySellProvider>(context).sell}",
                                  style: const TextStyle(
                                    color: Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Expanded(
                                  child: Text(
                                    "Total stocks bought after Initial Purchase",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  "$defaultBuySellQty",
                                  style: const TextStyle(
                                    color: Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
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
                                  child: Text(
                                    "Purchase Cost",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  Provider.of<BuySellProvider>(context)
                                      .diff
                                      .toStringAsFixed(2),
                                  style: TextStyle(
                                    color: Provider.of<BuySellProvider>(context)
                                                .diff <
                                            0
                                        ? Colors.redAccent
                                        : Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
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
                                  child: Text(
                                    "Cost/Stock for new stock",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  (Provider.of<BuySellProvider>(context).diff /
                                          defaultBuySellQty)
                                      .toStringAsFixed(2),
                                  style: TextStyle(
                                    color:
                                        (Provider.of<BuySellProvider>(context)
                                                        .diff /
                                                    defaultBuySellQty) <
                                                0
                                            ? Colors.redAccent
                                            : Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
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
                                  child: Text(
                                    "Cost/Stock for all stock",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Text(
                                  (((_initialBuyQty *
                                                  Provider.of<BuySellProvider>(
                                                          context)
                                                      .firstBuyingTrade) +
                                              Provider.of<BuySellProvider>(
                                                      context)
                                                  .diff) /
                                          (_initialBuyQty + defaultBuySellQty))
                                      .toStringAsFixed(2),
                                  style: TextStyle(
                                    color: (((_initialBuyQty *
                                                            Provider.of<BuySellProvider>(
                                                                    context)
                                                                .firstBuyingTrade) +
                                                        Provider.of<BuySellProvider>(
                                                                context)
                                                            .diff) /
                                                    _initialBuyQty +
                                                defaultBuySellQty) <
                                            0
                                        ? Colors.redAccent
                                        : Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ],
                          if (minimumPriceEditingContoller.text.isNotEmpty &&
                              !graphicalModeEnable) ...[
                            const SizedBox(
                              height: 15,
                            ),
                            generateRowWithText(
                                "Init. Purr. Cost",
                                "Cash For Ladder",
                                (_initialPurchaseCost).toStringAsFixed(2),
                                _cashForLadder.toStringAsFixed(2)),
                            const SizedBox(
                              height: 15,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Max. Purchase Cost",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    )),
                                Text(
                                    "${_maxPurchaseCost = double.tryParse(maxPurchaseCostEditingContoller.text) ?? 0.0}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    )),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Alloc. Cash",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    )),
                                Text("${widget.allocatedCash}",
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white70,
                                      fontSize: 16,
                                    )),
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ]
                        ]
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class NumericalRangeFormatter extends TextInputFormatter {
  final double min;
  final double max;

  NumericalRangeFormatter({required this.min, required this.max});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return newValue;
    }
    if (int.parse(newValue.text) < min) {
      return TextEditingValue().copyWith(text: min.toStringAsFixed(0));
    } else {
      return int.parse(newValue.text) > max ? oldValue : newValue;
    }
  }
}
