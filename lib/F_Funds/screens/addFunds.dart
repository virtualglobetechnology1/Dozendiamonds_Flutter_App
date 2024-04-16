import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/widgets/info_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../global/services/num_formatting.dart';
import '../../reusableConstantServices/constants/custom_colors_light.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../models/account_detail_response.dart';
import '../models/add_funds_to_user_account_request.dart';
import '../services/funds_rest_api_service.dart';
import '../widgets/withdrawal_option.dart';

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
  AccountDetailResponse? accountDetail;
  FundsRestApiService fundsRestApiService = FundsRestApiService();
  bool _accountDetailLoading = false;
  void _triggerDrawer() {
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

    getAccountDetail();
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

  void getAccountDetail() {
    _accountDetailLoading = true;
    _updateState();
    fundsRestApiService.accountDetails().then((value) {
      _accountDetailLoading = false;
      if (value!.status!) {
        accountDetail = value;
      } else {
        accountDetail = null;
        Fluttertoast.showToast(msg: value.msg!);
      }
      _updateState();
    });
  }

  Widget accountDetailsWidget() {
    return _accountDetailLoading
        ? Container(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : Container(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // SizedBox(
                    //   width: 15,
                    // ),
                    // Expanded(
                    //   child: const Text(
                    //     "Total cash",
                    //     style: TextStyle(
                    //       fontSize: 16,
                    //       fontWeight: FontWeight.w500,
                    //     ),
                    //   ),
                    // ),
                    // Expanded(
                    //   child: Text(
                    //     accountDetail != null
                    //         ? amountToInrFormat(double.parse(
                    //             accountDetail?.data?.totalCash ?? "0.0"))
                    //         : "NA",
                    //     textAlign: TextAlign.end,
                    //     style: TextStyle(
                    //       fontSize: 16,
                    //     ),
                    //   ),
                    // ),
                    SizedBox(
                      width: 15,
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      flex: 3,
                      child: const Text(
                        "Cash needed for active ladder",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        accountDetail != null
                            ? amountToInrFormat(double.parse(accountDetail!
                                .data!.totalCashNeededForActiveLadders!))
                            : "NA",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      child: const Text(
                        "Cash for new ladder",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        accountDetail != null
                            ? amountToInrFormat(double.parse(accountDetail!
                                .data!.totalAvailableCashForNewLadder!))
                            : "NA",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                  ],
                ),
              ],
            ),
          );
  }

  Widget addWithdrawFundsBtn() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          padding: const EdgeInsets.all(10.0),
          margin: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.2),
          child: Consumer<ThemeProvider>(builder: (context, value, child) {
            return OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const WithdrawalOptionDialogBox(),
                );
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                    width: 1.5,
                    color:
                        value.defaultTheme ? Color(0XFF07A9e9f) : Colors.blue),
                backgroundColor:
                    value.defaultTheme ? Color(0XFF07A9e9f) : Colors.blue,
              ),
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.repeat,
                      color: Colors.white,
                    ),
                    Text(
                      "Withdraw",
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    )
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Future<void> getTotalCashAvailable() async {
    FundsRestApiService().totalCashAvailable().then((value) {
      totalCashAvailable = value.data!.usrAccuntCashAvailable!;
      _updateState();
    });
  }

  Future<void> addPaperFunds() async {
    FundsRestApiService()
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
          switchIndex: 0,
        ),
      ));
    });
  }

  InputDecoration textFormFieldDecoration(String hintText, bool defaultTheme) {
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
      hintStyle: TextStyle(color: defaultTheme ? Colors.black : Colors.grey),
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
          color: defaultTheme ? Colors.black : Colors.white,
        ),
      ),
    );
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
                    Consumer<ThemeProvider>(builder: (context, value, child) {
                      return Card(
                        elevation: 20,
                        color: value.defaultTheme
                            ? Color(0XFF2c3e50)
                            : Colors.black,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 15,
                          ),
                          child: Column(
                            children: [
                              Row(
                                // mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Total Paper Cash Available ",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 18),
                                      ),
                                      IconButton(
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return InfoAlertDialog()
                                                    .infoAlertDialog(
                                                        context,
                                                        "About Paper Cash",
                                                        "Paper Cash is not a real cash that you can withdraw to your bank account. Rather it is a demo cash for you to understand the trading process.");
                                              },
                                            );
                                          },
                                          icon: Icon(
                                            Icons.info_outline,
                                            size: 15,
                                          ))
                                    ],
                                  ),
                                  _accountDetailLoading || accountDetail == null
                                      ? CircularProgressIndicator(
                                          strokeWidth: 2,
                                        )
                                      : Text(
                                          accountDetail != null
                                              ? amountToInrFormat(double.parse(
                                                  accountDetail
                                                          ?.data?.totalCash ??
                                                      "0.0"))
                                              : "NA",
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
                      );
                    }),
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
                            child: Consumer<ThemeProvider>(
                                builder: (context, value, child) {
                              return Form(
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
                                  decoration: textFormFieldDecoration(
                                      "Enter amount", value.defaultTheme),
                                  style: kBodyText,
                                ),
                              );
                            }),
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
                    accountDetailsWidget(),
                    addWithdrawFundsBtn(),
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
                                'lib/global/assets/images/bhim_upi_icon.png',
                                height: 24,
                              ),
                              const SizedBox(
                                width: 35,
                              ),
                              const Text(
                                "UPI",
                                style: TextStyle(
                                  fontSize: 20,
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
                                'lib/global/assets/images/gp_logo.png',
                                height: 24,
                              ),
                              const SizedBox(
                                width: 45,
                              ),
                              const Text(
                                "GPAY",
                                style: TextStyle(
                                  fontSize: 20,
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
                                'lib/global/assets/images/wallet_image.png',
                                height: 24,
                              ),
                              const SizedBox(
                                width: 55,
                              ),
                              const Text(
                                "WALLETS",
                                style: TextStyle(
                                  fontSize: 20,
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
                              Icon(
                                Icons.add_card_outlined,
                              ),
                              SizedBox(
                                width: 55,
                              ),
                              Text(
                                "Others",
                                style: TextStyle(
                                  fontSize: 20,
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
                    SizedBox(
                      height: 50,
                    )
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
