import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../global/widgets/custom_container.dart';
import '../stateManagement/navigation_provider.dart';

class BottomNavBarNew extends StatefulWidget {
  const BottomNavBarNew({super.key});

  @override
  State<BottomNavBarNew> createState() => _BottomNavBarNewState();
}

class _BottomNavBarNewState extends State<BottomNavBarNew> {

  late NavigationProvider navigationProvider;

  @override
  Widget build(BuildContext context) {

    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    double screenWidth = screenWidthRecognizer(context);
    return Container(
      width: screenWidth,
      height: 75,
      child: Scaffold(
        body: Stack(
          children: [

            Positioned(
              bottom: 0,
              child: Container(
                height: 65, //57,
                width: screenWidth,
                color: Color(0xff2c2c31),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomContainer(
                  onTap: () {
                    navigationProvider.selectedIndex = 0;
                  },
                  height: 75,
                  width: 71,
                  backgroundColor: (navigationProvider.selectedIndex == 0)
                      ?Color(0xff2c2c31)
                      :Colors.transparent,
                  padding: 0,
                  borderRadius: 100,
                  paddingEdge: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        "lib/DD_Navigation/assets/home_icon_image.png",
                        height: 24,
                        width: 24,
                        color: (navigationProvider.selectedIndex == 0)
                            ?Color(0xff1a94f2):Colors.white,
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Home",
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          color: (navigationProvider.selectedIndex == 0)
                              ?Color(0xff1a94f2):Colors.white,
                        ),
                      )
                    ],
                  ),
                ),

                CustomContainer(
                  onTap: () {
                    navigationProvider.selectedIndex = 3;
                  },
                  height: 75,
                  width: 71,
                  backgroundColor: (navigationProvider.selectedIndex == 3)
                      ?Color(0xff2c2c31):Colors.transparent,
                  padding: 0,
                  borderRadius: 100,
                  paddingEdge: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        "lib/DD_Navigation/assets/ladder_icon_image.png",
                        height: 24,
                        width: 24,
                        color: (navigationProvider.selectedIndex == 3)
                            ?Color(0xff1a94f2):Colors.white,
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Ladder",
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          color: (navigationProvider.selectedIndex == 3)
                              ?Color(0xff1a94f2):Colors.white,
                        ),
                      )
                    ],
                  ),
                ),

                CustomContainer(
                  onTap: () {
                    navigationProvider.selectedIndex = 19;
                  },
                  height: 75,
                  width: 71,
                  backgroundColor: (navigationProvider.selectedIndex == 19)
                      ?Color(0xff2c2c31):Colors.transparent,
                  padding: 0,
                  borderRadius: 100,
                  paddingEdge: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        "lib/DD_Navigation/assets/watchlist_icon_image.png",
                        height: 24,
                        width: 24,
                        color: (navigationProvider.selectedIndex == 19)
                            ?Color(0xff1a94f2):Colors.white,
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Watchlist",
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          color: (navigationProvider.selectedIndex == 19)
                              ?Color(0xff1a94f2):Colors.white,
                        ),
                      )
                    ],
                  ),
                ),

                CustomContainer(
                  onTap: () {
                    navigationProvider.selectedIndex = 1;
                  },
                  height: 75,
                  width: 71,
                  backgroundColor: (navigationProvider.selectedIndex == 1)
                      ?Color(0xff2c2c31):Colors.transparent,
                  padding: 0,
                  borderRadius: 100,
                  paddingEdge: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        "lib/DD_Navigation/assets/trade_icon_image.png",
                        height: 24,
                        width: 24,
                        color: (navigationProvider.selectedIndex == 1)
                            ?Color(0xff1a94f2):Colors.white,
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Trade",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: (navigationProvider.selectedIndex == 1)
                              ?Color(0xff1a94f2):Colors.white,
                        ),
                      )
                    ],
                  ),
                ),

                CustomContainer(
                  onTap: () {
                    navigationProvider.selectedIndex = 2;
                  },
                  height: 75,
                  width: 71,
                  backgroundColor: (navigationProvider.selectedIndex == 2)
                      ?Color(0xff2c2c31):Colors.transparent,
                  padding: 0,
                  borderRadius: 100,
                  paddingEdge: EdgeInsets.zero,
                  margin: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        "lib/DD_Navigation/assets/analytics_icon_image.png",
                        height: 24,
                        width: 24,
                        color: (navigationProvider.selectedIndex == 2)
                            ?Color(0xff1a94f2):Colors.white,
                      ),

                      SizedBox(
                        height: 2,
                      ),

                      Text(
                        "Analytics",
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          color: (navigationProvider.selectedIndex == 2)
                              ?Color(0xff1a94f2):Colors.white,
                        ),
                      )
                    ],
                  ),
                ),


              ],
            )

          ],
        ),
      ),
    );
  }
}
