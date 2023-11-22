import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:flutter/material.dart';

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
  String totalCashAvailable = "";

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton.extended(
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
                                  totalCashAvailable,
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
                      children: [
                        const SizedBox(
                          width: 15,
                        ),
                        const Text(
                          "Add Funds",
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(
                          width: 40,
                        ),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(0, 20, 0, 20),
                            decoration: BoxDecoration(
                              color: Colors.transparent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const TextField(
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 0.7,
                                    color: Colors.white,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: Colors.white,
                                  ),
                                ),
                                hintText: 'Enter Amount',
                                hintStyle: TextStyle(color: Colors.white),
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 10),
                                border: InputBorder.none,
                                prefixIcon: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Icon(
                                    Icons.currency_rupee_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              style: kBodyText,
                            ),
                          ),
                        ),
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
