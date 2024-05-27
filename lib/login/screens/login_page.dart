import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:dozen_diamond/global/widgets/responsive_widget.dart';
import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';
import 'package:provider/provider.dart';

import '../../ZG_signupEmail/services/signup_email_rest_api_service.dart';
import '../../login/models/login_user_request.dart';
import '../../ZM_mpin/screens/mpin_generation_page.dart';
import '../../ZM_mpin/screens/mpin_validator_page.dart';
import '../../login/widgets/background_image.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../ZG_signupEmail/models/verify_email_request.dart';
import '../../login/services/login_rest_api_service.dart';
import '../../login/widgets/login_button.dart';
import '../../ZG_signupEmail/widgets/verify_email_dialog.dart';
import '../../login/widgets/signup_button.dart';
import '../../login/screens/forgot_password_screen.dart';

class LoginPage extends StatefulWidget {
  final bool forgotMpin;
  const LoginPage({
    Key? key,
    this.forgotMpin = false,
  }) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final textEditingController = TextEditingController();
  final textEditingController1 = TextEditingController();

  bool _isObscure = true;

  final bool _isObscure1 = false;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  ApiStateProvider? _apiStateProvider;
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((value) async {
      if (value.getInt("reg_id") != null && !widget.forgotMpin) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinValidatorPage(fetchUserData: true),
          ),
        );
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
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => MpinGenerationPage(
                regId: res!.data!.regId!,
              ),
            ),
          );
        } else {
          pref.setString("reg_user", res.data?.regUsername ?? "");
          pref.setInt("reg_id", res.data!.regId!);
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  const MpinValidatorPage(fetchUserData: true),
            ),
          );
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
        restApiErrorDialog(context,
            error: err, action: _loginUser, apiState: _apiStateProvider!);
      }
    });
  }

  Widget formFieldMaker({
    String? Function(String?)? validator,
    String? label,
    required bool isHidden,
    Widget? icon,
    required void Function()? onPressed,
    required TextEditingController controllerName,
    required IconData iconName,
    required String validatorName,
    TextInputType? keyboardType,
    AutovalidateMode? autovalidateMode,
    String? hintText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      margin: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        autofocus: false,
        obscureText: isHidden,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        controller: controllerName,
        autovalidateMode: autovalidateMode,
        decoration: InputDecoration(
          suffixIconColor: Colors.white,
          errorStyle: TextStyle(color: Colors.yellow, fontSize: 18),
          errorMaxLines: 3,
          suffixIcon: icon == null
              ? null
              : IconButton(
                  onPressed: onPressed,
                  icon: icon,
                ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(17),
            child: Icon(iconName, color: Colors.white),
          ),
          focusColor: Colors.white,
          labelStyle: const TextStyle(
            color: Colors.white,
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.white,
              width: 1,
            ),
          ),
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.white,
              width: 1,
            ),
          ),
          labelText: label,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.white,
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget loginSmallScreen() {
    double largeScreen = MediaQuery.of(context).size.width * 0.4;
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(7),
                        child: Image.asset(
                          "lib/global/assets/logos/dozendiamond_logo.jpeg",
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.amber,
                              alignment: Alignment.center,
                              child: const Text(
                                'Whoops!',
                                style: TextStyle(fontSize: 30),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        Form(
                          key: _formkey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              formFieldMaker(
                                isHidden: _isObscure1,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                onPressed: () {},
                                label: 'Email',
                                hintText: "Enter your email address",
                                keyboardType: TextInputType.emailAddress,
                                validator: (value2) {
                                  if (value2!.isEmpty) {
                                    return "* Required";
                                  } else if (!RegExp(
                                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                      .hasMatch(value2)) {
                                    return "Enter Correct Email Address";
                                  } else {
                                    return null;
                                  }
                                },
                                controllerName: textEditingController,
                                iconName: FontAwesomeIcons.envelope,
                                validatorName: 'email',
                              ),
                              formFieldMaker(
                                // autovalidateMode:
                                //     AutovalidateMode.onUserInteraction,
                                onPressed: () {
                                  setState(
                                    () {
                                      _isObscure = !_isObscure;
                                    },
                                  );
                                },
                                icon: Icon(
                                  _isObscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                label: 'Password',
                                hintText: "Enter your password",
                                keyboardType: TextInputType.streetAddress,
                                // validator: (value3) {
                                //   if (value3!.isEmpty) {
                                //     return "* Required";
                                //   } else if (value3.length < 8) {
                                //     return "Password should be atleast 8 characters";
                                //   } else if (!RegExp(r'[A-Z]')
                                //       .hasMatch(value3)) {
                                //     return "Password should contain at least one upper case letter.";
                                //   } else if (!RegExp(r'[a-z]')
                                //       .hasMatch(value3)) {
                                //     return "Password should contain at least one lower case letter.";
                                //   } else if (!RegExp(r'\d')
                                //       .hasMatch(value3)) {
                                //     return "Password should contain at least one digit character.";
                                //   } else if (!RegExp(
                                //           r'[!@#$%^&*(),.?":{}|<>]')
                                //       .hasMatch(value3)) {
                                //     return "Password should contain at least one special character.";
                                //   } else {
                                //     return null;
                                //   }
                                // },
                                isHidden: _isObscure,
                                controllerName: textEditingController1,
                                iconName: Icons.lock_outline,
                                validatorName: 'password',
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.only(top: 20, right: 8),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgotPasswordScreen(),
                                    ));
                                  },
                                  child: const Text(
                                    "Forgot Password",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: LoginButton(
                                      sizeOfButton: 0.30,
                                      fun: () {
                                        if (_formkey.currentState?.validate() ==
                                            true) {
                                          _loginUser();
                                        }
                                      },
                                      buttonText: widget.forgotMpin
                                          ? 'Continue'
                                          : 'LOGIN',
                                      bottomNavigatonIndex: 2,
                                    ),
                                  ),
                                  if (!widget.forgotMpin) ...[
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    const Flexible(
                                        child: SignUpButton(
                                      sizeOfButton: 0.30,
                                      buttonText: 'SIGNUP',
                                    )),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        const Text(
                          "All right reserved\nCopyright @2023",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget loginLargeScreen(
      double largeScreenWidth, double largeScreenButtonWidth) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(7),
                        child: Image.asset(
                          "lib/global/assets/logos/dozendiamond_logo.jpeg",
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.amber,
                              alignment: Alignment.center,
                              child: const Text(
                                'Whoops!',
                                style: TextStyle(fontSize: 30),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        Form(
                          key: _formkey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: largeScreenWidth,
                                child: formFieldMaker(
                                  isHidden: _isObscure1,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  onPressed: () {},
                                  label: 'Email',
                                  hintText: "Enter your email address",
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value2) {
                                    if (value2!.isEmpty) {
                                      return "* Required";
                                    } else if (!RegExp(
                                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                        .hasMatch(value2)) {
                                      return "Enter Correct Email Address";
                                    } else {
                                      return null;
                                    }
                                  },
                                  controllerName: textEditingController,
                                  iconName: FontAwesomeIcons.envelope,
                                  validatorName: 'email',
                                ),
                              ),
                              Container(
                                width: largeScreenWidth,
                                child: formFieldMaker(
                                  // autovalidateMode:
                                  //     AutovalidateMode.onUserInteraction,
                                  onPressed: () {
                                    setState(
                                      () {
                                        _isObscure = !_isObscure;
                                      },
                                    );
                                  },
                                  icon: Icon(
                                    _isObscure
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  label: 'Password',
                                  hintText: "Enter your password",
                                  keyboardType: TextInputType.streetAddress,
                                  // validator: (value3) {
                                  //   if (value3!.isEmpty) {
                                  //     return "* Required";
                                  //   } else if (value3.length < 8) {
                                  //     return "Password should be atleast 8 characters";
                                  //   } else if (!RegExp(r'[A-Z]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one upper case letter.";
                                  //   } else if (!RegExp(r'[a-z]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one lower case letter.";
                                  //   } else if (!RegExp(r'\d')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one digit character.";
                                  //   } else if (!RegExp(
                                  //           r'[!@#$%^&*(),.?":{}|<>]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one special character.";
                                  //   } else {
                                  //     return null;
                                  //   }
                                  // },
                                  isHidden: _isObscure,
                                  controllerName: textEditingController1,
                                  iconName: Icons.lock_outline,
                                  validatorName: 'password',
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  top: 20,
                                  left: 300,
                                ),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgotPasswordScreen(),
                                    ));
                                  },
                                  child: const Text(
                                    "Forgot Password",
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: LoginButton(
                                      sizeOfButton: largeScreenButtonWidth,
                                      fun: () {
                                        if (_formkey.currentState?.validate() ==
                                            true) {
                                          _loginUser();
                                        }
                                      },
                                      buttonText: widget.forgotMpin
                                          ? 'Continue'
                                          : 'LOGIN',
                                      bottomNavigatonIndex: 2,
                                    ),
                                  ),
                                  if (!widget.forgotMpin) ...[
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Flexible(
                                        child: SignUpButton(
                                      sizeOfButton: largeScreenButtonWidth,
                                      buttonText: 'SIGNUP',
                                    )),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        const Text(
                          "All right reserved\nCopyright @2023",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget loginMediumScreen(
      double mediumScreenWidth, double mediumScreenButtonWidth) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: 150,
                      height: 150,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(7),
                        child: Image.asset(
                          "lib/global/assets/logos/dozendiamond_logo.jpeg",
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.amber,
                              alignment: Alignment.center,
                              child: const Text(
                                'Whoops!',
                                style: TextStyle(fontSize: 30),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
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
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        Form(
                          key: _formkey,
                          child: Container(
                            width: mediumScreenWidth,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                formFieldMaker(
                                  isHidden: _isObscure1,
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  onPressed: () {},
                                  label: 'Email',
                                  hintText: "Enter your email address",
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value2) {
                                    if (value2!.isEmpty) {
                                      return "* Required";
                                    } else if (!RegExp(
                                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                        .hasMatch(value2)) {
                                      return "Enter Correct Email Address";
                                    } else {
                                      return null;
                                    }
                                  },
                                  controllerName: textEditingController,
                                  iconName: FontAwesomeIcons.envelope,
                                  validatorName: 'email',
                                ),
                                formFieldMaker(
                                  // autovalidateMode:
                                  //     AutovalidateMode.onUserInteraction,
                                  onPressed: () {
                                    setState(
                                      () {
                                        _isObscure = !_isObscure;
                                      },
                                    );
                                  },
                                  icon: Icon(
                                    _isObscure
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  label: 'Password',
                                  hintText: "Enter your password",
                                  keyboardType: TextInputType.streetAddress,
                                  // validator: (value3) {
                                  //   if (value3!.isEmpty) {
                                  //     return "* Required";
                                  //   } else if (value3.length < 8) {
                                  //     return "Password should be atleast 8 characters";
                                  //   } else if (!RegExp(r'[A-Z]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one upper case letter.";
                                  //   } else if (!RegExp(r'[a-z]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one lower case letter.";
                                  //   } else if (!RegExp(r'\d')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one digit character.";
                                  //   } else if (!RegExp(
                                  //           r'[!@#$%^&*(),.?":{}|<>]')
                                  //       .hasMatch(value3)) {
                                  //     return "Password should contain at least one special character.";
                                  //   } else {
                                  //     return null;
                                  //   }
                                  // },
                                  isHidden: _isObscure,
                                  controllerName: textEditingController1,
                                  iconName: Icons.lock_outline,
                                  validatorName: 'password',
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(top: 20, left: 150),
                                  child: InkWell(
                                    onTap: () {
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) =>
                                            const ForgotPasswordScreen(),
                                      ));
                                    },
                                    child: const Text(
                                      "Forgot Password",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: LoginButton(
                                      sizeOfButton: mediumScreenButtonWidth,
                                      fun: () {
                                        if (_formkey.currentState?.validate() ==
                                            true) {
                                          _loginUser();
                                        }
                                      },
                                      buttonText: widget.forgotMpin
                                          ? 'Continue'
                                          : 'LOGIN',
                                      bottomNavigatonIndex: 2,
                                    ),
                                  ),
                                  if (!widget.forgotMpin) ...[
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    Flexible(
                                        child: SignUpButton(
                                      sizeOfButton: mediumScreenButtonWidth,
                                      buttonText: 'SIGNUP',
                                    )),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        const Text(
                          "All right reserved\nCopyright @2023",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final aspectRatio = DeviceAspectRatio(context: context);
    return Stack(
      children: [
        const BackgroundImage(),
        Scaffold(
            appBar: widget.forgotMpin == true
                ? AppBar(
                    backgroundColor: Colors.transparent,
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back_ios),
                      onPressed: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) {
                            return const MpinValidatorPage(fetchUserData: true);
                          },
                        ));
                      },
                    ))
                : AppBar(
                    backgroundColor: Colors.transparent,
                  ),
            // resizeToAvoidBottomInset: false,
            backgroundColor: Colors.transparent,
            body: ResponsiveWidget(
              largeScreen: loginLargeScreen(aspectRatio.largeScreenWidth,
                  aspectRatio.largeScreenButtonWidth),
              mediumScreen: loginMediumScreen(aspectRatio.mediumScreenWidth,
                  aspectRatio.mediumScreenButtonWidth),
              smallScreen: loginSmallScreen(),
            )),
      ],
    );
  }
}
