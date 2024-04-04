import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/models/get_account_details_response.dart';
import 'package:dozen_diamond/createLadder/constants/terms_info_contant.dart';
import 'package:dozen_diamond/createLadder/widgets/info_icon_display.dart';
import 'package:dozen_diamond/createLadder/widgets/warning_dialog.dart';
import 'package:dozen_diamond/global/functions/num_formatting.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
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
  CreateLadderProvider? _stateProvider;
  GetUserAccountDetailsResponse?
      getUserAccountDetails; // put these class file in global floder or in these components floder
  bool cashLessWarning = false;
  final FocusNode _focusNode = FocusNode();
  TermsInfoConstant termsInfoConstant = TermsInfoConstant();

  @override
  void initState() {
    super.initState();
    _stateProvider = Provider.of<CreateLadderProvider>(context, listen: false);
    RestApiService().getUserAccountDetails().then((res) {
      setState(() {
        getUserAccountDetails = res;
      });
    });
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
                          Text("For ${widget.stockName}",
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
                                                Expanded(
                                                  flex: 2,
                                                  child: Row(
                                                    children: [
                                                      Text("Buy Qty",
                                                          style: TextStyle(
                                                              fontSize: 16)),
                                                      InfoIconDisplay()
                                                          .infoIconDisplay(
                                                              context,
                                                              termsInfoConstant
                                                                  .titleBuyQty,
                                                              termsInfoConstant
                                                                  .messageBuyQty)
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 30,
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: TextFormField(
                                                    controller: value
                                                        .initialBuyQtyController,
                                                    onChanged:
                                                        (inputInitialBuyQty) {
                                                      value
                                                          .updateInitialBuyQuantity(
                                                        inputInitialBuyQty
                                                            .replaceAll(
                                                                ',', ''),
                                                        value
                                                            .initialBuyQtyController
                                                            .selection
                                                            .baseOffset,
                                                      );
                                                    },
                                                    decoration:
                                                        allocatedAmountFieldDecoration(
                                                            null,
                                                            themeValue
                                                                .defaultTheme),
                                                    keyboardType:
                                                        TextInputType.number,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            if (value.initialBuyQtyWarning
                                                    .length !=
                                                0)
                                              Container(
                                                margin: EdgeInsets.symmetric(
                                                    vertical: 5),
                                                child: Text(
                                                  value.initialBuyQtyWarning,
                                                  style: TextStyle(
                                                      color: Colors.yellow),
                                                ),
                                              ),
                                            SizedBox(height: 10),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text("Cash Allocated",
                                                        style: TextStyle(
                                                            fontSize: 16)),
                                                    InfoIconDisplay().infoIconDisplay(
                                                        context,
                                                        termsInfoConstant
                                                            .titleCashAllocated,
                                                        termsInfoConstant
                                                            .messageCashAllocated)
                                                  ],
                                                ),
                                                SizedBox(
                                                  width: 30,
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: TextFormField(
                                                    controller: value
                                                        .cashAllocatedController,
                                                    onTap: () {
                                                      List<String>
                                                          splittedValues =
                                                          doublValueSplitterBydot(value
                                                              .currentStockParameters
                                                              .clpCashAllocated!
                                                              .text);
                                                      value.updateCashAllocated(
                                                        splittedValues[0],
                                                        splittedValues[1],
                                                        value
                                                            .currentStockParameters
                                                            .clpCashAllocated!
                                                            .text
                                                            .length,
                                                      );
                                                    },
                                                    onChanged:
                                                        (inputCashAllocated) {
                                                      List<String>
                                                          splittedValues =
                                                          doublValueSplitterBydot(
                                                              inputCashAllocated);

                                                      value.updateCashAllocated(
                                                        splittedValues[0],
                                                        splittedValues[1],
                                                        value
                                                            .cashAllocatedController
                                                            .selection
                                                            .baseOffset,
                                                      );
                                                    },
                                                    inputFormatters: [
                                                      // NumberToCurrencyFormatter()
                                                    ],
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
                                            if (value.cashAllocatedWarning
                                                    .length !=
                                                0)
                                              Container(
                                                margin: EdgeInsets.symmetric(
                                                    vertical: 5),
                                                child: Text(
                                                  value.cashAllocatedWarning,
                                                  style: TextStyle(
                                                      color: Colors.yellow),
                                                ),
                                              ),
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
                                if (_stateProvider!
                                            .cashAllocatedWarning.length ==
                                        0 &&
                                    _stateProvider!
                                            .initialBuyQtyWarning.length ==
                                        0) {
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
