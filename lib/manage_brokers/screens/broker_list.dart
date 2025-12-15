import 'package:dozen_diamond/manage_brokers/angle_one/screens/enter_angle_one_details_screen.dart';
import 'package:dozen_diamond/manage_brokers/shoonya/screens/enter_shoonya_details_screen.dart';
import 'package:dozen_diamond/manage_brokers/stateManagement/manage_brokers_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider_new.dart';
import '../../global/constants/custom_colors_light.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/widgets/custom_container.dart';
import '../5paisa/screens/enter_paach_paisa_details_screen.dart';
import '../ICICISecurities/screens/enter_icici_security_details_screen.dart';
import '../IIFL/screens/iifl_enter_client_id_and_secret_key_screen.dart';
import '../kotak_neo/screens/enter_kotak_neo_details_screen.dart';
import '../models/broker_data.dart';
import '../motilal_oswal/screens/enter_motilal_oswal_details_screen.dart';
import '../profitmart/screens/enter_profitmart_details_screen.dart';
import '../smc/screens/enter_smc_details_screen.dart';
import '../upstox/screens/upstox_enter_client_id_and_secret_key_screen.dart';
import '../zerodha/screens/enter_zerodha_details_screen.dart';
import 'enter_broker_details_screen.dart';

class BrokerList extends StatefulWidget {
  @override
  State<BrokerList> createState() => _BrokerListState();
}

class _BrokerListState extends State<BrokerList> {
  late ManageBrokersProvider manageBrokersProvider;

  @override
  void initState() {
    super.initState();

    manageBrokersProvider = Provider.of<ManageBrokersProvider>(context, listen: false);
    manageBrokersProvider.fetchBrokers();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    manageBrokersProvider =
        Provider.of<ManageBrokersProvider>(context, listen: true);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: screenWidth == 0 ? null : screenWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 45,
                      ),
                      // SizedBox(
                      //   height: AppBar().preferredSize.height * 1.5,
                      // ),
                      Container(
                        margin: EdgeInsets.fromLTRB(20, 0, 5, 0),
                        child: Text(
                          "Brokers",
                          style: TextStyle(
                              fontSize: 25,
                              color: Color(0xFFffffff),
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      brokerSearchBar(),
                      SizedBox(
                        height: 10,
                      ),
                      ...(manageBrokersProvider
                                  .searchBrokerTextEditingController.text ==
                              "")
                          ? manageBrokersProvider.brokerList
                              .map((analysisType) =>
                                  analysisButton(analysisType, context))
                              .toList()
                          : manageBrokersProvider.searchedBrokerList
                              .map((analysisType) =>
                                  analysisButton(analysisType, context))
                              .toList(),
                    ],
                  ),
                ),
              ),
              CustomHomeAppBarWithProviderNew(
                backButton: true,
                widthOfWidget: screenWidth,
                isForPop:
                    true, //these leadingAction button is not working, I have tired making it work, but it isn't.
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget analysisButton(BrokerData broker, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8.0, bottom: 0),
      child: CustomContainer(
        onTap: () {
          // if(broker['is_login'] == true) {
          //
          //   Fluttertoast.showToast(msg: 'Logout successfully');
          //
          // } else {

            // bool isAnyBrokerLoggedIn = manageBrokersProvider.brokerList.any((broker) => broker['is_login'] == true);
            //
            // if (isAnyBrokerLoggedIn) {
            //   Fluttertoast.showToast(msg: 'Logout from other broker');
            // } else {

              if (broker.brokerName == "Upstox") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => UpstoxEnterClientIdAndSecretKey(),
                  ),
                );
              } else if (broker.brokerName == "IIFL") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => IiflEnterClientIdAndSecretKey(),
                  ),
                );
              } else if (broker.brokerName == "ICICI Securities") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterIciciSecurityDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "Kotak Neo") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterKotakNeoDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "SMC") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterSmcDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "5Paisa") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterPaachPaisaDetailsScreen(),
                  ),
                );
              }  else if (broker.brokerName == "Angel One") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterAngleOneDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "Motilal Oswal") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterMotilalOswalDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "Shoonya") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterShoonyaDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "Profitmart") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterProfitmartDetailsScreen(),
                  ),
                );
              } else if (broker.brokerName == "Zerodha") {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => EnterZerodhaDetailsScreen(),
                  ),
                );
              } else {
                // Navigator.of(context).push(
                //   MaterialPageRoute(
                //     builder: (context) => EnterProfitmartDetailsScreen(),
                //   ),
                // );

                Fluttertoast.showToast(msg: 'This broker will unlock soon!');
              }

            // }

          // }

        },
        backgroundColor: Colors.transparent, //Colors.blue[900],
        borderColor: Colors.transparent, //Colors.white,
        borderWidth: 1,
        borderRadius: 15,
        child: Padding(
          padding:
              const EdgeInsets.only(left: 20, right: 8, top: 8, bottom: 8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        broker.brokerImage ?? "-",
                        // (broker == "Upstox")
                        //     ?"lib/manage_brokers/assets/upstox.jpeg"
                        //     :(broker == "ICICI Securities")
                        //     ?"lib/manage_brokers/assets/icici.png"
                        //     :(broker == "IIFL")
                        //     ?"lib/manage_brokers/assets/iifl.png"
                        //     :(broker == "Angel One")
                        //     ?"lib/manage_brokers/assets/angel_one.png"
                        //     :(broker == "Zerodha")
                        //     ?"lib/manage_brokers/assets/zerodha.jpeg"
                        //     :"lib/manage_brokers/assets/upstox.jpeg",
                        height: 30,
                        width: 30,
                      ),
                      SizedBox(width: 10),
                      Text(
                        broker.brokerName ?? "-",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 18),
                      ),
                    ],
                  ),
                  (broker.isLoggedIn!)?GestureDetector(
                    onTap: () {
                      Fluttertoast.showToast(msg: 'Logout successfully');
                    },
                    child: Text(
                      "Logout"
                    ),
                  ):Icon(
                    // Icons.check,
                    Icons.arrow_forward_ios,
                    color: Colors.blue,
                    size: 15,
                  )
                ],
              ),
              Divider(
                color: Colors.white,
              )
            ],
          ),
        ),
        // child: ListTile(
        //     title: Text(
        //         broker,
        //       style: TextStyle(
        //         color: Colors.white
        //       ),
        //     ),
        //   trailing: Icon(
        //     Icons.arrow_forward_ios,
        //     color: Colors.white,
        //   ),
        // )
      ),
    );
  }

  Widget brokerSearchBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 8.0),
      child: TextField(
        onChanged: (value) {
          manageBrokersProvider.searchBrokers(value);
        },
        textInputAction: TextInputAction.search,
        controller: manageBrokersProvider.searchBrokerTextEditingController,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              color: Colors.white,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 0.7,
              color: Colors.white,
            ),
          ),
          hintText: 'Search Broker',
          hintStyle: TextStyle(
              color: false // value.defaultTheme
                  ? Colors.black54
                  : Colors.white),
          contentPadding: EdgeInsets.symmetric(vertical: 10),
          border: InputBorder.none,
          prefixIcon: Padding(
            padding: EdgeInsets.all(5.0),
            child: Icon(
              Icons.search,
              color: false // value.defaultTheme
                  ? Colors.black
                  : Colors.white,
            ),
          ),
        ),
        style: kBodyText,
      ),
    );
  }
}
