import '../../F_funds/services/funds_rest_api_service.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/services/num_formatting.dart';
import '../../ZR_allocation/models/get_stocks_allocated_amount_request.dart';
import '../../ZR_allocation/models/get_user_remaining_amount_request.dart';
import '../../ZR_allocation/models/update_stock_allocated_amount_request.dart';
// import '../../AB_ladder/screens/review_ladder_page.dart';
import '../../ZR_allocation/widgets/review_allocate_amount_warning_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../reusableConstantServices/constants/custom_colors_light.dart';
import '../../ZR_allocation/models/stocklister_model.dart';
import '../services/allocation_rest_api_service.dart';

class ReviewInvestmentPage extends StatefulWidget {
  const ReviewInvestmentPage({super.key});

  @override
  State<ReviewInvestmentPage> createState() => _ReviewInvestmentPageState();
}

class _ReviewInvestmentPageState extends State<ReviewInvestmentPage> {
  final List<StockLister> _stockLister = [];
  List<TextEditingController> stockAmountController = [];
  String warningMessage = "";
  bool isLoading = true;
  double totalAllocatedAmount = 0;
  bool fetchingTotalCashAvailable = true;
  String remainingAmount = '0';
  bool amountExceedingTotalCash = false;

  List<FocusNode> focusNodes = [];

  @override
  void initState() {
    super.initState();
    getTotalCashAvailable();
    _getStocksAllocatedAmountList();
    _getUserRemainingAmount();
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void _getUserRemainingAmount() async {
    SharedPreferences.getInstance().then((pref) {
      AllocationRestApiService()
          .getUserRemainingAmount(GetUserRemainingAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        try {
          if (mounted) {
            setState(() {
              isLoading = false;
              int remainingAmount;
              remainingAmount = res!.data!;
              print("trackRecord:$remainingAmount");
            });
          }
        } catch (e) {
          print("here an exception is occuring ${e.toString()}");
        }
      });
    });
  }

  void getTotalCashAvailable() {
    stockAmountController.clear();
    _stockLister.clear();
    FundsRestApiService().totalCashAvailable().then((value) {
      totalAllocatedAmount =
          double.parse(value.data!.usrAccuntCashAvailable ?? "0");
      if (totalAllocatedAmount <= 0) {
        // warningMessage =
        //     "Your current cash balance is not enough for allocation. Please add funds to your account to proceed.";
      }
      fetchingTotalCashAvailable = false;
      _updateState();
    });
  }

  void _getStocksAllocatedAmountList() async {
    SharedPreferences.getInstance().then((pref) {
      AllocationRestApiService()
          .getStocksAllocatedAmountList(GetStocksAllocatedAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        try {
          if (mounted) {
            setState(() {
              isLoading = false;

              for (var i = 0; i < res!.data!.length; i++) {
                print("maaaa");
                TextEditingController allocatedAmountController =
                    new TextEditingController();

                allocatedAmountController.text = numToComma(
                        double.tryParse(res.data![i].allocatedAmount ?? "0.0"))
                    .toString();
                stockAmountController.add(allocatedAmountController);
                focusNodes.add(FocusNode());
                _stockLister.add(
                  StockLister(
                    stockSecurityId: res.data![i].symSecurityId!,
                    stockName: res.data![i].symIssuerName!,
                    stockCompanyName: res.data![i].symExchange!,
                    allocatedPrice: res.data![i].allocatedAmount!,
                    remainingAmount: res.remainingAmount!,
                    symId: res.data![i].symId!,
                  ),
                );
              }
              this.remainingAmount = _stockLister[0].remainingAmount;
            });
          }
        } catch (e) {
          print(e.toString());
        }
      });
    });
  }

  Widget remainingCash() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
      // decoration: BoxDecoration(
      //   border: Border.all(color: Colors.white),
      //   borderRadius: BorderRadius.circular(7),
      // ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              FaIcon(
                FontAwesomeIcons.handHoldingDollar,
                color: Colors.white,
              ),
              SizedBox(
                width: 15,
              ),
              Text(
                'Remaining Cash: ',
                style: TextStyle(
                  fontSize: 16,
                ),
              )
            ],
          ),
          Flexible(
            child: Container(
              margin: const EdgeInsets.all(5),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              constraints: BoxConstraints(minWidth: 100, minHeight: 30),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 2.0),
                    child: Icon(
                      Icons.currency_rupee_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Flexible(
                    child: Text(
                      numToComma(double.parse(remainingAmount ?? "")),
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget stockLister(
      String listedName,
      String companyName,
      String allocatedAmount,
      String remainingAmount,
      String stockSecurityId,
      int index) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          padding: const EdgeInsets.only(bottom: 10),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Color.fromARGB(
                  255,
                  104,
                  101,
                  101,
                ),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.transparent,
                ),
                child: Text(
                  companyName,
                  style: const TextStyle(),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                // flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stockSecurityId,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(listedName),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.30,
                    child: TextFormField(
                      controller: stockAmountController[index],
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^[0-9,\.]+$'),
                        ),
                        NumberToCurrencyFormatter()
                      ],
                      validator: (value) {
                        RegExp regex = RegExp(r'(\..*){2,}');

                        if (value != null || value!.isNotEmpty) {
                          if (regex.hasMatch(value)) {
                            return 'More than one "." not allowed';
                          } else if (RegExp(r'\.').hasMatch(value) &&
                              !RegExp(r'\.\d+').hasMatch(value)) {
                            return "Please enter valid value";
                          } else if (RegExp(r'^0+$').hasMatch(value)) {
                            return "Please enter value greater than zero";
                          } else {
                            return null;
                          }
                        } else {
                          return null;
                        }
                      },
                      //   RegExp regex = RegExp(r'(\..*){2,}');
                      //   if (value == null || value.isEmpty) {
                      //     return 'Please enter valid value';
                      //   } else if (regex.hasMatch(value)) {
                      //     return 'More than one "." not allowed';
                      //   } else if (RegExp(r'\.').hasMatch(value) &&
                      //       !RegExp(r'\.\d+').hasMatch(value)) {
                      //     return "Please enter valid value";
                      //   } else {
                      //     return null;
                      //   }
                      // },
                      onEditingComplete: () {
                        if (amountExceedingTotalCash) {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return ReviewAllocateAmountWarningDialog();
                              });
                        } else {
                          focusNodes[index].unfocus();
                        }
                      },
                      focusNode: focusNodes[index],
                      enabled: !fetchingTotalCashAvailable,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      readOnly: fetchingTotalCashAvailable,
                      onChanged: (String value) {
                        double sum = 0;
                        // String? formattedAmount = "";
                        // formattedAmount = value.replaceAll(',', '');
                        for (int i = 0; i < stockAmountController.length; i++) {
                          sum += stockAmountController[i].text.length > 0
                              ? double.parse(stockAmountController[i]
                                  .text
                                  .replaceAll(',', ''))
                              : 0;
                        }
                        this.remainingAmount = totalAllocatedAmount - sum >= 0
                            ? (totalAllocatedAmount - sum).toString()
                            : 0.0.toString();
                        if (sum > totalAllocatedAmount) {
                          warningMessage =
                              "*Sum total of entered amount is greater than total cash available.";
                          amountExceedingTotalCash = true;
                        } else {
                          warningMessage = "";
                          amountExceedingTotalCash = false;
                        }
                        _updateState();
                      },
                      decoration: allocatedAmountFieldDecoration(),
                      style: kBodyText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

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
            isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60.0),
                      child: Column(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Text(
                              'Stocks (${_stockLister.length}/12)',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            color: const Color.fromARGB(255, 45, 44, 44),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: const Text(
                                    'Review Allocation',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17.5,
                                      fontWeight: FontWeight.w100,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  child: const Icon(
                                    Icons.more_vert,
                                    color: Color.fromARGB(255, 118, 115, 115),
                                    size: 28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          for (var j = 0; j < _stockLister.length; j++)
                            stockLister(
                                _stockLister[j].stockName,
                                _stockLister[j].stockCompanyName,
                                _stockLister[j].allocatedPrice,
                                _stockLister[j].remainingAmount,
                                _stockLister[j].stockSecurityId,
                                j),
                          // ..._stockLister
                          //     .map((e) => stockLister(
                          //           e.stockName,
                          //           e.stockCompanyName,
                          //           e.allocatedPrice,
                          //           e.remainingAmount,
                          //           e.stockSecurityId,
                          //         ))
                          //     .toList(),
                          // stockLister('HDFCBANK', 'HDFC Bank Ltd', '123'),
                          // stockLister('AXISBANK', 'Axis Bank Ltd', '123'),
                          // stockLister('INDUSINDBANK', 'Indusland Bank Ltd', '123'),
                          // const SizedBox(
                          //   height: 30,
                          // ),
                          if (warningMessage.length != 0)
                            Container(
                              margin: EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 25),
                              child: Text(
                                warningMessage,
                                style: TextStyle(color: Colors.yellowAccent),
                              ),
                            ),
                          remainingCash(),
                          const SizedBox(
                            height: 5,
                          ),
                          // Center(child: rebalanceFrequency()),
                          // const SizedBox(
                          //   height: 30,
                          // ),
                          Container(
                            width: 200,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: OutlinedButton(
                              onPressed: () {
                                if (warningMessage.length == 0) {
                                  List<Data> listOfAllocatedAmount = [];
                                  for (var j = 0;
                                      j < _stockLister.length;
                                      j++) {
                                    listOfAllocatedAmount.add(Data(
                                        symId: _stockLister[j].symId,
                                        allocatedAmount:
                                            stockAmountController[j]
                                                .text
                                                .replaceAll(",", "")));
                                  }
                                  AllocationRestApiService()
                                      .updateStockAllocatedAmount(
                                          UpdateStockAllocatedAmountRequest(
                                              data: listOfAllocatedAmount))
                                      .then((value) {
                                    if (value.message ==
                                        "allocate amount updated") {
                                      // Navigator.push(
                                      //   context,
                                      //   MaterialPageRoute(
                                      //     builder: (context) =>
                                      //         const ReviewLadderPage(),
                                      //   ),
                                      // ).then(
                                      //   (value) {
                                      //     getTotalCashAvailable();
                                      //     _getStocksAllocatedAmountList();
                                      //     _getUserRemainingAmount();
                                      //   },
                                      // );
                                    } else {
                                      Fluttertoast.showToast(
                                          msg:
                                              "Something went wrong try again");
                                    }
                                  });
                                } else {
                                  Fluttertoast.showToast(msg: warningMessage);
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                side: const BorderSide(
                                  color: Color(0xFF0099CC),
                                ),
                              ),
                              child: const Text(
                                'Review ladder',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF0099CC),
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                          // ElevatedButton(
                          //     onPressed: () {
                          //       // _getUserRemainingAmount();
                          //     },
                          //     child: Text(""))
                        ],
                      ),
                    ),
                  ),
            CustomHomeAppBarWithProvider(backButton: true),
          ],
        ),
      ),
    );
  }
}
