import 'package:dozen_diamond/ZL_Register/constants/countryCodeFlags.dart';
import 'package:dozen_diamond/ZL_Register/models/get_resgistered_user_request.dart';
import 'package:dozen_diamond/ZL_Register/models/mobile_number_codes_model.dart';
import 'package:dozen_diamond/global/functions/helper.dart';
import 'package:dozen_diamond/localization/stringConstants.dart';
import 'package:dozen_diamond/login/models/login_user_request.dart';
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
import '../services/signup_rest_api_service.dart';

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
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  StringConstants strings = StringConstants();
  MobileNumberCodeModel selectedCountryCode = mobileNumberCodes[0];

  late NavigateAuthenticationProvider navigateAuthenticationProvider;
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

  void _registerUser() async {
    SignupRestApiService()
        .getRegisteredUser(RegisterUserRequest(
      emailId: emailController.text,
      mobileNo: "${selectedCountryCode.countryCode}-${numberController.text}",
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      password: passwordController.text,
      confirmPassword: confirmpasswordController.text,
    ))
        .then((res) {
      showCustomAlertDialogFromHelper(context, res!.message.toString(), () {
        navigateAuthenticationProvider.previousIndex =
            navigateAuthenticationProvider.selectedIndex;
        navigateAuthenticationProvider.selectedIndex = 1;
        // Navigator.pushReplacement(
        //     context, MaterialPageRoute(builder: (context) => LoginPage()));
      });
    }).catchError((err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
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
                        strings.signUpTitle,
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
                        strings.signUpBody,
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
                      Row(
                        children: [
                          Text(
                            strings.termsAndConditions,
                            style: strings.aboveFieldText,
                          ),
                          InkWell(
                            child: Text(strings.termsOfUse,
                                style: strings.linkTextWithUnderline),
                          ),
                          Text(strings.and, style: strings.aboveFieldText),
                          InkWell(
                            child: Text(strings.privacyPolicy,
                                style: strings.linkTextWithUnderline),
                          ),
                        ],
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
                  controller: firstNameController,
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  borderColor: Color(0xff2c2c31),
                  focusedBorderColor: Color(0xff5cbbff),
                  borderRadius: 8,
                  labelText: '',
                  onChanged: (value) {
                    setState(() {
                      firstNameController.text = value;
                    });
                  },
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
                  elevation: 0,
                  controller: lastNameController,
                  margin: EdgeInsets.zero,
                  borderColor: Color(0xff2c2c31),
                  focusedBorderColor: const Color(0xff5cbbff),
                  borderRadius: 8,
                  labelText: '',
                  onChanged: (value) {
                    lastNameController.text = value;
                  },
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
            controller: emailController,
            elevation: 0,
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {
              setState(
                () {
                  emailController.text = value;
                },
              );
            },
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
          strings.password,
          style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w300),
        ),
        SizedBox(
          height: 3,
        ),
        SizedBox(
          height: 40,
          child: MyTextField(
            controller: passwordController,
            elevation: 0,
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: Color(0xff5cbbff),
            maxLine: 1,
            borderRadius: 8,
            isPasswordField: true,
            labelText: '',
            onChanged: (value) {},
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
            controller: confirmpasswordController,
            elevation: 0,
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {
              setState(
                () {
                  confirmpasswordController.text = value;
                },
              );
            },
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
            onChangedForNumber: (MobileNumberCodeModel? newValue) {
              if (newValue != null) {
                setState(() {
                  selectedCountryCode = newValue;
                });
              }
            },
            controller: numberController,
            isForPhoneNumber: true,
            elevation: 0,
            margin: EdgeInsets.zero,
            borderColor: Color(0xff2c2c31),
            focusedBorderColor: const Color(0xff5cbbff),
            borderRadius: 8,
            labelText: '',
            onChanged: (value) {
              setState(
                () {
                  numberController.text = value;
                },
              );
            },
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
                  onTap: () {
                    //  if (_formkey.currentState?.validate() == true ||
                    //               selectedMobileNumberCode != null) {
                    //             if (selectedMobileNumberCode == null) {
                    //               showCustomAlertDialogFromHelper(
                    //                   context, "Please select country code");
                    //             } else {
                    _registerUser();
                    //   }
                    // }
                  },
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
                  InkWell(
                    onTap: () {
                      navigateAuthenticationProvider.previousIndex =
                          navigateAuthenticationProvider.selectedIndex;
                      navigateAuthenticationProvider.selectedIndex = 1;
                    },
                    child: Text(
                      strings.logInText,
                      style: strings.linkText,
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
