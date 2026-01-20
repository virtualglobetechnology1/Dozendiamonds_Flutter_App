import 'package:dozen_diamond/manage_brokers/angle_one/screens/enter_angle_one_details_screen.dart';
import 'package:dozen_diamond/manage_brokers/sharekhan/screens/enter_sharekhan_details_screen.dart';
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

    manageBrokersProvider = Provider.of<ManageBrokersProvider>(
      context,
      listen: false,
    );
    manageBrokersProvider.fetchBrokers();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    manageBrokersProvider = Provider.of<ManageBrokersProvider>(
      context,
      listen: true,
    );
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
                      SizedBox(height: 45),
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
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      brokerSearchBar(),
                      SizedBox(height: 10),
                      ...(manageBrokersProvider
                                  .searchBrokerTextEditingController
                                  .text ==
                              "")
                          ? manageBrokersProvider.brokerList
                                .map(
                                  (analysisType) =>
                                      analysisButton(analysisType, context),
                                )
                                .toList()
                          : manageBrokersProvider.searchedBrokerList
                                .map(
                                  (analysisType) =>
                                      analysisButton(analysisType, context),
                                )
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  // final Map<String, Widget Function()> brokerRoutes = {
  //   "Upstox": () => UpstoxEnterClientIdAndSecretKey(),
  //   "IIFL": () => IiflEnterClientIdAndSecretKey(),
  //   "ICICI Securities": () => EnterIciciSecurityDetailsScreen(),
  //   "Kotak Neo": () => EnterKotakNeoDetailsScreen(),
  //   "SMC": () => EnterSmcDetailsScreen(),
  //   "5Paisa": () => EnterPaachPaisaDetailsScreen(),
  //   "Angel One": () => EnterAngleOneDetailsScreen(),
  //   "Motilal Oswal": () => EnterMotilalOswalDetailsScreen(),
  //   "Shoonya": () => EnterShoonyaDetailsScreen(),
  //   "Profitmart": () => EnterProfitmartDetailsScreen(),
  //   "Zerodha": () => EnterZerodhaDetailsScreen(),
  //   "Sharekhan": () => EnterSharekhanDetailsScreen(),
  // };

  Widget analysisButton(BrokerData broker, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, left: 8, right: 8.0, bottom: 0),
      child: Container(
        foregroundDecoration: BoxDecoration(
          color: (broker.isIntegratedIntoSystem == true)
              ?Colors.transparent
              :Colors.grey.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8)
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white
            ),
            
          ),
          borderRadius: BorderRadius.circular(8)
        ),
        child: InkWell(

          hoverColor: Colors.transparent,
          onTap: () {
            final screenBuilder =
                broker.isIntegratedIntoSystem ??
                false; //brokerRoutes[broker.brokerName];

            if (screenBuilder) {
              manageBrokersProvider.selectedBroker = broker;
              manageBrokersProvider.selectedBrokerFields = broker.fields ?? [];

              if (broker.brokerName != "Zerodha") {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => EnterBrokerDetailsScreen()),
                );
              } else {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => EnterZerodhaDetailsScreen()));
              }
            } else {
              Fluttertoast.showToast(msg: 'This broker will unlock soon!');
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20.0),
            child: Row(
              children: [
              ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    (broker.isIntegratedIntoSystem == true)
                        ?Colors.transparent
                        :Colors.grey, // The color doesn't matter much with BlendMode.saturation
                    BlendMode.saturation,
                  ),
                  child: Image.network(
                    broker.brokerImage ?? "",
                    height: 30,
                    width: 30,
                    errorBuilder: (context, error, s) {
                      return Icon(Icons.image, size: 30);
                    },
                  ),
                ),

                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    broker.brokerName ?? "-",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                    ),
                  ),
                ),
          
                (broker.isLoggedIn!)
                    ? GestureDetector(
                  onTap: () {
                    Fluttertoast.showToast(msg: 'Logout successfully');
                  },
                  child: Text("Logout"),
                ) : Icon(
                  Icons.arrow_forward_ios,
                  color: (broker.isIntegratedIntoSystem == true)
                      ?Colors.blue
                      :Colors.grey,
                  size: 15,
                ),
              ],
            ),
          ),
        ),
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
            borderSide: BorderSide(width: 1, color: Colors.white),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 0.7, color: Colors.white),
          ),
          hintText: 'Search Broker',
          hintStyle: TextStyle(
            color:
                false // value.defaultTheme
                ? Colors.black54
                : Colors.white,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 10),
          border: InputBorder.none,
          prefixIcon: Padding(
            padding: EdgeInsets.all(5.0),
            child: Icon(
              Icons.search,
              color:
                  false // value.defaultTheme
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
