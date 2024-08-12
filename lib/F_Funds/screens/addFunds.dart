import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/F_Funds/models/account_detail_response.dart';
import 'package:dozen_diamond/F_Funds/models/portfolio_cash_details.dart';
import 'package:dozen_diamond/F_Funds/screens/aboutPaperCash.dart';
import 'package:dozen_diamond/F_Funds/stateManagement/funds_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/constants/custom_colors_light.dart';

import '../../global/services/num_formatting.dart';
import '../../global/widgets/error_dialog.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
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
  FundsProvider? _fundsProvider;
  ApiStateProvider? _apiStateProvider;
  CustomHomeAppBarProvider? _customHomeAppBarProvider;
  bool _isBtnClicked = false;
  ScrollController portfolioCashDetailsScrollcontroller = ScrollController();
  get unallocatedCashLeftForTrading => null;
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  @override
  void initState() {
    super.initState();
    _fundsProvider = Provider.of(context, listen: false);

    _apiStateProvider = Provider.of(context, listen: false);
    _customHomeAppBarProvider = Provider.of(context, listen: false);
    _paperAmountFocus.addListener(_handlePaperAmountFocus);
    paperFundsAmount.addListener(_updateButtonState);
    callInitialApi();
  }

  Future<void> callInitialApi() async {
    try {
      await _fundsProvider!.getAccountDetail();
      ApiStateProvider().resetApiRetry();
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        action: callInitialApi,
        apiState: _apiStateProvider!,
      );
    }
  }

  void _updateButtonState() {
    setState(() {
      // Update button state based on the text field value
    });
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

  Widget accountDetailsWidget(
      {required FundsProvider value,
      required Data accountData,
      required double width}) {
    PortfolioCasDetails portfolioCasDetails = _fundsProvider!
        .calculatePortfolioCashDetails(Provider.of<LadderProvider>(context),
            Provider.of<CustomHomeAppBarProvider>(context));
    return value.isLoading
        ? Container(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          )
        : Center(
            child: Container(
              width: width,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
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
                          amountToInrFormat(totalCashNeededByActiveLadders),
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
                          "Unallocated cash",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          amountToInrFormat(unallocatedCash),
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
                          "Extra cash available to withdraw",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          amountToInrFormat(
                              floorToSpecifiedPrecision(value: extraCash)),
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
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(
                      color: Colors.white,
                      height: 10,
                    ),
                    height: 10,
                  )
                ],
              ),
        : Container(
            height: MediaQuery.of(context).size.height * 0.55,
            child: Scrollbar(
              controller: portfolioCashDetailsScrollcontroller,
              thumbVisibility: true,
              child: SingleChildScrollView(
                controller: portfolioCashDetailsScrollcontroller,
                child: Column(
                  children: [
                    SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showUnallocatedCashLeftForTrading,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showUnallocatedCashLeftForTrading = checked!;
                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          child: const Text(
                            "(a)Unallocated cash left for trading",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            amountToInrFormat(portfolioCasDetails
                                .unallocatedCashLeftForTrading),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showCashLeftInActiveLadders,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showCashLeftInActiveLadders = checked!;
                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          child: const Text(
                            "(b)Cash left in active ladders",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            amountToInrFormat(
                                portfolioCasDetails.cashLeftInActiveLadders),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showCashNeededForActiveLadders,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showCashNeededForActiveLadders = checked!;

                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          flex: 3,
                          child: const Text(
                            "(c)Cash needed for active ladders",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            amountToInrFormat(
                                portfolioCasDetails.cashNeededForActiveLadders),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showExtraCash,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showExtraCash = checked!;

                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          flex: 3,
                          child: const Text(
                            "Extra cash (d)left(b-c)/\n(e)generated",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "${amountToInrFormat(portfolioCasDetails.extraCashLeft)}/\n${amountToInrFormat(portfolioCasDetails.extraCashLeft)}",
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showCashForNewLadders,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showCashForNewLadders = checked!;

                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          flex: 3,
                          child: const Text(
                            "Cash for new ladders(a+d)",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "${amountToInrFormat(portfolioCasDetails.cashForNewLadders)}",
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showCashLeft,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showCashLeft = checked!;

                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          flex: 3,
                          child: const Text(
                            "Cash left(a+b)",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            amountToInrFormat(portfolioCasDetails.cashLeft),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 15,
                        ),
                        Checkbox(
                            value:
                                Provider.of<CustomHomeAppBarProvider>(context)
                                    .accountInfoBarFieldVisibility
                                    .showFundsInPlay,
                            onChanged: (bool? checked) {
                              _customHomeAppBarProvider!
                                  .accountInfoBarFieldVisibility
                                  .showFundsInPlay = checked!;

                              _customHomeAppBarProvider!
                                  .updateAccountInfoBarFieldVisibility(
                                      _customHomeAppBarProvider!
                                          .accountInfoBarFieldVisibility);
                            },
                            fillColor: MaterialStateColor.resolveWith(
                                (states) => Colors.blue)),
                        Expanded(
                          flex: 3,
                          child: const Text(
                            "Funds in play",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            amountToInrFormat(portfolioCasDetails.fundsInplay),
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
              ),
            ),
          );
  }

  Widget addWithdrawFundsBtn(double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Visibility(
          visible: !showFloatingActionBtn,
          child: ElevatedButton(
            child: const Text(
              "Skip adding funds",
              style: TextStyle(fontSize: 15),
            ),
            onPressed: () async {
              final result = await Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BottomNavigationbar(
                      enableBackButton: false,
                      enableMenuButton: true,
                      bottomNavigatonIndex: 2,
                      goToIndex: 1,
                    ),
                  ));
              if (result == "Home") {
                widget.updateIndex(0,
                    displayFilterDialogInPortfolioPage: false);
              }
            },
          ),
        ),
        Container(
          child: Consumer<ThemeProvider>(builder: (context, value, child) {
            return ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) =>
                      WithdrawalOptionDialogBox(widthOfWidget: width),
                );
              },
              style: ElevatedButton.styleFrom(
                side: BorderSide(
                    width: 1.5,
                    color:
                        value.defaultTheme ? Color(0XFF07A9e9f) : Colors.blue),
                backgroundColor:
                    value.defaultTheme ? Color(0XFF07A9e9f) : Colors.blue,
              ),
              child: Text(
                "Withdraw",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
            );
          }),
        ),
      ],
    );
  }

  Future<void> addPaperFunds() async {
    try {
      await FundsRestApiService().addFundsToUserPaperAccount(
          AddFundsToUserAccountRequest(
              amount: paperFundsAmount.text.replaceAll(',', '')));

      await Provider.of<CustomHomeAppBarProvider>(context, listen: false)
          .fetchUserAccountDetails();

      await _fundsProvider!.getAccountDetail();

      _isBtnClicked = false;
      Fluttertoast.showToast(msg: "Paper cash added successfully");
      _paperAmountError = true;
      _paperAmountFocus.unfocus();
      paperFundsAmount.clear();
    } on HttpApiException catch (err) {
      restApiErrorDialog(
        context,
        error: err,
        errorAction: ErrorAction.closeDialog,
        apiState: _apiStateProvider!,
      );
    }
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
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: SafeArea(child: Consumer<FundsProvider>(builder: (_, state, __) {
        PortfolioCasDetails portfolioCasDetails = _fundsProvider!
            .calculatePortfolioCashDetails(Provider.of<LadderProvider>(context),
                Provider.of<CustomHomeAppBarProvider>(context));
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<ThemeProvider>(builder: (context, value, child) {
                    return Card(
                      elevation: 20,
                      color:
                          value.defaultTheme ? Color(0XFF2c3e50) : Colors.black,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Total cash left",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 18),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                AboutPaperCash(),
                                          ));
                                    },
                                    icon: Container(
                                      width: 25,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white, // Border color
                                          width: 0.75, // Border width
                                        ),
                                      ),
                                      child: CircleAvatar(
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          Icons.question_mark,
                                          size: 15,
                                          color: Colors.black, // Icon color
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              state.isLoading
                                  ? CircularProgressIndicator(
                                      strokeWidth: 2,
                                    )
                                  : Text(
                                      amountToInrFormat(
                                          portfolioCasDetails.cashLeft),
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0Xff98d6e9),
                                      ),
                                    ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 12),
                    decoration: BoxDecoration(
                        color: Color.fromARGB(255, 23, 21, 13),
                        border: Border.all(
                            width: 1.5,
                            color: const Color.fromARGB(255, 224, 206, 206)),
                        borderRadius: BorderRadius.circular(10.0)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          width: 15,
                        ),
                        Expanded(
                          child: Container(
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
                          child: ElevatedButton(
                            child: Text(
                              "Add paper cash",
                              style: TextStyle(
                                  fontSize: 17, fontWeight: FontWeight.w500),
                            ),
                            onPressed: paperFundsAmount.text == "" &&
                                    paperFundsAmount.text.isEmpty
                                ? null
                                : () {
                                    if (!_isBtnClicked) {
                                      _isBtnClicked = true;
                                      if (paperFundsAmount.text != "" &&
                                          paperFundsAmount.text.isNotEmpty &&
                                          _paperAmount.currentState!
                                              .validate()) {
                                        addPaperFunds();
                                      }
                                    }
                                  },
                            style: ButtonStyle(
                              backgroundColor:
                                  MaterialStateProperty.resolveWith<Color>(
                                (Set<MaterialState> states) {
                                  if (states.contains(MaterialState.disabled)) {
                                    return Colors
                                        .grey; // Color for disabled state
                                  }
                                  return Colors.green; // Default color
                                },
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                  ),
                  state.isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : Expanded(
                          flex: 4,
                          child: accountDetailsWidget(
                              value: state,
                              accountData: state.accountDetails!.data!),
                        ),
                  SizedBox(height: 15),
                  Expanded(child: addWithdrawFundsBtn()),
                ],
              ),
            ),
            CustomHomeAppBarWithProvider(
                backButton: false,
                leadingAction: _triggerDrawer,
                widthOfWidget:
                    screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                ),
          ],
        );
      })),
    );
  }
}
                  //  Container(
                  //     margin: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                  //     child: const Text(
                  //       "Pay With",
                  //       style: TextStyle(
                  //         fontSize: 20,
                  //         fontWeight: FontWeight.bold,
                  //       ),
                  //     ),
                  //   ),
                  //   const SizedBox(
                  //     height: 20,
                  //   ),
                  //   const Divider(
                  //     color: Colors.white60,
                  //     height: 0.1,
                  //   ),
                  //   Container(
                  //     margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Row(
                  //           children: [
                  //             Image.asset(
                  //               'lib/global/assets/images/bhim_upi_icon.png',
                  //               height: 24,
                  //             ),
                  //             const SizedBox(
                  //               width: 35,
                  //             ),
                  //             const Text(
                  //               "UPI",
                  //               style: TextStyle(
                  //                 fontSize: 20,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         const Icon(
                  //           Icons.arrow_forward_ios_sharp,
                  //           color: Colors.blue,
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  //   const Divider(
                  //     color: Colors.white60,
                  //     height: 10,
                  //   ),
                  //   Container(
                  //     margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Row(
                  //           children: [
                  //             Image.asset(
                  //               'lib/global/assets/images/gp_logo.png',
                  //               height: 24,
                  //             ),
                  //             const SizedBox(
                  //               width: 45,
                  //             ),
                  //             const Text(
                  //               "GPAY",
                  //               style: TextStyle(
                  //                 fontSize: 20,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         const Icon(
                  //           Icons.arrow_forward_ios_sharp,
                  //           color: Colors.blue,
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  //   const Divider(
                  //     color: Colors.white60,
                  //     height: 10,
                  //   ),
                  //   Container(
                  //     margin: const EdgeInsets.fromLTRB(20, 10, 10, 10),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Row(
                  //           children: [
                  //             const SizedBox(
                  //               width: 5,
                  //             ),
                  //             Image.asset(
                  //               'lib/global/assets/images/wallet_image.png',
                  //               height: 24,
                  //             ),
                  //             const SizedBox(
                  //               width: 55,
                  //             ),
                  //             const Text(
                  //               "WALLETS",
                  //               style: TextStyle(
                  //                 fontSize: 20,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         const Icon(
                  //           Icons.arrow_forward_ios_sharp,
                  //           color: Colors.blue,
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  //   const Divider(
                  //     color: Colors.white60,
                  //     height: 10,
                  //   ),
                  //   Container(
                  //     margin: const EdgeInsets.fromLTRB(20, 15, 10, 10),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Row(
                  //           children: const [
                  //             SizedBox(
                  //               width: 5,
                  //             ),
                  //             Icon(
                  //               Icons.add_card_outlined,
                  //             ),
                  //             SizedBox(
                  //               width: 55,
                  //             ),
                  //             Text(
                  //               "Others",
                  //               style: TextStyle(
                  //                 fontSize: 20,
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //         const Icon(
                  //           Icons.arrow_forward_ios_sharp,
                  //           color: Colors.blue,
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  //   const Divider(
                  //     color: Colors.white60,
                  //     height: 10,
                  //   ),
                  //   SizedBox(
                  //     height: 50,
                  //   )