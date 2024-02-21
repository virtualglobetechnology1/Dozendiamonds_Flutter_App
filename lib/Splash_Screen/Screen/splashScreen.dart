import 'package:dozen_diamond/login/screens/login_page.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();

    // Use Future.delayed with navigatorKey.currentState to pushReplacement
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      child: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('lib/Splash_Screen/assets/dozen-unscreen.gif',
              height: 200, width: 200),
          // Align(
          //     alignment: Alignment.bottomCenter,
          //     child: Text("Dozen Diamonds",
          //         style: TextStyle(color: Colors.white))),
        ],
      )),
      decoration: BoxDecoration(color: Colors.black),
    ));
  }
}
