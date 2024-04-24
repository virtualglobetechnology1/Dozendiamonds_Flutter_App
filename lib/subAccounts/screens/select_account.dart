import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../subAccounts/widgets/add_account_dialog.dart';
import '../../subAccounts/widgets/select_account_confirm_dialog.dart';
import 'package:flutter/material.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';

class SelectAccount extends StatefulWidget {
  const SelectAccount({super.key});

  @override
  State<SelectAccount> createState() => _SelectAccountState();
}

class _SelectAccountState extends State<SelectAccount> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  void addAccountService(Map accountData) {
    accountData["id"] = (gridElements.length + 1).toString();
    gridElements.add(accountData);
    _updateState();
  }

  List<Map> gridElements = List.generate(
      0,
      ((int index) => {
            "id": index,
            "Account name": "Account $index",
            "Account type": index % 2 != 0
                ? "Paper trading account"
                : "Live trading account"
          }));

  ScrollController _gridScrollController = ScrollController();

  Widget accountActionMenu(int index) {
    return Container(
      child: PopupMenuButton(
        itemBuilder: (context) => <PopupMenuEntry>[
          PopupMenuItem(
            child: Row(
              children: [
                Icon(
                  Icons.mode_edit,
                  color: Colors.blue,
                ),
                SizedBox(
                  width: 10,
                ),
                Text("Edit"),
              ],
            ),
            onTap: () {},
          ),
          PopupMenuItem(
            child: Row(
              children: [
                Icon(
                  Icons.delete,
                  color: Colors.redAccent,
                ),
                SizedBox(
                  width: 10,
                ),
                Text("Delete"),
              ],
            ),
            onTap: () {
              gridElements.removeAt(index);
              _updateState();
            },
          ),
          PopupMenuItem(
            child: Row(
              children: [
                Icon(
                  Icons.clear,
                  color: Colors.greenAccent,
                ),
                SizedBox(
                  width: 10,
                ),
                Text("Cancel"),
              ],
            ),
            onTap: () {},
          ),
        ],
        color: Colors.black,
        icon: Icon(
          Icons.more_vert,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget accountLister() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      height: MediaQuery.of(context).size.height * 0.7,
      child: RawScrollbar(
        controller: _gridScrollController,
        thumbColor: Colors.blue,
        thickness: 3,
        child: GridView.builder(
          controller: _gridScrollController,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 170,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10),
          itemBuilder: (context, int index) {
            return InkWell(
              onTap: () async {
                await showDialog(
                    context: context,
                    builder: (context) {
                      return SelectAccountConfirmDialog(
                          accountDetails: gridElements[index]);
                    });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 41, 50, 58)),
                child: Column(children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [accountActionMenu(index)],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Expanded(
                    child: Text(
                      gridElements[index]["Account type"],
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: gridElements[index]["Account type"] ==
                                  "Paper trading account"
                              ? Colors.yellowAccent
                              : Colors.greenAccent),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                  Expanded(
                      child: Text(
                    gridElements[index]["Account name"],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                    ),
                  ))
                ]),
              ),
            );
          },
          itemCount: gridElements.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: AppBar().preferredSize.height * 1.2,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () async {
                          await showDialog(
                              context: context,
                              builder: (context) {
                                return AddAccountDialog(
                                    addNewAccountService: addAccountService);
                              });
                        },
                        child: Row(
                          children: [
                            Icon(Icons.add),
                            Text(
                              "Add account",
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      )
                    ],
                  ),
                  accountLister()
                ],
              ),
            ),
            CustomHomeAppBarWithProvider(
                backButton: false, leadingAction: _triggerDrawer),
          ],
        ),
      ),
    );
  }
}
