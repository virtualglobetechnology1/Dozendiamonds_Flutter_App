import 'package:provider/provider.dart';

import '../../ZM_mpin/models/get_mpin_request.dart';
import '../../ZM_mpin/screens/mpin_validator_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../global/stateManagement/app_details_provider.dart';
import '../../reusableConstantServices/notknown/helper.dart';

import 'package:pin_code_fields/pin_code_fields.dart';
import '../../login/widgets/background_image.dart';
import '../services/mpin_rest_api_service.dart';

class MpinGenerationPage extends StatefulWidget {
  const MpinGenerationPage({super.key, required this.regId});
  final int regId;

  @override
  State<MpinGenerationPage> createState() => _MpinGenerationPageState();
}

class _MpinGenerationPageState extends State<MpinGenerationPage> {
  final textEditingController = TextEditingController();

  bool _isObscure = true;

  Future<void> _submitUserMpin() async {
    if (textEditingController.text.length < 6) return;
    progressbar(context);
    final pref = await SharedPreferences.getInstance();
    MpinRestApiService()
        .getMpin(
      GetMpinRequest(
        userId: widget.regId.toString(),
        mPinNo: textEditingController.text,
        confirmMpinNo: textEditingController.text,
      ),
    )
        .then((value) {
      Navigator.of(context).pop();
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
            value?.message ?? "Something went wrong",
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (value!.error == false) {
                  Fluttertoast.showToast(
                      msg:
                          'M-pin generated successfully. Enter M-pin to Login');
                  pref.setInt("reg_id", widget.regId);
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) {
                      return const MpinValidatorPage();
                    },
                  ));
                }
              },
              child: const Text(
                "Ok",
                style: TextStyle(color: Colors.white),
              ),
            )
          ],
        ),
      );
    });
  }

  Future<void> confirmGenerateMPinDialog() {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: Text('Are you sure you want to generate \n an M-PIN ?'),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                      child: ElevatedButton(
                    child: Text('Proceed'),
                    onPressed: () async {
                      Navigator.pop(context);
                      await _submitUserMpin();
                    },
                  )),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                      child: OutlinedButton(
                    child: Text('Cancel'),
                    onPressed: () {
                      textEditingController.clear();
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: Colors.blue,
                      ),
                    ),
                  )),
                  SizedBox(
                    width: 5,
                  ),
                ],
              )
            ],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
              side: const BorderSide(
                color: Colors.white,
                width: 1,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            backgroundColor: const Color(0xFF15181F),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const BackgroundImage(),
        Scaffold(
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
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Consumer<AppDetailsProvider>(
                            builder: (context, value, child) {
                              return Container(
                                  margin: EdgeInsets.only(left: 20, top: 45),
                                  child:
                                      Text("v ${value.packageInfo.version}"));
                            },
                          )
                        ],
                      ),
                      Center(
                        child: SizedBox(
                          width: 280,
                          height: 150,
                          child: Image.asset(
                            "lib/global/assets/logos/dozendiamond_logo.jpeg",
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
                        height: 20,
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Generate 6-digit M-pin",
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
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        child: PinCodeTextField(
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
                            confirmGenerateMPinDialog();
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
                      ),
                    ],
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
