import '../../ZY_backendConnection/stateManagement/api_data_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import '../../F_funds/models/account_detail_response.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../../F_funds/widgets/withdrawal_option.dart';

class Wallet extends StatefulWidget {
  const Wallet({
    super.key,
  });

  @override
  State<Wallet> createState() => _WalletState();
}

// final GlobalKey<ScaffoldState> _key = GlobalKey();

class _WalletState extends State<Wallet> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  AccountDetailResponse? accountDetail;
  ApiDataProvider _apiDataProvider = ApiDataProvider();
  bool _accountDetailLoading = false;
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  @override
  void initState() {
    super.initState();
    getAccountDetail();
  }

  void _updateState() {
    setState(() {});
  }

  void getAccountDetail() {
    _accountDetailLoading = true;
    _updateState();
    _apiDataProvider.accountDetails().then((value) {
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
                    SizedBox(
                      width: 15,
                    ),
                    Expanded(
                      child: const Text(
                        "Total cash",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        accountDetail != null
                            ? amountToInrFormat(double.parse(
                                accountDetail?.data?.totalCash ?? "0.0"))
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
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Colors.green)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BottomNavigationbar(
                        switchIndex: 2,
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add),
                      Text(
                        "Add Funds",
                        style: TextStyle(fontSize: 15),
                      )
                    ],
                  ),
                )),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: OutlinedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => const WithdrawalOptionDialogBox(),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(width: 1.5, color: Colors.blue),
                backgroundColor: Colors.white,
              ),
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.repeat),
                    Text(
                      "Withdraw",
                      style: TextStyle(fontSize: 15),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String amountToInrFormat(double amount) {
    return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60),
              child: ListView(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(
                        12,
                      ),
                    ),
                    // Color.fromARGB(118, 96, 125, 139)
                    // height: 200,
                    padding: const EdgeInsets.only(
                      top: 20,
                      bottom: 10,
                    ),
                    margin: const EdgeInsets.only(
                      top: 20,
                      bottom: 0,
                      left: 10,
                      right: 10,
                    ),

                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          accountDetailsWidget(),
                          addWithdrawFundsBtn()
                        ]),
                  ),
                ],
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

// ignore: must_be_immutable
