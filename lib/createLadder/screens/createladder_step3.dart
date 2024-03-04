import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/models/get_account_details_response.dart';
import 'package:dozen_diamond/createLadder/widgets/warning_dialog.dart';
import 'package:provider/provider.dart';
import 'package:dozen_diamond/createLadder/services/rest_api_service.dart';

import '../stateManagement/create_ladder_provider.dart';
import './createladder_step4.dart';
import 'package:flutter/material.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';

class CreateLadder3 extends StatefulWidget {
  final String? stockName;
  final String? ladStockName; // Declare the stockName parameter

  const CreateLadder3(this.stockName, this.ladStockName, {Key? key})
      : super(key: key);
  @override
  State<CreateLadder3> createState() => _CreateLadder3State();
}

class _CreateLadder3State extends State<CreateLadder3> {
  GetUserAccountDetailsResponse?
      getUserAccountDetails; // put these class file in global floder or in these components floder
  bool cashLessWarning = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    RestApiService().getUserAccountDetails().then((res) {
      setState(() {
        getUserAccountDetails = res;
      });
    });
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
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: AppBar().preferredSize.height * 1.2,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                              "For ${widget.stockName} Ladder ${widget.ladStockName} ",
                              style: TextStyle(fontSize: 20)),
                        ],
                      ),
                    ),
                    Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(left: 20.0, bottom: 20.0),
                            child: Text("Select Initial Buy",
                                style: TextStyle(fontSize: 18)),
                          ),
                          Container(
                            margin: EdgeInsets.only(left: 30.0, right: 20.0),
                            child: Consumer<CreateLadderProvider>(
                              builder: (context, value, child) {
                                print(" Step3 index is ${value.index}");
                                return value.stockAndLadderList.isEmpty
                                    ? CircularProgressIndicator()
                                    : Consumer<ThemeProvider>(
                                        builder: (context, themeValue, child) {
                                        return Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text("Buy Qty",
                                                    style: TextStyle(
                                                        fontSize: 16)),
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.30,
                                                  child: TextFormField(
                                                    //initialValue: value.stockAndLadderList[value.index].clpInitialBuyQuantity
                                                    initialValue: numToComma(
                                                        (value.clpInitialBuyQuantity)
                                                            .toDouble()),
                                                    decoration:
                                                        allocatedAmountFieldDecoration(
                                                            Icon(
                                                              Icons
                                                                  .storage_outlined,
                                                              color: themeValue
                                                                      .defaultTheme
                                                                  ? Colors.black
                                                                  : Colors
                                                                      .white,
                                                              size: 18,
                                                            ),
                                                            themeValue
                                                                .defaultTheme),
                                                    keyboardType:
                                                        TextInputType.number,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 10),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text("Cash Allocated",
                                                    style: TextStyle(
                                                        fontSize: 16)),
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.30,
                                                  child: TextFormField(
                                                    initialValue: (numToComma(
                                                        double.parse(value
                                                                .stockAndLadderList[
                                                                    value.index]
                                                                .clpCashAllocated ??
                                                            ""))),
                                                    onChanged:
                                                        (onChangedValue) {
                                                      value
                                                              .stockAndLadderList[
                                                                  value.index]
                                                              .clpCashAllocated =
                                                          onChangedValue;
                                                      double? clpCashAllocated =
                                                          double.tryParse(
                                                              onChangedValue);
                                                      if ((clpCashAllocated ??
                                                              0.0) >
                                                          double.parse(
                                                              getUserAccountDetails
                                                                      ?.data
                                                                      ?.usrAccuntCashAvailable ??
                                                                  "0.0")) {
                                                        cashLessWarning = true;
                                                        value.warningMessage =
                                                            "You don't have enough cash in your portfolio";
                                                      } else {
                                                        value.warningMessage =
                                                            "";
                                                        cashLessWarning = false;
                                                      }
                                                    },
                                                    onEditingComplete: () {
                                                      if (cashLessWarning) {
                                                        showAlert(context, {
                                                          "title": "Warning",
                                                          "content": value
                                                              .warningMessage
                                                        });
                                                      } else {
                                                        _focusNode.unfocus();
                                                      }
                                                    },
                                                    decoration:
                                                        allocatedAmountFieldDecoration(
                                                            Icon(
                                                              Icons
                                                                  .currency_rupee_sharp,
                                                              size: 18,
                                                              color: themeValue
                                                                      .defaultTheme
                                                                  ? Colors.black
                                                                  : Colors
                                                                      .white,
                                                            ),
                                                            themeValue
                                                                .defaultTheme),
                                                    keyboardType:
                                                        TextInputType.number,
                                                    focusNode: _focusNode,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            value.warningMessage.length != 0
                                                ? Column(
                                                    children: [
                                                      SizedBox(
                                                        height: 10,
                                                      ),
                                                      Text(
                                                        value.warningMessage,
                                                        style: TextStyle(
                                                            color:
                                                                Colors.yellow),
                                                      ),
                                                    ],
                                                  )
                                                : Container(),
                                          ],
                                        );
                                      });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Back"),
                          ),
                          ElevatedButton(
                              onPressed: () {
                                if (cashLessWarning) {
                                  showAlert(context, {
                                    "title": "Alert",
                                    "Content":
                                        "Your Cash Allocated for these Stock is more than the cash you have, please make changes to proceed further "
                                  });
                                } else {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: ((context) => CreateLadder4(
                                          widget.stockName,
                                          widget.ladStockName))));
                                }
                              },
                              child: Text("Select ladder Step Size")),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          CustomHomePageAppBar(
            leadingAction: () {},
            backButton: true,
          ),
        ],
      ),
    ));
  }
}
