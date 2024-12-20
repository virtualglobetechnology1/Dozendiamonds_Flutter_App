import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../DD_Navigation/stateManagement/navigation_provider.dart';
import '../../Settings/stateManagement/theme_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../create_ladder_easy/widgets/custom_container.dart';
import '../../global/constants/currency_constants.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../stateManagement/broker_info_provider.dart';

class BrokerInfoScreen extends StatelessWidget {

  late NavigationProvider navigationProvider;
  late CurrencyConstants currencyConstantsProvider;
  late BrokerInfoProvider brokerInfoProvider;
  late ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    themeProvider = Provider.of<ThemeProvider>(context, listen: true);
    currencyConstantsProvider = Provider.of<CurrencyConstants>(context, listen: true);
    brokerInfoProvider = Provider.of<BrokerInfoProvider>(context, listen: true);

    double screenWidth = screenWidthRecognizer(context);

    return WillPopScope(
      onWillPop: () async {
        navigationProvider.selectedIndex =
            navigationProvider.previousSelectedIndex;

        return false;
      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Stack(
              children: [
                Center(
                  child: Container(
                    width: screenWidth == 0 ? null : screenWidth,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20.0, right: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: AppBar().preferredSize.height * 1.5,
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      brokerInfoProvider.selectedTab = "Profile";
                                    },
                                    child: CustomContainer(
                                        borderRadius: 8,
                                        height: 50,
                                        borderColor: (themeProvider.defaultTheme)?Colors.black:Colors.white,
                                        backgroundColor: (brokerInfoProvider.selectedTab == "Profile")
                                            ? Color(0xff23a42e)
                                            : (themeProvider.defaultTheme)?Colors.white:Colors.black,
                                        child: Center(
                                          child: Text("Profile",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500)),
                                        )),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      brokerInfoProvider.selectedTab = "Holdings";
                                    },
                                    child: CustomContainer(
                                        borderRadius: 8,
                                        height: 50,
                                        borderColor: (themeProvider.defaultTheme)?Colors.black:Colors.white,
                                        backgroundColor: (brokerInfoProvider.selectedTab == "Holdings")
                                            ? Color(0xff23a42e) //Color.fromARGB(255, 193, 84, 34)
                                            : (themeProvider.defaultTheme)?Colors.white:Colors.black,
                                        child: Center(
                                          child: Text("Holdings",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500)),
                                        )),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      brokerInfoProvider.selectedTab = "Funds & Margins";
                                    },
                                    child: CustomContainer(
                                        borderColor: (themeProvider.defaultTheme)?Colors.black:Colors.white,
                                        borderRadius: 8,
                                        height: 50,
                                        backgroundColor: (brokerInfoProvider.selectedTab == "Funds & Margins")
                                            ? Color(0xff23a42e) //Color.fromARGB(255, 193, 84, 34)
                                            : (themeProvider.defaultTheme)?Colors.white:Colors.black,
                                        child: Center(
                                          child: Text("Funds & Margins",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500)),
                                        )),
                                  ),
                                )
                              ]),
                          SizedBox(height: 20),
                          (brokerInfoProvider.selectedTab == "Holdings")
                              ? Text("Holdings")
                              : (brokerInfoProvider.selectedTab == "Funds & Margins")
                              ?Text("Funds & Margins")
                              :Text("Profile"),
                        ],
                      ),
                    ),
                  ),
                ),
                CustomHomeAppBarWithProvider(
                  backButton: true,
                  widthOfWidget: screenWidth,
                  backIndex:
                  1, //these leadingAction button is not working, I have tired making it work, but it isn't.
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
