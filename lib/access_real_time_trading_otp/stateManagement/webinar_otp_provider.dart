import 'package:flutter/material.dart';

import '../models/webinar_otp_data_response.dart';
import '../services/webinar_otp_rest_api_service.dart';

class WebinarOtpProvider extends ChangeNotifier {
  WebinarOtpProvider(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;


  TextEditingController webinarOtpTextEditingController = TextEditingController();

  Future<bool> verifyWebinarOtp() async {

    print("inside verifyWebinarOtp");


    try {

      final userId = await WebinarOtpRestApiService().getUserID();

      Map<String, dynamic> request = {
        "otp": webinarOtpTextEditingController.text,
        "userId": userId
      };

      WebinarOtpDataResponse? res =
      await WebinarOtpRestApiService().verifyWebinarOtp(request);

      if(res.status!) {
        return true;
      } else {

        return false;
      }
    } catch (e) {

      return false;
      throw e;
    }

  }
}