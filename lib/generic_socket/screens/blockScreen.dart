import 'package:dozen_diamond/navigateAuthentication/screens/navigate_authentication_screen.dart';
import 'package:dozen_diamond/navigateAuthentication/stateManagement/navigate_authentication_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountBlockedScreen extends StatefulWidget {
  @override
  _AccountBlockedScreenState createState() => _AccountBlockedScreenState();
}

class _AccountBlockedScreenState extends State<AccountBlockedScreen> {
  @override
  late NavigateAuthenticationProvider navigateAuthenticationProvider;

  Widget build(BuildContext context) {
    navigateAuthenticationProvider =
        Provider.of<NavigateAuthenticationProvider>(context, listen: true);
    return Container(
      color: Colors.black.withOpacity(0.7), // Background with opacity
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.block,
              color: Colors.red,
              size: 80,
            ),
            SizedBox(height: 20),
            Text(
              'Your account is blocked',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Text(
              'Please send an email to contact@dozediamods.com\nto unblock your account',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                SharedPreferences.getInstance().then((value) async {
                  await value.remove("reg_id");
                  await value.remove("reg_user");
                  Navigator.of(context).pop();
                  navigateAuthenticationProvider.selectedIndex = 1;

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => NavigateAuthenticationScreen()),
                    (Route<dynamic> route) =>
                        false, // this removes all previous routes
                  );

                  // Navigator.of(context).pushRemove(
                  //     '/', (Route<dynamic> route) => false);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                // primary: Colors.red, // Button color
              ),
              child: Text('Log in with another account'),
            ),
          ],
        ),
      ),
    );
  }
}
