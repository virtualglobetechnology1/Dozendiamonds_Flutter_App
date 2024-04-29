import 'package:dozen_diamond/AB_Ladder/stateManagement/buy_sell_provider.dart';

import '../../AB_ladder/constants/ladder_data.dart';
import '../models/create_ladder_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../models/delete_ladder_request.dart';
import '../../AB_ladder/models/ladder_list_model.dart';
import '../../AB_ladder/widgets/line_chart_sample4.dart';
import '../../AB_ladder/widgets/stockladder1.dart';
import '../models/update_ladder_request.dart';
import '../services/ladder_rest_api_service.dart';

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
  final int? setDefaultBuySellQty;
  final bool? newLadder;
  final int? symSecurityCode;
  final double? stepSize;

  EditRecommendedDialog({
    Key? key,
    required this.tE,
    this.initialPurchasePrice,
    required this.currentStockPrice,
    required this.allocatedCash,
    required this.stockName,
    this.stepSize,
    this.updateLadder = false,
    this.minimumPriceForUpdateLadder = 0.0,
    this.updateLadderList,
    this.ladderId,
    this.ladStatus,
    this.ladderName,
    required this.symSecurityId,
    required this.editLadder,
    this.isMarketOrder = false,
    this.setDefaultBuySellQty,
    this.newLadder = true,
    this.symSecurityCode,
  }) : super(key: key);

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
  final initialPurchasePriceController = TextEditingController();
  final defaultBuySellQtyController = TextEditingController();
  bool? marketOrder;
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
  String? targetPriceErrorText;
  String? minimumPriceErrorText;
  String? initPurchPriceErrorText;
  String? defaultBuySellQtyErrorText;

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

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void ladderLinesValue() {
    _ladderLinesValueAboveCP.add(_firstPurchasePrice.toDouble());
    var tempSum = _firstPurchasePrice + _stepSize;
    _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
    for (var i = 1; i < _noOfStepsAbovePurchasePrice; i++) {
      tempSum += _stepSize;
      _ladderLinesValueAboveCP.insert(0, tempSum.toDouble());
    }
    // if (tempSum1 > 0) {
    //     if (tempSum1 >= minimumPrice) {
    //       _ladderLinesValueBelowCP.add(tempSum1.toDouble());
    //     }
    //   }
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
    if (result >= halfStepSize) {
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
    initialPurchasePriceController.text =
        widget.initialPurchasePrice ?? widget.currentStockPrice;
    minimumPriceEditingContoller.text = 0.toString();
    marketOrder = widget.isMarketOrder ?? true;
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
          widget.minimumPriceForUpdateLadder.toStringAsFixed(0);
    }
    setState(() {
      _firstPurchasePrice = widget.initialPurchasePrice != null ? iPP : cP;
      final targetPrice = double.tryParse(widget.tE) ?? 0.0;
      k = targetPrice / _firstPurchasePrice;
      _initialBuyQty = ((widget.allocatedCash / _firstPurchasePrice) *
              ((2 * k - 2) / (2 * k - 1)))
          .floor();
      defaultBuySellQty =
          widget.setDefaultBuySellQty ?? (_initialBuyQty / 10).floor();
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
    // final targetPrice = double.tryParse(widget.tE.trim()) ?? 0.0;updateLadder
    final targetPrice =
        double.tryParse(targetPriceEditingController.text) ?? 0.0;
    k = targetPrice / _firstPurchasePrice;
    _initialBuyQty = ((widget.allocatedCash / _firstPurchasePrice) *
            ((2 * k - 2) / (2 * k - 1)))
        .floor();
    if (!updateLadder) {
      defaultBuySellQty = (_initialBuyQty / 10).floor();
    }
    _noOfStepsAbovePurchasePrice = (_initialBuyQty / defaultBuySellQty).floor();
    _buySellQty = (_initialBuyQty / _noOfStepsAbovePurchasePrice).floor();
    _stepSize =
        (targetPrice - _firstPurchasePrice) / _noOfStepsAbovePurchasePrice;
    _noOfStepsBelowPurchasePrice =
        ((_firstPurchasePrice - minimumPrice) / _stepSize).floor();
    _avgPrice = (_firstPurchasePrice + minimumPrice) / 2;
    _noOfStocksAfterFirstPurchase =
        _noOfStepsBelowPurchasePrice * defaultBuySellQty;
    _cashForLadder = _noOfStocksAfterFirstPurchase * _avgPrice;
    _initialPurchaseCost = _firstPurchasePrice * _initialBuyQty;
    _maxPurchaseCost = _initialPurchaseCost + _cashForLadder;
    maxPurchaseCostEditingContoller.text = _maxPurchaseCost.toStringAsFixed(2);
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

  void deleteLadder() async {
    try {
      LadderRestApiService()
          .deleteLadder(DeleteLadderRequest(
        ladId: widget.ladderId,
      ))
          .then((res) {
        Fluttertoast.showToast(msg: res);
        Navigator.pop(context);
        widget.updateLadderList!();
      });

      // await updateLadderData();
      // setState(() {});
    } catch (e) {
      print(e);
    }
  }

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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () async {
                        print(":flvadb ifvbasdm");
                        // Navigator.of(context).pop();
                        Navigator.of(context).pop();
                        if (!widget.newLadder!) {
                          await LadderRestApiService()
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
                              ladAvailableCash: widget.allocatedCash,
                              ladMaxPurchaseCashGain: _maxPurchaseCost,
                              ladStocksBoughtAfterInitalPurchase:
                                  defaultBuySellQty.toDouble(),
                              ladCashNeeded: _cashForLadder,
                              ladCashGainForNewStock: double.tryParse(
                                      _cashForLadder.toStringAsFixed(2)) ??
                                  0.0,
                              ladCashGainForAllStock:
                                  _maxPurchaseCost + _maxPurchaseCost,
                              ladCashGainForInitialPurchase:
                                  _initialPurchaseCost,
                              ladStepSize: widget.stepSize,
                              ladId: widget.ladderId,
                              ladLadderName: widget.ladderName,
                              ladStatus: "",
                              ladMarketOrder: marketOrder,
                            ),
                          )
                              .then((res) {
                            if (res?.status == true) {
                              Navigator.of(context).pop();
                              Fluttertoast.showToast(msg: res!.msg!);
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
                          await LadderRestApiService()
                              .createLadder(
                            CreateLadderRequest(
                                ladDefaultBuySellQuantity: defaultBuySellQty,
                                ladInitialBuyQuantity: _initialBuyQty,
                                ladInitialPurchasePrice: _firstPurchasePrice,
                                ladMinimumPrice: minimumPrice,
                                ladTargetPrice:
                                    (double.tryParse(widget.tE) ?? 0.0),
                                ladStockName: widget.symSecurityId,
                                ladAvailableCash: widget.allocatedCash,
                                ladMaxPurchaseCashGain: _maxPurchaseCost,
                                ladStocksBoughtAfterInitalPurchase:
                                    _noOfStocksAfterFirstPurchase,
                                ladCashNeeded: _cashForLadder,
                                ladCashGainForNewStock: double.tryParse(
                                        _cashForLadder.toStringAsFixed(2)) ??
                                    0.0,
                                ladCashGainForAllStock:
                                    _maxPurchaseCost + _maxPurchaseCost,
                                ladCashGainForInitialPurchase:
                                    _initialPurchaseCost,
                                ladStepSize: widget.stepSize,
                                ladMarketOrder: marketOrder,
                                securityCode: widget.symSecurityCode),
                          )
                              .then((res) {
                            if (res?.status == true) {
                              Navigator.of(context).pop("ladderCreated");

                              Fluttertoast.showToast(msg: res!.msg!);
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
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget generatedRowWithTextFeild({
    required String title,
    String? hint,
    double? minVal,
    double? maxVal,
    TextEditingController? tEC,
    void Function(String)? onSubmit,
    void Function(String)? onChange,
    bool? readOnly,
  }) {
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
            readOnly: readOnly ?? false,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              // NumericalRangeFormatter(max: maxVal, min: minVal),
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
            border: Border.all(color: Colors.white70),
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

                child: TextFormField(
                  controller: defaultBuySellQtyController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onFieldSubmitted: (value) {
                    if (value.isEmpty) {
                      defaultBuySellQty = 1;
                      defaultBuySellQtyController.text = "1";
                    } else if (int.tryParse(value)! > _initialBuyQty) {
                      defaultBuySellQty = _initialBuyQty;
                      defaultBuySellQtyController.text =
                          _initialBuyQty.toString();
                    } else if (int.tryParse(value)! < 1) {
                      defaultBuySellQty = 1;
                      defaultBuySellQtyController.text = "1";
                    } else {
                      defaultBuySellQty = int.parse(value);
                    }
                    defaultBuySellQtyErrorText = null;
                    _updateState();
                  },
                  onChanged: (value) {
                    if (value.isEmpty) {
                      defaultBuySellQtyErrorText =
                          "* Default Buy/Sell quantity should greater than or equal to 1";
                    } else if (int.tryParse(value)! > _initialBuyQty) {
                      defaultBuySellQtyErrorText =
                          "* Default Buy/Sell quantity can't be greater than Initial buy quantity";
                    } else if (int.tryParse(value)! < 1) {
                      defaultBuySellQtyErrorText =
                          "* Default Buy/Sell quantity should greater than or equal to 1";
                    } else {
                      defaultBuySellQtyErrorText = null;
                      defaultBuySellQty = int.parse(value);
                    }
                    _updateState();
                  },
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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

  Widget checkBox(bool values, void Function(bool?)? onChanges) {
    return Align(
      // alignment: Alignment.topCenter,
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
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.all(5),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding:
                              EdgeInsets.symmetric(horizontal: 7, vertical: 5),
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
                          padding:
                              EdgeInsets.symmetric(horizontal: 7, vertical: 5),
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
                            Icon(Icons.lock,
                                color: Color(0xFF0099CC), size: 15),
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
                          padding:
                              EdgeInsets.symmetric(horizontal: 7, vertical: 5),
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
                              return saveLadderAlertDialog("Save the ladder?");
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
              ),
              if (!widget.newLadder!)
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 5),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                            onPressed: () {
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
                                              borderRadius:
                                                  BorderRadius.circular(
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
                                                  "Are you sure you want to delete ladder?",
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    TextButton(
                                                      onPressed: () async {
                                                        Navigator.pop(context);
                                                        deleteLadder();
                                                      },
                                                      child: const Text(
                                                        "Delete ladder",
                                                        style: TextStyle(
                                                          color: Colors.red,
                                                        ),
                                                      ),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                        debugPrint("horse");
                                                      },
                                                      child: const Text(
                                                        "Cancel",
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
                                  });
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red),
                            icon: Icon(Icons.delete),
                            label: Text("Delete ladder")),
                      )
                    ],
                  ),
                )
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
                            stepSize: widget.stepSize ?? 0.0,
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
                                if (p0.isEmpty) {
                                  targetPriceEditingController.text =
                                      widget.currentStockPrice;
                                } else if (double.parse(p0) >
                                    double.parse(widget.currentStockPrice) *
                                        10) {
                                  targetPriceEditingController.text =
                                      (double.tryParse(
                                                  widget.currentStockPrice)! *
                                              10)
                                          .toString();
                                  targetPriceErrorText = null;
                                } else if (double.parse(p0) <
                                    double.parse(widget.currentStockPrice)) {
                                  targetPriceEditingController.text =
                                      widget.currentStockPrice;
                                  targetPriceErrorText = null;
                                }
                                setState(() {
                                  widget.tE;
                                });
                              },
                              tEC: targetPriceEditingController,
                              onChange: (p0) {
                                if (p0.isEmpty) {
                                  targetPriceErrorText =
                                      "Please enter valid Target price";
                                } else if (double.parse(p0) >
                                    double.parse(widget.currentStockPrice) *
                                        10) {
                                  targetPriceErrorText =
                                      "* The target price should be no more than 10 times the current stock price.";
                                } else if (double.parse(p0) <
                                    double.parse(widget.currentStockPrice)) {
                                  targetPriceErrorText =
                                      "* The target price should be greater than the current stock price.";
                                } else {
                                  targetPriceErrorText = null;
                                  calculate(true);
                                }
                                setState(() {});
                              },
                              minVal: double.parse(widget.currentStockPrice),
                              maxVal:
                                  double.parse(widget.currentStockPrice) * 10),
                        ],
                        const SizedBox(
                          height: 5,
                        ),
                        if (targetPriceErrorText != null)
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              targetPriceErrorText!,
                              style: TextStyle(color: Colors.yellow),
                            ),
                          ),
                        const SizedBox(
                          height: 5,
                        ),
                        if (!graphicalModeEnable) ...[
                          generatedRowWithTextFeild(
                              title: "Initial purchase price",
                              hint: "0",
                              onSubmit: (p0) {
                                if (double.parse(p0) >
                                    double.parse(widget.currentStockPrice)) {
                                  initialPurchasePriceController.text =
                                      widget.currentStockPrice;
                                  initPurchPriceErrorText = null;
                                  _firstPurchasePrice = double.tryParse(
                                      widget.currentStockPrice)!;
                                  calculate(true);
                                }
                                setState(() {});
                              },
                              tEC: initialPurchasePriceController,
                              onChange: (p0) {
                                if (p0.isEmpty) {
                                  initPurchPriceErrorText =
                                      "Please enter valid value";
                                } else if (double.parse(p0) >
                                    double.parse(widget.currentStockPrice)) {
                                  initPurchPriceErrorText =
                                      "* Initial purchase price should be less than current price.";
                                } else {
                                  initPurchPriceErrorText = null;
                                  _firstPurchasePrice = double.tryParse(p0) ??
                                      _firstPurchasePrice;
                                  calculate(true);
                                }
                                _updateState();
                              },
                              maxVal: double.parse(widget.currentStockPrice),
                              readOnly: marketOrder),
                        ],
                        if (initPurchPriceErrorText != null)
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              initPurchPriceErrorText!,
                              style: TextStyle(color: Colors.yellow),
                            ),
                          ),
                        const SizedBox(
                          height: 5,
                        ),
                        if (!graphicalModeEnable) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Market order",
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
                                  child: checkBox(marketOrder!, (p0) {
                                    marketOrder = !marketOrder!;
                                    _firstPurchasePrice = double.tryParse(
                                            widget.currentStockPrice) ??
                                        0.0;
                                    initialPurchasePriceController.text =
                                        _firstPurchasePrice.toString();
                                    initPurchPriceErrorText = null;
                                    _updateState();
                                  })),
                            ],
                          )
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
                          height: 5,
                        ),
                        if (defaultBuySellQtyErrorText != null)
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              defaultBuySellQtyErrorText!,
                              style: TextStyle(color: Colors.yellow),
                            ),
                          ),
                        const SizedBox(
                          height: 5,
                        ),
                        if (_defaultBuySellQuantityAdjustmentDone) ...[
                          generatedRowWithTextFeild(
                              title: "Minimum Price",
                              hint: "0",
                              onSubmit: (p0) {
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
                                  minimumPriceEditingContoller.text = "0";
                                } else if (double.tryParse(p0)! >
                                    _firstPurchasePrice) {
                                  minimumPriceErrorText =
                                      "* Minimum price should be less than Initial purchase price";
                                } else {
                                  minimumPriceErrorText = null;
                                  minimumPrice = double.tryParse(p0) ?? 0.0;
                                }
                                _updateState();
                              },
                              maxVal:
                                  double.parse(widget.initialPurchasePrice!)),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text("Step size",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white70,
                                    fontSize: 16,
                                  )),
                              Text(widget.stepSize?.toStringAsFixed(2) ?? "0",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white70,
                                    fontSize: 16,
                                  )),
                            ],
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
  final double? min;
  final double? max;

  NumericalRangeFormatter({required this.min, required this.max});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      if (min != null) {
        return TextEditingValue().copyWith(
          text: min!.toStringAsFixed(2),
          selection:
              TextSelection.collapsed(offset: min!.toStringAsFixed(0).length),
        );
      } else {
        return TextEditingValue().copyWith(
            text: "0.00", selection: TextSelection.collapsed(offset: 0));
      }
    }
    if (min != null && double.parse(newValue.text) < min!) {
      return TextEditingValue().copyWith(
        text: min!.toStringAsFixed(2),
        selection:
            TextSelection.collapsed(offset: min!.toStringAsFixed(0).length),
      );
    } else if (max != null && double.parse(newValue.text) > max!) {
      return TextEditingValue().copyWith(
        text: max!.toStringAsFixed(2),
        selection:
            TextSelection.collapsed(offset: max!.toStringAsFixed(0).length),
      );
    } else {
      return newValue;
    }
  }
}
