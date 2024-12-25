import 'package:flutter/material.dart';

class AccountBlockedScreen extends StatefulWidget {
  @override
  _AccountBlockedScreenState createState() => _AccountBlockedScreenState();
}

class _AccountBlockedScreenState extends State<AccountBlockedScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.7), // Background with opacity
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.block,
              color: Colors.red,
              size: 100,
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
                // Navigate to login screen or perform appropriate action
                Navigator.pushReplacementNamed(context, '/login');
              },
              style: ElevatedButton.styleFrom(
                primary: Colors.red, // Button color
              ),
              child: Text('Log in with another account'),
            ),
          ],
        ),
      ),
    );
  }
}
