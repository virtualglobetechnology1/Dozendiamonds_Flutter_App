import 'package:dozen_diamond/create_ladder_easy/widgets/custom_container.dart';
import 'package:dozen_diamond/global/widgets/my_text_field.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:dozen_diamond/localization/stringConstants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../global/functions/helper.dart';

import '../../global/models/http_api_exception.dart';
import '../../login/widgets/forgotPasswordDialog.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../login/models/forgot_password_request.dart';
import '../../login/services/login_rest_api_service.dart';
import '../../navigateAuthentication/stateManagement/navigate_authentication_provider.dart';

class ForgotPasswordScreenNew extends StatefulWidget {
  const ForgotPasswordScreenNew({super.key});

  @override
  State<ForgotPasswordScreenNew> createState() =>
      _ForgotPasswordScreenNewState();
}

class _ForgotPasswordScreenNewState extends State<ForgotPasswordScreenNew> {
  final emailController = TextEditingController();
  late NavigateAuthenticationProvider navigateAuthenticationProvider;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  ApiStateProvider? _apiStateProvider;
  final bool _isObscure1 = false;
  String emailFieldError = "";
  bool showEmailFieldError = false;
  StringConstants strings = StringConstants();
  @override
  void initState() {
    super.initState();
    _apiStateProvider = Provider.of(context, listen: false);
  }

  Future<void> forgotPassword() async {
    try {
      await LoginRestApiService().forgotPassword(ForgotPasswordRequest(
        email: emailController.text.toString(),
      ));
      ApiStateProvider().resetApiRetry();
      if (mounted) {
        Fluttertoast.showToast(
            msg:
                'Email sent successfully to registered email ID containing OTP to reset password.',
            backgroundColor: Colors.black38);
        showDialog(
          context: context,
          builder: (context) {
            return const ForgotPasswordDialog();
          },
        );
      }
    } on HttpApiException catch (err) {
      emailController.clear();
      restApiErrorDialog(context,
          error: err, action: forgotPassword, apiState: _apiStateProvider!);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    navigateAuthenticationProvider =
        Provider.of<NavigateAuthenticationProvider>(context, listen: true);

    return WillPopScope(
        onWillPop: () async {
          navigateAuthenticationProvider.selectedIndex =
              navigateAuthenticationProvider.previousIndex;
          navigateAuthenticationProvider.previousIndex =
              navigateAuthenticationProvider.selectedIndex;
          return false;
        },
        child: Center(
          child: Container(
            width: screenWidth,
            child: Scaffold(
              appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      navigateAuthenticationProvider.selectedIndex =
                          navigateAuthenticationProvider.previousIndex;
                      navigateAuthenticationProvider.previousIndex =
                          navigateAuthenticationProvider.selectedIndex;
                      // navigateAuthenticationProvider.selectedIndex = 4;
                    },
                  )),

              // resizeToAvoidBottomInset: false,
              backgroundColor: Colors.transparent,
              body: Padding(
                padding: const EdgeInsets.only(left: 16, right: 16.0),
                child: Form(
                  key: _formkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        "lib/global/assets/logos/dozendiamond_logo.jpeg",
                        width: 25,
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Text(
                        strings.forgotPassword,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Britanica",
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      forgetPasswordSubtitle(context),
                      SizedBox(
                        height: 15,
                      ),
                      emailFieldForForgotPassword(context),
                    ],
                  ),
                ),
              ),

              bottomNavigationBar:
                  buildBottomNavigationSection(context, screenWidth),
            ),
          ),
        ));
  }

  Widget forgetPasswordSubtitle(BuildContext context) {
    return Text(strings.forgortPasswordSubTitle, style: strings.subtitleStyle);
  }

  Widget emailFieldForForgotPassword(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(strings.email, style: strings.aboveFieldText),
        SizedBox(
          height: 40,
          child: MyTextField(
            controller: emailController,
            elevation: 0,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor:
                (showEmailFieldError) ? Color(0xffd41f1f) : Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            validator: (value) {
              if (value!.isEmpty) {
                emailFieldError = "* Required";
                showEmailFieldError = true;
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  setState(() {});
                });
                return null;
              } else if (!RegExp(r'^[\w\-.+]+@([\w-]+\.)+[\w-]{2,4}$')
                  .hasMatch(value)) {
                emailFieldError = "Enter Correct Email Address";
                showEmailFieldError = true;
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  setState(() {});
                });
                return null;
              } else {
                emailFieldError = "";
                showEmailFieldError = false;
                WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                  setState(() {});
                });
                return null;
              }
            },
            onChanged: (value) {},
          ),
        ),
        showEmailFieldError
            ? Text(emailFieldError, style: strings.warningText)
            : Container()
      ],
    );
  }

  Widget buildBottomNavigationSection(BuildContext context, screenWidth) {
    return Container(
      width: screenWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16.0),
                    child: CustomContainer(
                      onTap: () {
                        //  if (_formkey.currentState?.validate() == true ||
                        //               selectedMobileNumberCode != null) {
                        //             if (selectedMobileNumberCode == null) {
                        //               showCustomAlertDialogFromHelper(
                        //                   context, "Please select country code");
                        //             } else {

                        //   }
                        // }
                      },
                      backgroundColor: !showEmailFieldError && false
                          ? Color(0xfff0f0f0)
                          : Color.fromRGBO(168, 168, 168, 1),
                      borderRadius: 12,
                      height: 52,
                      width: screenWidth - 34,
                      child: Center(
                        child: Text(
                          strings.continueButton,
                          style: GoogleFonts.poppins(
                              color: !showEmailFieldError && false
                                  ? Colors.black
                                  : Color.fromRGBO(242, 242, 242, 1),
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 18,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
