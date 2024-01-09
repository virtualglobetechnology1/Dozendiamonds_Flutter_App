import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/add_funds_to_user_account_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import '../core/custom_colors_light.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_home_app_bar.dart';
import '../widgets/nav_drawer.dart';

class AddFunds extends StatefulWidget {
  final Function updateIndex;
  const AddFunds({super.key, required this.updateIndex});

  @override
  State<AddFunds> createState() => _AddFundsState();
}

class _AddFundsState extends State<AddFunds> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final GlobalKey<FormState> _paperAmount = GlobalKey<FormState>();
  FocusNode _paperAmountFocus = FocusNode();
  bool _paperAmountError = false;
  String totalCashAvailable = "0.0";
  TextEditingController paperFundsAmount = TextEditingController();
  bool showFloatingActionBtn = false;

  void _triggerDrawer() {
    print("object786");
    _key.currentState!.openDrawer();
    // Scaffold.of(context).openDrawer();
    // if (Scaffold.of(context).isDrawerOpen) {
    //   print("object786687");
    //   Scaffold.of(context).closeDrawer();
    // } else {
    //   print("object123");
    //   Scaffold.of(context).openDrawer();
    // }
  }

  @override
  void initState() {
    super.initState();
    getTotalCashAvailable();
    _paperAmountFocus.addListener(_handlePaperAmountFocus);
  }

  void _handlePaperAmountFocus() {
    showFloatingActionBtn = _paperAmountFocus.hasFocus;
    _updateState();
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> getTotalCashAvailable() async {
    ApiDataProvider().totalCashAvailable().then((value) {
      totalCashAvailable = value.data!.usrAccuntTca!;

      _updateState();
    });
  }

  Future<void> addPaperFunds() async {
    ApiDataProvider()
        .addFundsToUserPaperAccount(AddFundsToUserAccountRequest(
            amount: paperFundsAmount.text.replaceAll(',', '')))
        .then((value) {
      Fluttertoast.showToast(msg: value!.msg!);
      _paperAmountError = true;
      _paperAmountFocus.unfocus();
      paperFundsAmount.clear();
      // getTotalCashAvailable();
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (context) => BottomNavigationbar(
          enableBackButton: false,
          enableMenuButton: true,
          switchIndex: 2,
        ),
      ));
    });
  }

  InputDecoration textFormFieldDecoration(String hintText) {
    return InputDecoration(
      errorMaxLines: 8,
      errorStyle: TextStyle(color: Colors.yellow, fontSize: 18),
      hintText: hintText,
      counterText: "",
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
      prefixIcon: Padding(
        padding: EdgeInsets.all(5.0),
        child: Icon(
          Icons.currency_rupee_rounded,
          size: 20,
          color: Colors.white,
        ),
      ),
    );
  }

  String amountToInrFormat(double amount) {
    return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
  }

  String? enterAmountValid(String? value) {
    RegExp regex = RegExp(r'(\..*){2,}');
    if (_paperAmountError) {
      return null;
    }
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Visibility(
        visible: !showFloatingActionBtn,
        child: FloatingActionButton.extended(
          onPressed: () async {
            final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BottomNavigationbar(
                    enableBackButton: false,
                    enableMenuButton: true,
                    switchIndex: 3,
                    goToIndex: 4,
                  ),
                ));
            if (result == "Home") {
              widget.updateIndex(0, displayFilterDialogInPortfolioPage: false);
            }
          },
          label: const Text("Skip adding funds"),
        ),
      ),
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      elevation: 20,
                      color: Colors.black,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 15,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total Cash Available ",
                                  style: TextStyle(fontSize: 18),
                                ),
                                Text(
                                  amountToInrFormat(
                                      double.parse(totalCashAvailable)),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0Xff98d6e9),
                                  ),
                                ),
                              ],
                            ),
                            // SizedBox(
                            //   height: 13,
                            // ),
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     Text(
                            //       "Value Of Account ",
                            //       style: TextStyle(
                            //         fontSize: 18,
                            //       ),
                            //     ),
                            //     Text(
                            //       "₹50,249.00",
                            //       style: TextStyle(
                            //         fontSize: 18,
                            //         fontWeight: FontWeight.bold,
                            //         color: Color(0xffd6e998),
                            //       ),
                            //     ),
                            //   ],
                            // )
                          ],
                        ),
                      ),
                    ),
                    // const SizedBox(
                    //   width: 10,
                    // ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 15,
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(0, 20, 0, 20),
                            decoration: BoxDecoration(
                              color: Colors.transparent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Form(
                              key: _paperAmount,
                              child: TextFormField(
                                focusNode: _paperAmountFocus,
                                maxLength: 10,
                                inputFormatters: <TextInputFormatter>[
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'^[0-9,\.]+$'),
                                  ),
                                  NumberToCurrencyFormatter()
                                ],
                                keyboardType: TextInputType.number,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                controller: paperFundsAmount,
                                validator: enterAmountValid,
                                decoration:
                                    textFormFieldDecoration("Enter amount"),
                                style: kBodyText,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Expanded(
                            child: Container(
                          margin: EdgeInsets.symmetric(vertical: 20),
                          child: ElevatedButton(
                            child: Text(
                              "Add paper cash",
                              style: TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w500),
                            ),
                            onPressed: () {
                              if (paperFundsAmount.text != "" &&
                                  paperFundsAmount.text.isNotEmpty &&
                                  _paperAmount.currentState!.validate()) {
                                addPaperFunds();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green),
                          ),
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                    // const SizedBox(
                    //   height: 0,
                    // ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                      child: const Text(
                        "Pay With",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Divider(
                      color: Colors.white60,
                      height: 0.1,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'lib/assets/images/bhim_upi_icon.png',
                                height: 24,
                              ),
                              const SizedBox(
                                width: 35,
                              ),
                              const Text(
                                "UPI",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.blue,
                          )
                        ],
                      ),
                    ),
                    const Divider(
                      color: Colors.white60,
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'lib/assets/images/gp_logo.png',
                                height: 24,
                              ),
                              const SizedBox(
                                width: 45,
                              ),
                              const Text(
                                "GPAY",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.blue,
                          )
                        ],
                      ),
                    ),
                    const Divider(
                      color: Colors.white60,
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 10, 10, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const SizedBox(
                                width: 5,
                              ),
                              Image.asset(
                                'lib/assets/images/wallet_image.png',
                                height: 24,
                                color: Colors.white,
                              ),
                              const SizedBox(
                                width: 55,
                              ),
                              const Text(
                                "WALLETS",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.blue,
                          )
                        ],
                      ),
                    ),
                    const Divider(
                      color: Colors.white60,
                      height: 10,
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: const [
                              SizedBox(
                                width: 5,
                              ),
                              Icon(Icons.add_card_outlined,
                                  color: Colors.white),
                              SizedBox(
                                width: 55,
                              ),
                              Text(
                                "Others",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.blue,
                          )
                        ],
                      ),
                    ),
                    const Divider(
                      color: Colors.white60,
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
            ),
          ],
        ),
      ),
    );
  }
}

class NumberToCurrencyFormatter extends TextInputFormatter {
  String? amountToInrFormat(double? amount) {
    return amount == null
        ? null
        : NumberFormat.currency(locale: 'en_IN', symbol: "", decimalDigits: 0)
            .format(amount);
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return TextEditingValue()
          .copyWith(text: "", selection: TextSelection.collapsed(offset: 0));
    }
    String? formattedAmount = "";
    formattedAmount =
        amountToInrFormat(double.tryParse(newValue.text.replaceAll(',', '')));
    if (formattedAmount == null) {
      return oldValue;
    } else {
      return TextEditingValue().copyWith(
        text: formattedAmount,
        selection: TextSelection.collapsed(offset: formattedAmount.length),
      );
    }
  }
}
