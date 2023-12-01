import 'package:dozen_diamond/helpers/responsive_widget.dart';
import 'package:dozen_diamond/models/api_models/login_user_request.dart';
import 'package:dozen_diamond/screens/mpin_generation_page.dart';
import 'package:dozen_diamond/screens/mpin_validator_page.dart';
import 'package:dozen_diamond/widgets/background_image.dart';
import 'package:dozen_diamond/widgets/signup_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Provider/api_data_provider.dart';
import '../models/api_models/verify_email_request.dart';
import '../widgets/login_button.dart';
import '../widgets/verify_email_dialog.dart';
import 'new_screens/forgot_password_screen.dart';
import 'dart:html' as html;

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

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((value) async {
      if (value.getInt("reg_id") != null && !widget.forgotMpin) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MpinValidatorPage(),
          ),
        );
      }
    });
  }

  Future<void> verifyEmailShootOtp() async {
    final result = await ApiDataProvider().verifyEmail(VerifyEmailRequest(
      email: textEditingController.text,
    ));
    if (mounted) {
      print("shoot shoot: ${result?.status}");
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
    ApiDataProvider()
        .getLoginUser(LoginUserRequest(
      useremail: textEditingController.text,
      password: textEditingController1.text,
    ))
        .then((res) {
      print("shoot asd: ${res?.message}");
      if (res?.message == "Please verify your email address") {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
              'Email sent to registered email ID containing verification pin!'),
        ));
        verifyEmailShootOtp();
      } else if (res != null && res.error == false) {
        SharedPreferences.getInstance().then((pref) {
          if (widget.forgotMpin || res.data!.first.regMpin!.isEmpty) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => MpinGenerationPage(
                  regId: res.data![0].regId!,
                ),
              ),
            );
          } else {
            pref.setString("reg_user", res.data?[0].regUsername ?? "");
            pref.setInt("reg_id", res.data![0].regId!);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const MpinValidatorPage(),
              ),
            );
          }
        });
      } else {
        textEditingController1.clear();
        showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                  side: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                actionsAlignment: MainAxisAlignment.center,
                backgroundColor: const Color(0xFF15181F),
                content: Text(
                  res?.message ?? "Something went wrong",
                  style: const TextStyle(color: Colors.white),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Ok",
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                ],
              );
            });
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

  Widget loginFormLg() {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 45),
                    margin: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.25),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Center(
                          child: SizedBox(
                            width: 280,
                            height: 150,
                            child: Image.asset(
                              "lib/assets/logos/dozendiamond_logo.png",
                              fit: BoxFit.contain,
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
                        Column(
                          children: [
                            Form(
                              key: _formkey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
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
                                    width:
                                        MediaQuery.of(context).size.width * 0.4,
                                    child: formFieldMaker(
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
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
                                      validator: loginFormValidator,
                                      isHidden: _isObscure,
                                      controllerName: textEditingController1,
                                      iconName: Icons.lock_outline,
                                      validatorName: 'password',
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 20, right: 8),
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
                                            color: Colors.lightBlue,
                                            fontSize: 18),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(10, 30, 10, 0),
                              width: MediaQuery.of(context).size.width * 0.3,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Flexible(
                                        child: LoginButton(
                                          fun: () {
                                            if (_formkey.currentState
                                                    ?.validate() ==
                                                true) {
                                              _loginUser();
                                            }
                                          },
                                          buttonText: widget.forgotMpin
                                              ? 'Continue'
                                              : 'LOGIN',
                                          switchIndex: 2,
                                        ),
                                      ),
                                      if (!widget.forgotMpin) ...[
                                        const SizedBox(
                                          width: 15,
                                        ),
                                        // const Flexible(
                                        //     child: SignUpButton(
                                        //   buttonText: 'SIGNUP',
                                        // )),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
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
    );
  }

  Widget loginFormMd() {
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
                      width: 280,
                      height: 150,
                      child: Image.asset(
                        "lib/assets/logos/dozendiamond_logo.png",
                        fit: BoxFit.contain,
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
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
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
                                validator: loginFormValidator,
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
                                      fun: () {
                                        if (_formkey.currentState?.validate() ==
                                            true) {
                                          _loginUser();
                                        }
                                      },
                                      buttonText: widget.forgotMpin
                                          ? 'Continue'
                                          : 'LOGIN',
                                      switchIndex: 2,
                                    ),
                                  ),
                                  if (!widget.forgotMpin) ...[
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    const Flexible(
                                        child: SignUpButton(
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

  Widget loginFormSm() {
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
                      width: 280,
                      height: 150,
                      child: Image.asset(
                        "lib/assets/logos/dozendiamond_logo.png",
                        fit: BoxFit.contain,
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
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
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
                                validator: loginFormValidator,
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
                                      fun: () {
                                        if (_formkey.currentState?.validate() ==
                                            true) {
                                          _loginUser();
                                        }
                                      },
                                      buttonText: widget.forgotMpin
                                          ? 'Continue'
                                          : 'LOGIN',
                                      switchIndex: 2,
                                    ),
                                  ),
                                  if (!widget.forgotMpin) ...[
                                    const SizedBox(
                                      width: 15,
                                    ),
                                    const Flexible(
                                        child: SignUpButton(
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

  String? loginFormValidator(String? value3) {
    if (value3!.isEmpty) {
      return "* Required";
    } else if (value3.length < 8) {
      return "Password should be atleast 8 characters";
    } else if (!RegExp(r'[A-Z]').hasMatch(value3)) {
      return "Password should contain at least one upper case letter.";
    } else if (!RegExp(r'[a-z]').hasMatch(value3)) {
      return "Password should contain at least one lower case letter.";
    } else if (!RegExp(r'\d').hasMatch(value3)) {
      return "Password should contain at least one digit character.";
    } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value3)) {
      return "Password should contain at least one special character.";
    } else {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    html.window.localStorage['initialRoute'] = '/';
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
                            return const MpinValidatorPage();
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
              largeScreen: loginFormLg(),
              mediumScreen: loginFormMd(),
              smallScreen: loginFormSm(),
            )),
      ],
    );
  }
}
