import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/createLadder/constants/terms_info_contant.dart';
import 'package:dozen_diamond/createLadder/widgets/info_icon_display.dart';
import 'package:dozen_diamond/global/services/num_formatting.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import 'package:provider/provider.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../stateManagement/create_ladder_provider.dart';
import './createladder_step4.dart';
import 'package:flutter/material.dart';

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
  ThemeProvider? _themeProvider;
  bool cashLessWarning = false;
  final FocusNode _focusNode = FocusNode();
  TermsInfoConstant termsInfoConstant = TermsInfoConstant();
  bool _isBtnClicked = false;

  @override
  void initState() {
    super.initState();
    _stateProvider = Provider.of(context, listen: false);
    _themeProvider = Provider.of(context, listen: false);
  }

  Widget initialBuyQtyUi() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Text("Buy Qty", style: TextStyle(fontSize: 16)),
                  InfoIconDisplay().infoIconDisplay(
                      context,
                      termsInfoConstant.titleBuyQty,
                      termsInfoConstant.messageBuyQty)
                ],
              ),
            ),
            SizedBox(
              width: 30,
            ),
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: _stateProvider!.initialBuyQtyController,
                onChanged: (inputInitialBuyQty) {
                  _stateProvider!.updateInitialBuyQuantity(
                    inputInitialBuyQty.replaceAll(',', ''),
                    _stateProvider!
                        .initialBuyQtyController.selection.baseOffset,
                  );
                },
                decoration: allocatedAmountFieldDecoration(
                    null, _themeProvider!.defaultTheme),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget initialBuyQtyWarning() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Text(
        _stateProvider!.initialBuyQtyWarning,
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Widget cashAllocatedUi() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text("Cash Allocated", style: TextStyle(fontSize: 16)),
                InfoIconDisplay().infoIconDisplay(
                    context,
                    termsInfoConstant.titleCashAllocated,
                    termsInfoConstant.messageCashAllocated)
              ],
            ),
            SizedBox(
              width: 30,
            ),
            Expanded(
              flex: 3,
              child: TextFormField(
                controller: _stateProvider!.cashAllocatedController,
                onTap: () {
                  List<String> splittedValues = doublValueSplitterBydot(
                      _stateProvider!
                          .currentStockParameters.clpCashAllocated!.text);
                  _stateProvider!.updateCashAllocated(
                    splittedValues[0],
                    splittedValues[1],
                    _stateProvider!
                        .currentStockParameters.clpCashAllocated!.text.length,
                  );
                },
                onChanged: (inputCashAllocated) {
                  List<String> splittedValues =
                      doublValueSplitterBydot(inputCashAllocated);

                  _stateProvider!.updateCashAllocated(
                    splittedValues[0],
                    splittedValues[1],
                    _stateProvider!
                        .cashAllocatedController.selection.baseOffset,
                  );
                },
                decoration: allocatedAmountFieldDecoration(
                    Icon(
                      Icons.currency_rupee_sharp,
                      size: 18,
                      color: _themeProvider!.defaultTheme
                          ? Colors.black
                          : Colors.white,
                    ),
                    _themeProvider!.defaultTheme),
                keyboardType: TextInputType.number,
                focusNode: _focusNode,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 30,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Buy Qty ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "=",
              style: TextStyle(fontSize: 16),
            ),
            Column(
              children: [
                Text('Cash allocated', style: TextStyle(fontSize: 16)),
                SizedBox(
                  height: 2,
                ),
                Container(
                  width: 120,
                  child: Divider(
                    color: Colors.white,
                    indent: 10,
                    thickness: 1,
                    endIndent: 10,
                    height: 1,
                  ),
                ),
                SizedBox(
                  height: 2,
                ),
                Text('Initial buy price', style: TextStyle(fontSize: 16))
              ],
            ),
            Text(
              'x  ',
              style: TextStyle(fontSize: 16),
            ),
            Row(
              children: [
                Text(
                  '(',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
                Column(
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '2 x K - 2',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(
                      height: 2,
                    ),
                    Container(
                      width: 80,
                      child: Divider(
                        color: Colors.white,
                        indent: 10,
                        thickness: 1,
                        endIndent: 10,
                        height: 1,
                      ),
                    ),
                    SizedBox(
                      height: 2,
                    ),
                    Text(
                      '2 x K - 1',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                Text(
                  ')',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w100),
                ),
              ],
            )
          ],
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "K = ",
              style: TextStyle(fontSize: 16),
            ),
            Column(
              children: [
                Text('Target price', style: TextStyle(fontSize: 16)),
                SizedBox(
                  height: 2,
                ),
                Container(
                  width: 120,
                  child: Divider(
                    color: Colors.white,
                    indent: 10,
                    thickness: 1,
                    endIndent: 10,
                    height: 1,
                  ),
                ),
                SizedBox(
                  height: 2,
                ),
                Text('Initial buy price', style: TextStyle(fontSize: 16))
              ],
            ),
          ],
        )
      ],
    );
  }

  Widget cashAllocatedWarningUi() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      child: Text(
        _stateProvider!.cashAllocatedWarning,
        style: TextStyle(color: Colors.yellow),
      ),
    );
  }

  Widget backBtn() {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: Text("Back"),
    );
  }

  Widget nextBtn() {
    return ElevatedButton(
        onPressed: () {
          if (!_isBtnClicked) {
            _isBtnClicked = true;
            if (_stateProvider!.cashAllocatedWarning.length == 0 &&
                _stateProvider!.initialBuyQtyWarning.length == 0) {
              Navigator.of(context).push(MaterialPageRoute(builder: ((context) {
                _isBtnClicked = false;
                return CreateLadder4(widget.stockName, widget.ladStockName);
              })));
            }
          }
        },
        child: Text("Select ladder Step Size"));
  }

  Widget heading() {
    return Container(
      margin: EdgeInsets.all(20),
      child: Column(
        children: [
          Text("Stock ${_stateProvider!.index + 1} For ${widget.stockName}",
              style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }

  Widget subHeading() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, bottom: 20.0),
      child: Text("Select Initial Buy", style: TextStyle(fontSize: 18)),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
        body: SafeArea(
      child: Stack(
        children: [
          SingleChildScrollView(
            child: Center(
              child: Container(
                width: screenWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: AppBar().preferredSize.height * 1.2,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        heading(),
                        Container(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              subHeading(),
                              Container(
                                margin:
                                    EdgeInsets.only(left: 30.0, right: 20.0),
                                child: Consumer<CreateLadderProvider>(
                                  builder: (context, value, child) {
                                    return _stateProvider!
                                            .stockAndLadderList.isEmpty
                                        ? CircularProgressIndicator()
                                        : Consumer<ThemeProvider>(builder:
                                            (context, themeValue, child) {
                                            return Column(
                                              children: [
                                                initialBuyQtyUi(),
                                                if (_stateProvider!
                                                        .initialBuyQtyWarning
                                                        .length !=
                                                    0)
                                                  initialBuyQtyWarning(),
                                                SizedBox(height: 20),
                                                cashAllocatedUi(),
                                                if (_stateProvider!
                                                        .cashAllocatedWarning
                                                        .length !=
                                                    0)
                                                  cashAllocatedWarningUi(),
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
                            children: [backBtn(), nextBtn()],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          CustomHomeAppBarWithProvider(
              backButton: true,
              widthOfWidget:
                  screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
              )
        ],
      ),
    ));
  }
}
