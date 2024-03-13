import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../global/screens/welcome_screen.dart';
import '../../global/stateManagement/app_details_provider.dart';
import '../../reusableConstantServices/notknown/helper.dart';
import '../../ZM_mpin/models/get_validate_mpin_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../login/widgets/background_image.dart';
import '../../login/screens/login_page.dart';
import '../services/mpin_rest_api_service.dart';

class MpinValidatorPage extends StatefulWidget {
  const MpinValidatorPage({super.key});

  @override
  State<MpinValidatorPage> createState() => _MpinValidatorPageState();
}

class _MpinValidatorPageState extends State<MpinValidatorPage> {
  FocusNode pinFocusNode = FocusNode();
  final textEditingController = TextEditingController();

  bool _isObscure = true;

  Future<void> _submitUserMpin() async {
    if (textEditingController.text.length < 6) return;
    progressbar(context);
    final pref = await SharedPreferences.getInstance();
    MpinRestApiService()
        .getValidateMpin(
      GetValidateMpinRequest(
        userId: pref.getInt("reg_id").toString(),
        mPinNo: textEditingController.text,
      ),
    )
        .then((value) {
      Navigator.of(context).pop();
      if (value!.error == false) {
        Fluttertoast.showToast(
          msg: 'User logged in successfully!',
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                SearchPage(refreshProviderState: true, updateIndex: () {}),
          ),
        );
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => const BottomNavigationbar(
        //       switchIndex: 0,
        //     ),
        //   ),
        // );
      } else {
        textEditingController.clear();
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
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
              value.message ?? "Something went wrong",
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
          ),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(pinFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const BackgroundImage(),
        Scaffold(
          // resizeToAvoidBottomInset: false,

          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Consumer<AppDetailsProvider>(
                    builder: (context, value, child) {
                      return Container(
                          margin: EdgeInsets.only(right: 20, top: 65),
                          child: Text("v ${value.packageInfo.version}"));
                    },
                  )
                ],
              ),
              Center(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    width: double.infinity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Log in using 6-digit M-pin",
                              style: TextStyle(
                                  fontSize: 26, fontWeight: FontWeight.bold),
                            ),
                            InkWell(
                              child: Icon(
                                _isObscure
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.white,
                              ),
                              onTap: () {
                                setState(() {
                                  _isObscure = !_isObscure;
                                });
                              },
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        PinCodeTextField(
                          focusNode: pinFocusNode,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          length: 6,
                          obscureText: _isObscure,
                          obscuringCharacter: "*",
                          animationType: AnimationType.fade,
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,
                            activeColor: Colors.blue,
                            activeFillColor: Colors.blue,
                            disabledColor: Colors.white,
                            errorBorderColor: Colors.white,
                            inactiveColor: Colors.white,
                            inactiveFillColor: Colors.white,
                            selectedColor: Colors.white,
                            selectedFillColor: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          animationDuration: const Duration(milliseconds: 300),
                          controller: textEditingController,
                          onCompleted: (v) async {
                            await _submitUserMpin();
                          },
                          onChanged: (value) {
                            print(value);
                          },
                          beforeTextPaste: (text) {
                            print("Allowing to paste $text");
                            return true;
                          },
                          appContext: context,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                side: const BorderSide(
                                  color: Colors.cyanAccent,
                                ),
                              ),
                              onPressed: () async {
                                final auth = LocalAuthentication();
                                final result = await auth.authenticate(
                                  localizedReason: "localizedReason",
                                  options: const AuthenticationOptions(
                                    biometricOnly: true,
                                  ),
                                );
                                if (result && mounted) {
                                  // Navigator.pushReplacement(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (context) =>
                                  //         const BottomNavigationbar(
                                  //       switchIndex: 0,
                                  //     ),
                                  //   ),
                                  // );
                                  Fluttertoast.showToast(
                                    msg: 'User logged in successfully!',
                                  );
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SearchPage(
                                        updateIndex: () {},
                                        refreshProviderState: true,
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: const Text(
                                "Use biometric",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context)
                                    .pushReplacement(MaterialPageRoute(
                                  builder: (context) {
                                    return const LoginPage(
                                      forgotMpin: true,
                                    );
                                  },
                                ));
                              },
                              child: const Text("Forgot Mpin"),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
