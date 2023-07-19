import 'package:dozen_diamond/models/main_page_models.dart';
import 'package:flutter/material.dart';

class ModifyTradesPage extends StatefulWidget {
  const ModifyTradesPage({super.key, required this.mainPageModels});

  final MainPageModels mainPageModels;

  @override
  State<ModifyTradesPage> createState() => _ModifyTradesPageState();
}

enum radioOption { pip, price, symbol }

enum radioOption1 { pip, price, symbol }

enum radioOption2 { pip, price, symbol }

class _ModifyTradesPageState extends State<ModifyTradesPage> {
  radioOption _site = radioOption.pip;
  radioOption1 _site1 = radioOption1.pip;
  radioOption2 _site2 = radioOption2.pip;
  bool isChecked = false;
  bool _isShow = false;
  bool _showTextFields = false;

  final textEditingController1 = TextEditingController();
  final textEditingController = TextEditingController();
  final textEditingController2 = TextEditingController();
  final textEditingController3 = TextEditingController();
  final textEditingController4 = TextEditingController();
  late FocusNode myFocusNode;
  late FocusNode myFocusNode1;
  late FocusNode myFocusNode2;

  void _printLatestValue() {
    print('Second text field: ${textEditingController2.text}');
  }

  @override
  void initState() {
    super.initState();
    textEditingController2.addListener(_printLatestValue);
    myFocusNode = FocusNode();
    myFocusNode1 = FocusNode();
    myFocusNode2 = FocusNode();
  }

  @override
  void dispose() {
    textEditingController2.dispose();
    myFocusNode.dispose();
    myFocusNode1.dispose();
    myFocusNode2.dispose();
    super.dispose();
  }

  Widget header(
    String title,
    String val,
    String subtitle,
    String des1,
    String val2,
    String des3,
  ) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                val,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                subtitle,
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                des1,
                style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.normal,
                ),
              ),
              Text(
                val2,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                des3,
                style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget content(String label1, String title1, String label2, String title2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    label1,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    title1,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    label2,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    title2,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget repurchaseAfterSale(
      String hint, String title, String hint1, String title1) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  controller: textEditingController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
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
                    label: Text(
                      hint,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    hintText: title,
                    hintStyle: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 25,
              ),
              Flexible(
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  controller: textEditingController1,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10),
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
                    label: Text(
                      hint1,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    hintText: title1,
                    hintStyle: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 10),
            child: ElevatedButton(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                side: const BorderSide(
                  color: Color(0xFF0099CC),
                ),
              ),
              onPressed: () {
                // Navigator.of(context).pop();
                setState(() {
                  isChecked = true;
                });
              },
              child: const Text('Review & Confirm'),
            ),
          ),
        ],
      ),
    );
  }

  Widget radioDialog(String title, String leading, String trailing) {
    return Material(
      color: Colors.transparent,
      child: Theme(
        data: ThemeData(unselectedWidgetColor: Colors.white),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio(
              value: radioOption.pip,
              groupValue: _site,
              onChanged: (radiovalue) {
                setState(() {
                  _site = radiovalue as radioOption;
                });
              },
            ),
            Text(
              leading,
              style: const TextStyle(color: Colors.white),
            ),
            Radio(
              value: radioOption.price,
              groupValue: _site,
              onChanged: (value) {
                setState(() {
                  _site = value as radioOption;
                });
              },
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
            Radio(
              value: radioOption.symbol,
              groupValue: _site,
              onChanged: (value) {
                setState(() {
                  _site = value as radioOption;
                });
              },
            ),
            Text(
              trailing,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget radioDialog1(String title, String leading, String trailing) {
    return Theme(
      data: ThemeData(unselectedWidgetColor: Colors.white),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: radioOption1.pip,
            groupValue: _site1,
            onChanged: (radiovalue) {
              setState(() {
                _site1 = radiovalue as radioOption1;
              });
            },
          ),
          Text(
            leading,
            style: const TextStyle(color: Colors.white),
          ),
          Radio(
            value: radioOption1.price,
            groupValue: _site1,
            onChanged: (value) {
              setState(() {
                _site1 = value as radioOption1;
              });
            },
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          Radio(
            value: radioOption1.symbol,
            groupValue: _site1,
            onChanged: (value) {
              setState(() {
                _site1 = value as radioOption1;
              });
            },
          ),
          Text(
            trailing,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget radioDialog2(String title, String leading, String trailing) {
    return Theme(
      data: ThemeData(unselectedWidgetColor: Colors.white),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio(
            value: radioOption2.pip,
            groupValue: _site2,
            onChanged: (radiovalue1) {
              setState(() {
                _site2 = radiovalue1 as radioOption2;
              });
            },
          ),
          Text(
            leading,
            style: const TextStyle(color: Colors.white),
          ),
          Radio(
            value: radioOption2.price,
            groupValue: _site2,
            onChanged: (value) {
              setState(() {
                _site2 = value as radioOption2;
              });
            },
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          Radio(
            value: radioOption2.symbol,
            groupValue: _site2,
            onChanged: (value) {
              setState(() {
                _site2 = value as radioOption2;
              });
            },
          ),
          Text(
            trailing,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget content1(
      String label1,
      String title1,
      String label2,
      String title2,
      FocusNode myfocusnode,
      void Function(String)? onSubmitted,
      TextEditingController controllerCallback,
      final void Function(String?)? fun) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    label1,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: TextField(
                    focusNode: myfocusnode,
                    onSubmitted: onSubmitted,
                    onChanged: fun,
                    controller: controllerCallback,
                    style: const TextStyle(color: Colors.blue),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: title1,
                      hintStyle: const TextStyle(
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 20),
            alignment: Alignment.topLeft,
            child: Column(
              children: [
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    label2,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    title2,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              "Trades",
              style: TextStyle(color: Colors.white),
            ),
            SizedBox(
              width: 30,
            ),
            Text(
              "Modify Trades",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(top: 17, right: 10),
            child: const Text(
              "Submit",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          )
        ],
      ),
      body: ListView(
        children: [
          header(
            "INR ${widget.mainPageModels.value2} UNITS",
            widget.mainPageModels.value1,
            widget.mainPageModels.subtitle,
            widget.mainPageModels.description2,
            "-7.9Pips",
            "TicketNumber 5919",
          ),
          content("Unit(Min 1)", "2550", "Units Available", "104,801"),
          const SizedBox(
            height: 5,
          ),
          radioDialog("PIP", "Price", "Rupees Profit"),
          content1(
            "",
            "Take Profit(Price)",
            "PIP",
            "0.26 USD",
            myFocusNode,
            (p0) {
              // focusThis();
            },
            textEditingController2,
            (value) {
              setState(() {
                if (value!.isNotEmpty) {
                  _isShow = true;
                } else {
                  print("123tesr");
                  _isShow = false;
                }
              });
            },
          ),
          const SizedBox(
            height: 2,
          ),
          if (widget.mainPageModels.subtitle
              .toLowerCase()
              .contains("long")) ...[
            Visibility(
              visible: _isShow,
              maintainSize: true, //NEW
              maintainAnimation: true, //NEW
              maintainState: true,
              child: Padding(
                padding: const EdgeInsets.only(left: 7.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Theme(
                      data: ThemeData(unselectedWidgetColor: Colors.white),
                      child: CheckboxListTile(
                        controlAffinity: ListTileControlAffinity.leading,
                        value: isChecked,
                        title: const Text(
                          "Repurchase after sale?",
                          style: TextStyle(color: Colors.white),
                        ),
                        onChanged: (value) {
                          setState(() {
                            isChecked = !isChecked;
                            if (isChecked == true) {
                              print("object567");
                              _showTextFields = true;
                              textEditingController.text =
                                  widget.mainPageModels.units.toString();
                              textEditingController1.text =
                                  widget.mainPageModels.value2.toString();
                            } else {
                              _showTextFields = false;
                              textEditingController.text =
                                  widget.mainPageModels.units.toString();
                              textEditingController1.text =
                                  widget.mainPageModels.value2.toString();
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_showTextFields)
              repurchaseAfterSale(
                  "Repurchase Size",
                  widget.mainPageModels.units.toString(),
                  "Repurchase Price",
                  widget.mainPageModels.value2.toString()),
          ],
          if (widget.mainPageModels.subtitle
              .toLowerCase()
              .contains("short")) ...[
            Visibility(
              visible: _isShow,
              maintainSize: true, //NEW
              maintainAnimation: true, //NEW
              maintainState: true,
              child: Padding(
                padding: const EdgeInsets.only(left: 7.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Theme(
                      data: ThemeData(unselectedWidgetColor: Colors.white),
                      child: CheckboxListTile(
                        controlAffinity: ListTileControlAffinity.leading,
                        value: isChecked,
                        title: const Text(
                          "Resale after purchase?",
                          style: TextStyle(color: Colors.white),
                        ),
                        onChanged: (value) {
                          setState(() {
                            isChecked = !isChecked;
                            if (isChecked == true) {
                              print("object567");
                              textEditingController.text =
                                  widget.mainPageModels.units.toString();
                              textEditingController1.text =
                                  widget.mainPageModels.value2.toString();
                              _showTextFields = true;
                            } else {
                              _showTextFields = false;
                            }
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_showTextFields)
              repurchaseAfterSale(
                  "Resale Size",
                  widget.mainPageModels.units.toString(),
                  "Resale Price",
                  widget.mainPageModels.value2.toString()),
          ],
          const SizedBox(
            height: 5,
          ),
          radioDialog1("PIP", "Price", "Loss Amount"),
          content1(
            "",
            "Stop Loss(Price)",
            "Take Profit",
            "0.00 INR / 0.0 PIPS",
            myFocusNode1,
            (p0) {},
            textEditingController3,
            (value) {
              // focusThis1();
            },
          ),
          const SizedBox(
            height: 5,
          ),
          radioDialog2("PIP", "Price", "Rupees Loss"),
          content1(
            "",
            "Trailing Stop (Price)",
            "Stop Loss",
            "0.00 INR / 0.0 PIPS",
            myFocusNode2,
            (p0) {},
            textEditingController4,
            (value) {
              // focusThis2();
            },
          ),
          const SizedBox(
            height: 5,
          ),
          content("", "", "Trade Value", "1,758.74 INR"),
          const SizedBox(
            height: 5,
          ),
          content("", "", "Margin Required", "52.76 INR"),
          const SizedBox(
            height: 5,
          ),
          content("", "", "Margin Available", "2,171.31 INR"),
        ],
      ),
    );
  }
}
