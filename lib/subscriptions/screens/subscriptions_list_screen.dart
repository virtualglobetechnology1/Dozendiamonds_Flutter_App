import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';

import '../../Settings/stateManagement/theme_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider_new.dart';
import '../../create_ladder_easy/widgets/custom_container.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../helper/razorpay_web_helper.dart'
if (dart.library.io) '../helper/razorpay_mobile_helper.dart';
import '../models/subscription_plan_data.dart';
import '../stateManagement/subscription_provider.dart';

class SubscriptionsListScreen extends StatefulWidget {
  const SubscriptionsListScreen({super.key});

  @override
  State<SubscriptionsListScreen> createState() =>
      _SubscriptionsListScreenState();
}

class _SubscriptionsListScreenState extends State<SubscriptionsListScreen> {
  late SubscriptionProvider subscriptionProvider;
  late CurrencyConstants currencyConstantsProvider;
  late ThemeProvider themeProvider;

  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    if (kIsWeb) {
      // setupRazorpayHandlers(
      //   onSuccess: (paymentId, orderId, signature) {
      //     print("Payment successful: ${paymentId} ${paymentId} ${signature}");
      //     subscriptionProvider.verifyPayment(orderId, paymentId, signature, context);
      //     // Handle success in your app (e.g., update UI, send to backend)
      //   },
      //   onFailure: () {
      //     print("Payment failed or dismissed by the user");
      //     Fluttertoast.showToast(msg: "Payment Failed");
      //     // Handle failure or cancellation (e.g., show a message)
      //   },
      // );
    } else {
      _razorpay = Razorpay();
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
      _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    }
  }

  void openCheckout(String subscriptionId) {
    print("inside openCheckout");
    // var options = {
    //   'key': 'rzp_test_q7aB5O2oetukBz', // Replace with your Razorpay Key ID
    //   'amount': 12000, // Amount in paise
    //   // 'currency': 'orderData.currency',
    //   'name': 'DozenDiamonds Trading Platform',
    //   'description': 'Access to trading platform',
    //   // 'order_id': '15', // Razorpay generated order ID
    // };
    // var options = {
    //   'key': 'rzp_test_q7aB5O2oetukBz',
    //   'subscription_id': subscriptionId,
    //   'name': 'Dozen Diamonds',
    //   'description': 'Pro Plan Subscription',
    //   // 'prefill': {
    //   //   'contact': '8888888888',
    //   //   'email': 'example@domain.com'
    //   // },
    //   // 'callback_url': 'https://your-backend.com/payment-callback',
    // };

    var options = {
      // 'key': "rzp_test_RQAT7cczK4LfO5", // suraj test id
      // 'key': 'rzp_test_7xgb6XiL2s3DFC',
      'key': 'rzp_live_obtwaSdefyy35Y', // Replace with your Razorpay live key
      'amount':
          subscriptionProvider.generateOrderData.amount, // Amount in paise
      'currency': subscriptionProvider.generateOrderData.currency,
      'name': 'DozenDiamonds Trading Platform',
      'description': 'Access to trading platform',
      'order_id':
          subscriptionProvider.generateOrderData.id, // Razorpay order ID
      'prefill': {
        'name': '',
        'email': '',
        'contact': '',
      },
      'theme': {'color': '#F37254'},
    };

    print(options);

    try {
      if (kIsWeb) {
        subscriptionProvider.isSubscriptionButtonLoading = false;
        openRazorpayCheckoutWeb(options);

        // js.context.callMethod('openRazorpayCheckout', [jsonEncode(options)]);
      } else {
        _razorpay.open(options);
      }
    } catch (e) {
      subscriptionProvider.isSubscriptionButtonLoading = false;
      print(e.toString());
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print(
        "Payment successful: ${response.paymentId} ${response.paymentId} ${response.signature}");
    subscriptionProvider.verifyPayment(
        response.orderId, response.paymentId, response.signature, context);
    // Handle successful subscription activation here.
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    subscriptionProvider.isSubscriptionButtonLoading = false;
    print("Payment failed: ${response.code} | ${response.message}");
    // Handle subscription error here.
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External wallet selected: ${response.walletName}");
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    subscriptionProvider =
        Provider.of<SubscriptionProvider>(context, listen: true);
    currencyConstantsProvider =
        Provider.of<CurrencyConstants>(context, listen: true);
    themeProvider = Provider.of<ThemeProvider>(context, listen: true);
    return PopScope(
      onPopInvokedWithResult: ((value, result) async {

        Navigator.pop(context);
        // return false;
      }),
      canPop: false,
      child: Scaffold(
        backgroundColor: (themeProvider.defaultTheme)
            ? Color(0xfff0f0f0) //Color(0XFFF5F5F5)
            : Color(0xFF15181F),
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

                        SizedBox(
                          height: 10,
                        ),
                        // SizedBox(
                        //   height: AppBar().preferredSize.height * 1.5,
                        // ),

                        Container(
                          margin: EdgeInsets.fromLTRB(20, 0, 5, 0),
                          child: Text(
                            "Subscription",
                            style: TextStyle(
                                fontSize: 22,
                                fontFamily: 'Britanica',
                                color: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xFFffffff),
                                fontWeight: FontWeight.w400),
                          ),
                        ),

                        SizedBox(
                          height: 10,
                        ),

                        // ...subscriptionProvider.subscriptionList
                        //     .map((subscription) => subscriptionCardNew(subscription, context))
                        //     .toList(),
                        //
                        // SizedBox(
                        //   height: 10,
                        // ),

                        if (subscriptionProvider.isGettingSubscriptionPlans)
                          Center(child: CircularProgressIndicator(color: Colors.white)),
                        if (!subscriptionProvider.isGettingSubscriptionPlans)
                          ...(subscriptionProvider.subscriptionList.isNotEmpty)
                              ? subscriptionProvider.subscriptionList
                                  .map((subscription) =>
                                      // subscriptionCard(subscription, context))
                                      subscriptionCardNew(subscription, context))
                                  .toList()
                              : [
                                Center(
                                  child: Text(
                                    "No Subscription found",
                                  ),
                                ),
                          ],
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
      ),
    );
  }

  Widget subscriptionCard(SubscriptionPlanData subscription, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12.0, bottom: 0),
      child: CustomContainer(
        borderRadius: 15,
        backgroundColor: Color(0xff28282a),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // '${subscription.subscriptionPlanName ?? "-"}',
                        '${subscription.name ?? "-"}',
                        // "Basic Plan",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Container(
                        width: screenWidthRecognizer(context) * 0.6,
                        child: Text(
                          // '${subscription.subscriptionPlanDescription ?? "-"}',
                          '${subscription.description ?? "-"}',
                          // "You will get full app access with paper trading in this plan.",

                          style: TextStyle(
                            color: Color(0xff777779), //Color(0xff545455),
                            fontSize: 12,
                            // Optional: limits the text to 2 lines
                          ),
                        ),
                      )
                    ],
                  ),
                  Icon(
                    CupertinoIcons.cube_box,
                    color: Colors.white,
                    size: 20,
                  )
                ],
              ),
              SizedBox(
                height: 40,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(TextSpan(text: '', children: <InlineSpan>[
                    TextSpan(
                      text:
                        // (subscription.subscriptionPlanAmount == null)
                        (subscription.amountPaise == null)
                            ?"-"
                            // :"${currencyConstantsProvider.currency}${(subscription.subscriptionPlanAmount!.toDouble() / 100)} ",
                            :"${currencyConstantsProvider.currency}${(subscription.amountPaise!.toDouble() / 100)} ",
                      style: TextStyle(fontSize: 25, color: Colors.white),
                    ),
                    TextSpan(
                      text: "per month",
                      style: TextStyle(fontSize: 12, color: Color(0xff777779)),
                    )
                  ])),
                  SizedBox(
                    height: 10,
                  ),
                  CustomContainer(
                    paddingEdge: EdgeInsets.zero,
                    margin: EdgeInsets.zero,
                    padding: 0,
                    borderRadius: 8,
                    height: 40,
                    backgroundColor: (subscriptionProvider.isPaymentLoading[subscription.id.toString()] == true)?Colors.grey:Color(0xff3b3b3d),
                    onTap: () async {
                      // subscriptionProvider.isPaymentLoading[subscription.planId.toString()] = true;
                      subscriptionProvider.isPaymentLoading[subscription.id.toString()] = true;
                      setState(() {

                      });
                      // final value = await subscriptionProvider.subscribe(subscription.planId.toString());
                      final value = await subscriptionProvider.subscribe(subscription.id.toString());
                      // final value = await subscriptionProvider.createOrder(
                      //     subscription.subscriptionPlanId.toString());
                      //
                      // print("below is vlaue");
                      // print(value);
                      // if (value) {
                      //   // if(subscriptionProvider.subscribeData.id != null){
                      //   //   openCheckout(subscriptionProvider.subscribeData.id!);
                      //   // } else {
                      //   //   Fluttertoast.showToast(msg: "Something When Wrong");
                      //   // }
                      //
                      //   if (subscriptionProvider.generateOrderData.id != null) {
                      //     openCheckout(
                      //         subscriptionProvider.generateOrderData.id!);
                      //   } else {
                      //     Fluttertoast.showToast(msg: "Something When Wrong");
                      //   }
                      // } else {
                      //   // Fluttertoast.showToast(msg: "Something When Wrong");
                      // }
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // (subscriptionProvider.isPaymentLoading[subscription.planId.toString()] == true)
                        // (subscriptionProvider.isPaymentLoading[subscription.id.toString()] == true)
                        //     ?CircularProgressIndicator()
                        //     :
                        Text(
                              "Subscribe & Pay",
                              style: TextStyle(fontSize: 15, color: Colors.white),
                            ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget subscriptionCardNew(SubscriptionPlanData subscription, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12.0, bottom: 0),
      child: CustomContainer(
        borderRadius: 15,
        // backgroundColor: Color(0xff28282a),
        backgroundColor: (themeProvider.defaultTheme)?Color(0xffdadde6):Color(0xff2c2c31),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // '${subscription.subscriptionPlanName ?? "-"}',
                        '${subscription.name ?? "-"}',
                        // "Basic Plan",
                        style: GoogleFonts.poppins(
                            color: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xfff0f0f0),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        width: screenWidthRecognizer(context) * 0.7,
                        child: Text(
                          // '${subscription.subscriptionPlanDescription ?? "-"}',
                          '${subscription.description ?? "-"}',
                          // "You will get full app access with paper trading in this plan.",

                          style: TextStyle(
                            color: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xffa2b0bc), //Color(0xff545455),
                            fontSize: 16,
                            fontWeight: FontWeight.w400
                            // Optional: limits the text to 2 lines
                          ),
                        ),
                      )
                    ],
                  ),
                  // Icon(
                  //   CupertinoIcons.cube_box,
                  //   color: Colors.white,
                  //   size: 20,
                  // )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text.rich(TextSpan(text: '', children: <InlineSpan>[
                        TextSpan(
                          text:
                          // (subscription.subscriptionPlanAmount == null)
                          (subscription.amountPaise == null)
                              ?"-"
                              // :"${currencyConstantsProvider.currency}${(subscription.subscriptionPlanAmount!.toDouble() / 100).toStringAsFixed(2)} ",
                              :"${currencyConstantsProvider.currency}${(subscription.amountPaise!.toDouble() / 100).toStringAsFixed(2)} ",
                          style: TextStyle(
                              fontSize: 16,
                              color: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xfff0f0f0),
                            fontWeight: FontWeight.w700
                          ),
                        ),
                        TextSpan(
                          text: "/month",
                          style: TextStyle(
                              fontSize: 16,
                              color: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xfff0f0f0),
                              fontWeight: FontWeight.w700
                          ),
                        )
                      ])),

                      CustomContainer(
                        paddingEdge: EdgeInsets.zero,
                        margin: EdgeInsets.zero,
                        padding: 0,
                        borderRadius: 10,
                        backgroundColor: (themeProvider.defaultTheme)?Color(0xff141414):Color(0xffffffff),
                        onTap: () async {
                          if(subscriptionProvider.isSubscriptionButtonLoading == false) {

                            subscriptionProvider.isSubscriptionButtonLoading = true;

                            // final value = await subscriptionProvider.subscribe(subscription.planId.toString());
                            final value = await subscriptionProvider.createOrder(
                                // subscription.subscriptionPlanId.toString());
                                subscription.id.toString());

                            print("below is vlaue");
                            print(value);
                            if (value) {
                              // if(subscriptionProvider.subscribeData.id != null){
                              //   openCheckout(subscriptionProvider.subscribeData.id!);
                              // } else {
                              //   Fluttertoast.showToast(msg: "Something When Wrong");
                              // }

                              if (subscriptionProvider.generateOrderData.id != null) {
                                openCheckout(
                                    subscriptionProvider.generateOrderData.id!);
                              } else {
                                subscriptionProvider.isSubscriptionButtonLoading = false;
                                Fluttertoast.showToast(msg: "Something When Wrong");
                              }
                            } else {
                              // Fluttertoast.showToast(msg: "Something When Wrong");
                            }

                          }

                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10, top: 6, bottom: 6.0),
                          child: (subscriptionProvider.isSubscriptionButtonLoading)
                              ?Padding(
                                padding: const EdgeInsets.only(left: 15, right: 15.0),
                                child: SizedBox(
                                  height: 15,
                                  width: 15,
                                  child: CircularProgressIndicator(
                                    color: (themeProvider.defaultTheme)?Color(0xff1a94f2):Color(0xff141414),
                                  ),
                                ),
                              ):Text(
                            // "Subscribe & Pay",
                            "Subscribe",
                            style: GoogleFonts.poppins(
                                fontSize: 15,
                                color: (themeProvider.defaultTheme)?Color(0xff1a94f2):Color(0xff141414),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )

                    ],
                  ),

                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget subscriptionCardOld(
      Map<String, dynamic> subscription, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8.0, bottom: 0),
      child: CustomContainer(
        onTap: () {
          if (false) {
          } else {
            Fluttertoast.showToast(msg: 'This broker will unlock soon!');
          }
        },
        height: 100,
        backgroundColor: Colors.black, //Colors.transparent, //Colors.blue[900],
        borderColor: Colors.black, //Colors.transparent, //Colors.white,
        borderWidth: 0,
        borderRadius: 15,
        elevation: 0,
        shadowColor: Colors.white,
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
                      // Image.asset(
                      //   broker['broker_image'],
                      //   height: 30,
                      //   width: 30,
                      // ),

                      Icon(
                        Icons.add_card,
                        size: 30,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "Rs. 1000 per month",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 18),
                      ),
                    ],
                  ),
                  Icon(
                    // Icons.check,
                    Icons.arrow_forward_ios,
                    color: Colors.blue,
                    size: 15,
                  )
                ],
              ),

              // Divider(
              //   color: Colors.white,
              // )
            ],
          ),
        ),
      ),
    );
  }
}
