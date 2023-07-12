import 'package:dozen_diamond/screens/login_page.dart';
import 'package:dozen_diamond/screens/new_screens/main_page.dart';
import 'package:dozen_diamond/screens/new_screens/support_app_page.dart';
import 'package:dozen_diamond/screens/wallet.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../core/custom_colors_light.dart';
import '../screens/new_screens/about_app_page.dart';
import '../screens/settings_page.dart';

class NavigationDrawerWidget extends StatefulWidget {
  final Function? updateIndex;
  const NavigationDrawerWidget({super.key, this.updateIndex});

  @override
  State<NavigationDrawerWidget> createState() => _NavigationDrawerWidgetState();
}

class _NavigationDrawerWidgetState extends State<NavigationDrawerWidget> {
  String username = "";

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
                    color: Colors.white,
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
                color: Colors.white,
                height: 0.3,
              ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: const ListTile(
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
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     onTap: () {
              //       Navigator.of(context).pop();
              //       Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //               builder: (context) => const FavoriteChartPage()
              //               // const MpinPage(),
              //               ));
              //     },
              //     leading: const Icon(
              //       Icons.access_alarm_rounded,
              //       color: Colors.white70,
              //     ),
              //     title: const Text(
              //       'favouriteChart',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     onTap: () async {
              //       Navigator.of(context).pop();
              //       const url =
              //           "https://api.fyers.in/api/v2/generate-authcode?client_id=QBPMQLHU6X-100&redirect_uri=http://virtualglobetechnology.com/dozendiamonds&response_type=code&state=sample_state";
              //       if (await canLaunchUrlString(url)) {
              //         await launchUrlString(url);
              //       }
              //     },
              //     leading: const Icon(
              //       Icons.web,
              //       color: Colors.white70,
              //     ),
              //     title: const Text(
              //       'Web View',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     onTap: () async {
              //       Navigator.of(context).pop();
              //       final temp = await Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => const MainPage(),
              //         ),
              //       );
              //       print("adklgnadn$temp");
              //       if (temp == null) {
              //         print("soidnhgn");
              //         // Navigator.of(context).pop();
              //         if (widget.updateIndex != null) {
              //           widget.updateIndex!(0);
              //         }
              //       }
              //     },
              //     leading: const Icon(
              //       Icons.bar_chart_rounded,
              //       size: 25,
              //       color: Colors.white70,
              //     ),
              //     title: const Text(
              //       'Ladder Simulation',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Wallet(),
                      ),
                    );
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_wallet.png",
                    width: 25,
                    color: Colors.white,
                  ),
                  title: const Text(
                    'Account',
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainPage(
                            enableBackButton: true, enableMenuButton: false),
                      ),
                    );
                  },
                  leading: Image.asset(
                    "lib/assets/icons/suitcase.png",
                    width: 25,
                    color: Colors.white,
                  ),
                  title: const Text(
                    'Holdings',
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
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     onTap: () {
              //       Navigator.of(context).pop();
              //     },
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_investments.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Investment',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_popular_icon.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Top 100',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_market.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Stock Market',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_news.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'News',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // InkWell(
              //   onTap: () {
              //     Navigator.of(context).pop();
              //   },
              //   child: Container(
              //     decoration: const BoxDecoration(
              //       color: Color(0xFF15181F),
              //     ),
              //     child: ListTile(
              //       leading: Image.asset(
              //         "lib/assets/icons/order_book.png",
              //         width: 25,
              //         color: Colors.white,
              //       ),
              //       title: const Text(
              //         'Order Book',
              //         style: kBodyTextbig,
              //       ),
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_terms_of_use.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Terms of use',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_privacy_policy.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Privacy Policy',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              // Container(
              //   decoration: const BoxDecoration(
              //     color: Color(0xFF15181F),
              //   ),
              //   child: ListTile(
              //     leading: Image.asset(
              //       "lib/assets/icons/ic_change_password.png",
              //       width: 25,
              //       color: Colors.white,
              //     ),
              //     title: const Text(
              //       'Change Password',
              //       style: kBodyTextbig,
              //     ),
              //   ),
              // ),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF15181F),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return const SupportAppPage(
                          title: 'Faqs',
                        );
                      },
                    ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_faqs.png",
                    width: 25,
                    color: Colors.white,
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
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return const SupportAppPage(
                          title: 'Support',
                        );
                      },
                    ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_support.png",
                    width: 25,
                    color: Colors.white,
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
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return const AboutAppPage(
                          title: 'About',
                        );
                      },
                    ));
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_about.png",
                    width: 25,
                    color: Colors.white,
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
                    Navigator.of(context).pop();
                    SharedPreferences.getInstance().then((value) async {
                      await value.remove("reg_id");
                      await value.remove("reg_user");
                      if (mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      }
                    });
                  },
                  leading: Image.asset(
                    "lib/assets/icons/ic_logout.png",
                    width: 25,
                    color: Colors.white,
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
