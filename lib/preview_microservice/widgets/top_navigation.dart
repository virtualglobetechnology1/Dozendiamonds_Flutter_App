import 'package:dozen_diamond/DD_Navigation/stateManagement/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../DD_Navigation/widgets/common_screen.dart';
import '../screens/preview_microservice_screen.dart';

class TopNavigation {
  static Widget TopBarNavigation(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ElevatedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFF0099CC),
          padding:
          const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          side: const BorderSide(
            color: Color(0xFF0099CC),
          ),
        ),
        onPressed: () {
          final navigationProvider = Provider.of<NavigationProvider>(context, listen: false);
          navigationProvider.previousSelectedIndex = 12;
          navigationProvider.selectedIndex = 12;
          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) =>
              CommonScreen()), (Route<dynamic> route) => false);

          // Navigator.pushAndRemoveUntil(
          //   context,
          //   MaterialPageRoute(builder: (context) => PreviewMicroserviceScreen())
          // );
          // Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) =>
          //     PreviewMicroserviceScreen()), (Route<dynamic> route) => false);
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 15,
              color: Colors.white,
            ),

            SizedBox(
              width: 5,
            ),

            const Text(
              'Back to Microservices',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                fontSize: 16
              ),
            ),
            SizedBox(
              width: 5,
            ),
          ],
        ),
      ),
      // child: GestureDetector(
      //   onTap: () {
      //     Navigator.pushReplacement(
      //       context,
      //       MaterialPageRoute(builder: (context) => PreviewMicroserviceScreen()),
      //     );
      //   },
      //   child: Container(
      //     height: AppBar().preferredSize.height - 10,
      //
      //     decoration: BoxDecoration(
      //       color: Color(0xFF0066C0),
      //       borderRadius: BorderRadius.all(
      //           Radius.circular(20.0)),
      //     ),
      //     child: Row(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //
      //         SizedBox(
      //           width: 10,
      //         ),
      //
      //         Icon(
      //           Icons.arrow_back_ios,
      //         ),
      //
      //         SizedBox(
      //           width: 5,
      //         ),
      //
      //         Text(
      //           "Back to Preview Microservice",
      //           style: TextStyle(
      //             fontSize: 20
      //           ),
      //         ),
      //
      //         SizedBox(
      //           width: 10,
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }
}