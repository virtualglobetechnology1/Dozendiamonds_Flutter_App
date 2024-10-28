import 'package:dozen_diamond/manage_brokers/stateManagement/manage_brokers_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/widgets/custom_container.dart';
import '../IIFL/screens/iifl_enter_client_id_and_secret_key_screen.dart';
import '../upstox/screens/upstox_enter_client_id_and_secret_key_screen.dart';

class BrokerList extends StatelessWidget {

  late ManageBrokersProvider manageBrokersProvider;

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    manageBrokersProvider = Provider.of<ManageBrokersProvider>(context, listen: true);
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
                        height: AppBar().preferredSize.height * 1.5,
                      ),

                      Container(
                        margin: EdgeInsets.fromLTRB(20, 0, 5, 0),
                        child: Text(
                          "Brokers",
                          style:
                          TextStyle(
                              fontSize: 25,
                              color: Color(0xFFffffff),
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ),

                      SizedBox(
                        height: 10,
                      ),

                      ...manageBrokersProvider.brokerList
                          .map((analysisType) => analysisButton(analysisType, context))
                          .toList(),


                    ],
                  ),
                ),
              ),


              CustomHomeAppBarWithProvider(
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

  Widget analysisButton(String broker, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8.0, bottom: 8),
      child: CustomContainer(
        onTap: () {
          if(broker == "Upstox") {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => UpstoxEnterClientIdAndSecretKey(),
              ),
            );
          } else if(broker == "IIFL") {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => IiflEnterClientIdAndSecretKey(),
              ),
            );
          } else {

            Fluttertoast.showToast(
                msg: 'This broker will unlock soon!');

          }

        },
        backgroundColor: Colors.blue,
          borderColor: Colors.white,
        borderWidth: 1,
          borderRadius: 15,
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 8, top: 8, bottom: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  broker,
                  style: TextStyle(
                      color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 18
                  ),
                ),

                Icon(
                  Icons.arrow_forward_ios,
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
}
