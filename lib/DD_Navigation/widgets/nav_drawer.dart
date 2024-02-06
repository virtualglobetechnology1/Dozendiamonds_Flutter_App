import '../../reusableConstantServices/notknown/helper.dart';
import '../../settings/screens/support_app_page.dart';
import '../../subAccounts/screens/select_account.dart';
import '../../ZH_analysis/screens/select_analysis_type.dart';
import '../../F_funds/screens/wallet.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../reusableConstantServices/constants/custom_colors_light.dart';
import '../../settings/screens/settings_page.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';

class NavigationDrawerWidget extends StatefulWidget {
  final Function? updateIndex;
  const NavigationDrawerWidget({super.key, this.updateIndex});

  @override
  State<NavigationDrawerWidget> createState() => _NavigationDrawerWidgetState();
}

class _NavigationDrawerWidgetState extends State<NavigationDrawerWidget> {
  String username = "";
  bool showAccountOption = false;
  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((value) {
      setState(() {
        username = value.getString("reg_user") ?? "";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(4.0)),
      child: Drawer(
        elevation: 10,
        child: Container(
          color: const Color(0xFF15181F),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.07),
              Column(
                children: [
                  Image.asset(
                    "lib/assets/images/ic_profile.png",
                    color: Colors.white70,
                    height: 80,
                    width: 80,
                  ),
                  Text(
                    username,
                    style: kBodyText,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(
                thickness: 0.8,
                color: Colors.white70,
                height: 0.3,
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Fluttertoast.showToast(
                        msg: "This feature will unlock soon");
                    // Navigator.of(context).pop();
                    // Navigator.of(context).push(MaterialPageRoute(
                    //   builder: (context) {
                    //     return SupportAppPage(
                    //       updateIndex: widget.updateIndex,
                    //       title: 'Profile',
                    //     );
                    //   },
                    // ));
                  },
                  leading: Icon(
                    FontAwesomeIcons.solidUser,
                    size: 25,
                    color: Colors.white70,
                  ),
                  title: Text(
                    'Profile',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    showAccountOption = !showAccountOption;
                    _updateState();
                    // Navigator.of(context).pop();
                    // Navigator.of(context).pushReplacement(MaterialPageRoute(
                    //   builder: (context) {
                    //     return BottomNavigationbar(
                    //       enableBackButton: false,
                    //       enableMenuButton: true,
                    //       switchIndex: 0,
                    //     );
                    //   },
                    // ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_wallet.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  trailing: Icon(
                    showAccountOption
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Account',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              if (showAccountOption) ...[
                Divider(
                  color: Colors.white70,
                  height: 1,
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      Fluttertoast.showToast(
                          msg: "This feature will unlock soon");
                    },
                    // leading: Image.asset(
                    //   "lib/assets/icons/suitcase.png",
                    //   width: 25,
                    //   color: Colors.white70,
                    // ),
                    title: Container(
                      margin: EdgeInsets.only(left: 70),
                      child: const Text(
                        'Rebalance frequency',
                        style: kBodyTextbig,
                      ),
                    ),
                  ),
                ),
                Divider(
                  color: Colors.white70,
                  height: 1,
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      Fluttertoast.showToast(
                          msg: "This feature will unlock soon");
                    },
                    // leading: Image.asset(
                    //   "lib/assets/icons/suitcase.png",
                    //   width: 70,
                    //   color: Colors.white70,
                    // ),
                    title: Container(
                      margin: EdgeInsets.only(left: 70),
                      child: const Text(
                        'Review allocation',
                        style: kBodyTextbig,
                      ),
                    ),
                  ),
                ),
                Divider(
                  color: Colors.white70,
                  height: 1,
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF15181F),
                  ),
                  child: ListTile(
                    onTap: () {
                      Fluttertoast.showToast(
                          msg: "This feature will unlock soon");
                    },
                    // leading: Image.asset(
                    //   "lib/assets/icons/suitcase.png",
                    //   width: 70,
                    //   color: Colors.white70,
                    // ),
                    title: Container(
                      margin: EdgeInsets.only(left: 70),
                      child: const Text(
                        'Review ladder',
                        style: kBodyTextbig,
                      ),
                    ),
                  ),
                ),
                Divider(
                  color: Colors.white70,
                  height: 1,
                ),
              ],
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) {
                        return BottomNavigationbar(
                          enableBackButton: false,
                          enableMenuButton: true,
                          switchIndex: 3,
                          goToIndex: 1,
                        );
                      },
                    ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/suitcase.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Trade',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return SelectAnalysisType();
                      },
                    ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/data-analytics-icon.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Analytics',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const SettingPage(),
                    ),
                  );
                },
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF15181F),
                  ),
                  child: const ListTile(
                    leading: Icon(
                      Icons.settings_rounded,
                      color: Colors.white70,
                    ),
                    title: Text(
                      "Settings",
                      style: kBodyTextbig,
                    ),
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Fluttertoast.showToast(
                        msg: "This feature will unlock soon");
                    // Navigator.of(context).pop();
                    // Navigator.of(context).push(MaterialPageRoute(
                    //   builder: (context) {
                    //     // return SupportAppPage(
                    //     //   updateIndex: widget.updateIndex,
                    //     //   title: 'Faqs',
                    //     // );
                    //     // return SelectAccount();
                    //   },
                    // ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_faqs.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Faqs',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    // Navigator.of(context).pop();
                    // Navigator.of(context).push(MaterialPageRoute(
                    //   builder: (context) {
                    //     return SupportAppPage(
                    //       title: 'Support',
                    //       updateIndex: widget.updateIndex,
                    //     );
                    //   },
                    // ));
                    Fluttertoast.showToast(
                        msg: "This feature will unlock soon");
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_support.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Support',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    // Navigator.of(context).pop();
                    // Navigator.of(context).push(MaterialPageRoute(
                    //   builder: (context) {
                    //     return SupportAppPage(
                    //       updateIndex: widget.updateIndex,
                    //       title: 'About',
                    //     );
                    //   },
                    // ));
                    Fluttertoast.showToast(
                        msg: "This feature will unlock soon");
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_about.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'About',
                    style: kBodyTextbig,
                  ),
                ),
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    showCustomAlertDialogFromHelper(
                        context, "Are you sure you want to logout", () {
                      SharedPreferences.getInstance().then((value) async {
                        await value.remove("reg_id");
                        await value.remove("reg_user");
                        Navigator.of(context).pop();
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            '/', (Route<dynamic> route) => false);
                      });
                    });
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_logout.png",
                    width: 25,
                    color: Colors.white70,
                  ),
                  title: const Text(
                    'Log Out',
                    style: kBodyTextbig,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
