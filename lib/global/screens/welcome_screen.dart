import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../stateManagement/app_details_provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Future<void> logoutWarningDialog() async {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.transparent,
          content: Container(
            padding: const EdgeInsets.only(
              top: 20,
              bottom: 10,
              left: 20,
              right: 20,
            ),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(
                20,
              ),
              border: Border.all(
                color: Colors.white,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Are you sure you want to logout?",
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          SharedPreferences.getInstance().then((value) async {
                            await value.remove("reg_id");
                            await value.remove("reg_user");
                            Navigator.of(context).pop();
                            Navigator.of(context).pushNamedAndRemoveUntil(
                                '/', (Route<dynamic> route) => false);
                          });
                        },
                        child: const Text(
                          "Ok",
                          style: TextStyle(
                            color: Colors.cyan,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          "Cancel",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF15181F),
        centerTitle: true,
        // title: Text("Dozen Diamonds"),
        actions: [
          Consumer<AppDetailsProvider>(
            builder: (context, value, child) {
              return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  child: Text("v ${value.packageInfo.version}"));
            },
          )
        ],
      ),
      backgroundColor: const Color(0xFF15181F),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: SizedBox(
                    height: 200,
                    width: 200,
                    child: Image.asset(
                      "lib/global/assets/logos/dozendiamond_logo.jpeg",
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  child: Text(
                    "Welcome to Dozen Diamonds.\nOther features will unlock soon!",
                    style: TextStyle(fontSize: 24, color: Color(0xFF0099CC)),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    logoutWarningDialog();
                  },
                  child: Text('Logout'),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF0099CC)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
