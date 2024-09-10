import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ZL_Register/screens/signup_page.dart';
import '../../ZM_mpin/screens/mpin_generation_page.dart';
import '../../ZM_mpin/screens/mpin_validator_page.dart';
import '../../login/screens/forgot_password_screen.dart';
import '../../login/screens/login_page.dart';
import '../stateManagement/navigate_authentication_provider.dart';

class NavigateAuthenticationScreen extends StatelessWidget {

  bool displayFilterDialog = true;

  late NavigateAuthenticationProvider navigateAuthenticationProvider;

  List get pages => [
    SignUpPage(), // 0
    LoginPage(), // 1
    MpinValidatorPage(), // 2
    MpinValidatorPage(fetchUserData: true), // 3
    ForgotPasswordScreen(), // 4
    LoginPage(forgotMpin: true,), // 5
    MpinGenerationPage(regId: navigateAuthenticationProvider.regId,), // 6
  ];

  @override
  Widget build(BuildContext context) {
    navigateAuthenticationProvider = Provider.of<NavigateAuthenticationProvider>(context, listen: true);
    return Scaffold(
      body: pages[navigateAuthenticationProvider.selectedIndex],
    );
  }
}
