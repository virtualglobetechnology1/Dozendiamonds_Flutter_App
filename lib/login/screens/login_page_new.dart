import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/widgets/custom_container.dart';
import '../../global/widgets/error_dialog.dart';
import '../../global/widgets/my_text_field.dart';
import '../../navigateAuthentication/stateManagement/navigate_authentication_provider.dart';

class LoginPageNew extends StatefulWidget {
  final bool forgotMpin;
  const LoginPageNew({
    Key? key,
    this.forgotMpin = false,
  }) : super(key: key);

  @override
  State<LoginPageNew> createState() => _LoginPageNewState();
}

class _LoginPageNewState extends State<LoginPageNew> {

  final textEditingController = TextEditingController();
  final textEditingController1 = TextEditingController();
  late NavigateAuthenticationProvider navigateAuthenticationProvider;

  bool _isObscure = true;

  final bool _isObscure1 = false;

  ApiStateProvider? _apiStateProvider;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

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
                      "Login to your account",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w500
                      ),
                    ),

                    MyTextField(
                      focusedBorderColor: Color(0xff5cbbff),

                      borderRadius: 8,
                      labelText: '',
                      onChanged: (String ) {

                      },

                    )
                  ],
                ),
              ),

              bottomNavigationBar: Container(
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
                                "Login",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500
                                ),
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
                              "New here? ",
                              style: GoogleFonts.poppins(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            Text(
                                "Create your account",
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
              ),
            ),
          ),
        )
    );

  }
}
