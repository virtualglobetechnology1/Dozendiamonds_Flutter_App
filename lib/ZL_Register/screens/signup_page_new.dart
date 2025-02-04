import 'package:dozen_diamond/ZG_signupEmail/services/signup_email_rest_api_service.dart';
import 'package:dozen_diamond/localization/stringConstants.dart';
import 'package:dozen_diamond/login/models/login_user_request.dart';
import 'package:dozen_diamond/login/services/login_rest_api_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../ZG_signupEmail/models/verify_email_request.dart';
import '../../ZG_signupEmail/widgets/verify_email_dialog.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/models/http_api_exception.dart';
import '../../global/widgets/custom_container.dart';
import '../../global/widgets/error_dialog.dart';
import '../../global/widgets/my_text_field.dart';
import '../../navigateAuthentication/stateManagement/navigate_authentication_provider.dart';

class SignUpPageNew extends StatefulWidget {
  final bool forgotMpin;
  const SignUpPageNew({
    Key? key,
    this.forgotMpin = false,
  }) : super(key: key);

  @override
  State<SignUpPageNew> createState() => _SignUpPageNewState();
}

class _SignUpPageNewState extends State<SignUpPageNew> {
  StringConstants strings = StringConstants();
  final textEditingController = TextEditingController();
  final textEditingController1 = TextEditingController();
  late NavigateAuthenticationProvider navigateAuthenticationProvider;
  String signUpTitle = "Create your account";
  String signUpBody =
      "Get access to advanced algorithms, real-time insights, and automated trading strategies.";
  bool _isObscure = true;

  final bool _isObscure1 = false;

  ApiStateProvider? _apiStateProvider;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  void initState() {
    print("in login screen");
    super.initState();
    navigateAuthenticationProvider =
        Provider.of<NavigateAuthenticationProvider>(context, listen: false);
    SharedPreferences.getInstance().then((value) async {
      if (value.getInt("reg_id") != null && !widget.forgotMpin) {
        navigateAuthenticationProvider.previousIndex =
            navigateAuthenticationProvider.selectedIndex;
        navigateAuthenticationProvider.selectedIndex = 3;
      }
    });
    _apiStateProvider = Provider.of(context, listen: false);
  }

  Future<void> verifyEmailShootOtp() async {
    final result =
        await SignupEmailRestApiService().verifyEmail(VerifyEmailRequest(
      email: textEditingController.text,
    ));
    if (mounted) {
      if (result?.status == true) {
        return showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return VerifyEmailDialog(
              resendOtp: verifyEmailShootOtp,
            );
          },
        );
      }
    }
  }

  void _loginUser() async {
    LoginRestApiService()
        .getLoginUser(LoginUserRequest(
      useremail: textEditingController.text,
      password: textEditingController1.text,
    ))
        .then((res) {
      ApiStateProvider().resetApiRetry();
      SharedPreferences.getInstance().then((pref) {
        if (widget.forgotMpin || !res!.data!.regMpinExist!) {
          print("in if");
          navigateAuthenticationProvider.previousIndex =
              navigateAuthenticationProvider.selectedIndex;
          navigateAuthenticationProvider.regId = res!.data!.regId!;
          navigateAuthenticationProvider.selectedIndex = 6;
          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => MpinGenerationPage(
          //       regId: res!.data!.regId!,
          //     ),
          //   ),
          // );
        } else if (res.data?.regAccountStatus == "BLOCKED") {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text("Account Blocked"),
                content: Text(
                    "Your account is blocked. Please log in with another account."),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the dialog
                    },
                    child: Text("OK"),
                  ),
                ],
              );
            },
          );
        } else {
          print("in else");
          print(res.data?.regEmail);
          pref.setString("reg_user", res.data?.regUsername ?? "");
          pref.setString("reg_user_email", res.data?.regEmail ?? "");
          pref.setString(
              "reg_account_status", res.data?.regAccountStatus ?? "");
          pref.setInt("reg_id", res.data!.regId!);
          navigateAuthenticationProvider.previousIndex =
              navigateAuthenticationProvider.selectedIndex;
          navigateAuthenticationProvider.selectedIndex = 3;
        }
      });
    }).catchError((err) {
      textEditingController1.clear();
      if (err.runtimeType == HttpApiException &&
          err.errorCode == 400 &&
          err.errorTitle == "User's email address is not verified.") {
        Fluttertoast.showToast(
          msg: 'Email sent to registered email ID containing verification pin!',
        );
        verifyEmailShootOtp();
      } else {
        print("hello from the error dialog");
        restApiErrorDialog(context,
            error: err, action: _loginUser, apiState: _apiStateProvider!);
      }
    });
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
              appBar: widget.forgotMpin == true
                  ? AppBar(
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
                      ))
                  : AppBar(
                      backgroundColor: Colors.transparent,
                    ),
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
                        signUpTitle,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Britanica",
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        signUpBody,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          fontFamily: "Britanica",
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      if (widget.forgotMpin) ...[
                        const FittedBox(
                          child: Text(
                            "Please enter your Credential\nfor resetting your Mpin.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.lightBlueAccent, height: 1.3),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                      buildFirstNameAndLastNameField(context, screenWidth),
                      SizedBox(
                        height: 15,
                      ),
                      buildEmailField(context, screenWidth),
                      SizedBox(
                        height: 15,
                      ),
                      buildPasswordField(context, screenWidth),
                      SizedBox(
                        height: 15,
                      ),
                      buildRePasswordField(context, screenWidth),
                      SizedBox(height: 15),
                      buildPhoneNumberField(context, screenWidth),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        strings.termsAndConditions,
                        style: strings.aboveFieldText,
                      )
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

  Widget buildFirstNameAndLastNameField(
      BuildContext context, double screenWidth) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.firstName,
                style: strings.aboveFieldText,
              ),
              const SizedBox(height: 3),
              SizedBox(
                height: 40,
                child: MyTextField(
                  margin: EdgeInsets.zero,
                  borderColor: Color(0xff2c2c31),
                  focusedBorderColor: Color(0xff5cbbff),
                  borderRadius: 8,
                  labelText: '',
                  onChanged: (value) {},
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10), // Space between fields
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.lastName,
                style: strings.aboveFieldText,
              ),
              const SizedBox(height: 3),
              SizedBox(
                height: 40,
                child: MyTextField(
                  margin: EdgeInsets.zero,
                  borderColor: Color(0xff2c2c31),
                  focusedBorderColor: const Color(0xff5cbbff),
                  borderRadius: 8,
                  labelText: '',
                  onChanged: (value) {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildEmailField(BuildContext context, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.email,
          style: strings.aboveFieldText,
        ),
        const SizedBox(height: 3),
        SizedBox(
          height: 40,
          child: MyTextField(
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {},
          ),
        ),
      ],
    );
  }

  Widget buildPasswordField(BuildContext context, screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password",
          style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w300),
        ),
        SizedBox(
          height: 3,
        ),
        SizedBox(
          height: 40,
          child: MyTextField(
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: Color(0xff5cbbff),
            maxLine: 1,
            borderRadius: 8,
            isPasswordField: true,
            labelText: '',
            onChanged: (String) {},
          ),
        )
      ],
    );
  }

  Widget buildRePasswordField(BuildContext context, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.confirmPassword,
          style: strings.aboveFieldText,
        ),
        const SizedBox(height: 3),
        SizedBox(
          height: 40,
          child: MyTextField(
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {},
          ),
        ),
      ],
    );
  }

  Widget buildPhoneNumberField(BuildContext context, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.phoneNumber,
          style: strings.aboveFieldText,
        ),
        const SizedBox(height: 3),
        SizedBox(
          height: 40,
          child: MyTextField(
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {},
          ),
        ),
      ],
    );
  }

  Widget buildBottomNavigationSection(BuildContext context, screenWidth) {
    return Container(
      width: screenWidth,
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16.0),
                child: CustomContainer(
                  backgroundColor: Color(0xfff0f0f0),
                  borderRadius: 12,
                  height: 52,
                  width: screenWidth - 34,
                  child: Center(
                    child: Text(
                      strings.continueButton,
                      style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 18,
              ),
              Row(
                children: [
                  Text(
                    strings.alreadyHaveAccount,
                    style: GoogleFonts.poppins(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    strings.logInText,
                    style: GoogleFonts.poppins(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff1a94f2),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
