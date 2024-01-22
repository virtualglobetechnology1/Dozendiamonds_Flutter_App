import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/screens/new_screens/createladder_step2.dart';
import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:dozen_diamond/models/api_models/get_user_stock_and_ladder_response.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CreateLadder_1 extends StatefulWidget {
  const CreateLadder_1({super.key});

  @override
  State<CreateLadder_1> createState() => _CreateLadderState();
}

class _CreateLadderState extends State<CreateLadder_1> {
  TextStyle normalHead = TextStyle(fontSize: 20);
  List<Data>? stockNameAndLadder;

  void initState() {
    super.initState();
    _getUserStockAndLadder();
  }

  void updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _getUserStockAndLadder() async {
    await ApiDataProvider().getUserStockAndLadder().then((value) {
      if (value!.status!) {
        print("Here is the stock name: ${value.data}");
        stockNameAndLadder = value.data!;
        updateState();
      } else {
        print("Error: ${value.message}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:
            // Expanded(
            //   child:
            Stack(
          children: [
            SingleChildScrollView(
              child: stockNameAndLadder == null
                  ? CircularProgressIndicator()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: AppBar().preferredSize.height * 1.2,
                        ),
                        Container(
                          margin: EdgeInsets.all(18),
                          child:
                              Text("Build Ladders for...", style: normalHead),
                        ),
                        // Expanded(
                        // child:

                        Container(
                            margin: EdgeInsets.all(18),
                            child: Column(
                              children: [
                                for (int j = 0;
                                    j < stockNameAndLadder!.length;
                                    j++)
                                  Container(
                                    margin: EdgeInsets.only(top: 5),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: Colors
                                            .white, // Specify the border color
                                        width: 2.0, // Specify the border width
                                      ),
                                      // color: Colors.purple,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 40.0),
                                              child: Text(
                                                  stockNameAndLadder![0]
                                                          .stockName ??
                                                      "no stockNameAndLadder",
                                                  style: normalHead),
                                            ),
                                            SizedBox(
                                              width: 150,
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                Fluttertoast.showToast(
                                                    msg:
                                                        "These feature is locked");
                                              },
                                              icon: Icon(
                                                Icons.remove_circle_outline,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          margin: EdgeInsets.only(left: 60),
                                          child: Column(
                                            children: [
                                              for (int i = 0;
                                                  i <
                                                      stockNameAndLadder![j]
                                                          .ladderName!
                                                          .length;
                                                  i++)
                                                Text(
                                                    " ${stockNameAndLadder?[j].ladderName?[i].ladStockName} ${stockNameAndLadder?[j].ladderName?[i].ladLadderName} - ${stockNameAndLadder?[j].ladderName?[i].ladStatus}" ??
                                                        "No ladder",
                                                    style: TextStyle(
                                                        fontSize: 15)),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            )),

                        // ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 40.0),
                          child: Center(
                            child: ElevatedButton(
                                onPressed: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (context) => CreateLadder_2(
                                          stockNameAndLadder![0].stockName,
                                          stockNameAndLadder?[0]
                                              .ladderName?[0]
                                              .ladLadderName)));
                                },
                                child: Text(
                                    "Select ${stockNameAndLadder![0].stockName} Parameters")),
                          ),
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
      ),
      // ),
    );
  }
}
