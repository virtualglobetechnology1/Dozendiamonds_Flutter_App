import 'dart:js' as js;
import 'dart:convert';

void openRazorpayCheckoutWeb(Map<String, dynamic> options) {
  final optionsJson = jsonEncode(options);
  js.context.callMethod('openRazorpayCheckout', [optionsJson]);
}

void setupRazorpayHandlers({
  required Function(String paymentId) onSuccess,
  required Function() onFailure,
}) {
    // Register the success handler
    js.context['paymentSuccessHandler'] = (response) {
      print(response['razorpay_payment_id']);
      final paymentId = response['razorpay_payment_id'];
      if (paymentId != null) {
        onSuccess(paymentId);
      } else {
        print("Error: paymentId not found in response.");
      }
      // final paymentId = js.JsObject.jsify(response)['razorpay_payment_id'];
      // onSuccess(paymentId);
    };

    // Register the failure handler
    js.context['paymentFailureHandler'] = () {
      onFailure();
    };

}