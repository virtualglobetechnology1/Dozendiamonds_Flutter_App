import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';
import 'package:flutter/material.dart';

import '../widgets/bottom_nav_bar.dart';
import '../widgets/nav_drawer.dart';
import '../widgets/withdrawal_option.dart';

class Wallet extends StatefulWidget {
  const Wallet({
    super.key,
  });

  @override
  State<Wallet> createState() => _WalletState();
}

final GlobalKey<ScaffoldState> _key = GlobalKey();

class _WalletState extends State<Wallet> {
  void _triggerDrawer() {
    print("object786");
    _key.currentState!.openDrawer();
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
                    height: 200,
                    padding: const EdgeInsets.only(
                      top: 20,
                      bottom: 10,
                    ),
                    margin: const EdgeInsets.only(
                      top: 20,
                      bottom: 0,
                    ),

                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Text(
                            "Availabe Balance",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          const Text(
                            "₹10,250.00",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor:
                                              MaterialStateProperty.all(
                                                  Colors.green)),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const BottomNavigationbar(
                                              switchIndex: 2,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                        builder: (context) =>
                                            const WithdrawalOptionDialogBox(),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: const BorderSide(
                                          width: 1.5, color: Colors.blue),
                                      backgroundColor: Colors.white,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                          ),
                        ]),
                  ),
                  Transaction("2022-12-01", "1000 Dr", "1500",
                      "as3adfgjh13as3o", 'debit'),
                  Transaction("2022-11-05", "500 cr", "2500", "as3adfgjh13as3o",
                      'credit'),
                  Transaction("2022-11-10", "500 Dr", "1500", "as234as21s3as3o",
                      'debit'),
                  Transaction("2022-11-10", "1000 cr", "2000", "as4a2s3sqwes3o",
                      'credit'),
                  Transaction("2022-11-10", "200 cr", "1000",
                      "as3ae2t1si3unas3o", 'credit'),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                            onPressed: () {},
                            child: const Text(
                              "Veiw Statement",
                              style: TextStyle(fontSize: 15),
                            )),
                      ],
                    ),
                  )
                ],
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
            )
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class Transaction extends StatelessWidget {
  Transaction(this.date, this.amount, this.balance, this.id, this.type,
      {super.key});
  String date, amount, balance, id, type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(date, style: const TextStyle(fontSize: 20)),
              Text(
                amount,
                style: TextStyle(
                  fontSize: 20,
                  color:
                      type == 'credit' ? Colors.greenAccent : Colors.redAccent,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "UPI Id : $id",
                style: const TextStyle(color: Colors.grey, fontSize: 15),
              ),
              Text("Balance : $balance Rs",
                  style: const TextStyle(color: Colors.grey, fontSize: 15)),
            ],
          ),
          const Divider(
            color: Color.fromARGB(255, 212, 212, 212),
          )
        ],
      ),
    );
  }
}
