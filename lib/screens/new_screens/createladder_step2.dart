import 'package:dozen_diamond/screens/new_screens/createladder_step3.dart';
import 'package:flutter/material.dart';
import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';

class CreateLadder_2 extends StatefulWidget {
  final String? stockName;
  final String? ladStockName; // Declare the stockName parameter

  const CreateLadder_2(this.stockName, this.ladStockName, {Key? key})
      : super(key: key);
  @override
  State<CreateLadder_2> createState() => _CreateLadder_2State();
}

class _CreateLadder_2State extends State<CreateLadder_2> {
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
                          child: Text("Select Prices",
                              style: TextStyle(fontSize: 18)),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 30.0, right: 20.0),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Target Prices",
                                      style: TextStyle(fontSize: 16)),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.30,
                                    child: TextFormField(
                                      decoration:
                                          allocatedAmountFieldDecoration(),
                                      keyboardType: TextInputType.number,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Initial Buy Prices",
                                      style: TextStyle(fontSize: 16)),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.30,
                                    child: TextFormField(
                                      decoration:
                                          allocatedAmountFieldDecoration(),
                                      keyboardType: TextInputType.number,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Minimum Prices",
                                      style: TextStyle(fontSize: 16)),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.30,
                                    child: TextFormField(
                                      decoration:
                                          allocatedAmountFieldDecoration(),
                                      keyboardType: TextInputType.number,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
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
                                Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => CreateLadder_3(
                                        widget.stockName,
                                        widget.ladStockName)));
                              },
                              child: Text("Select ladder Initial Buy")),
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
