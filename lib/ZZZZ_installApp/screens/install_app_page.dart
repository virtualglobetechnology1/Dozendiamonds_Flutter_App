import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class InstallAppPage extends StatefulWidget {
  const InstallAppPage({super.key});

  @override
  State<InstallAppPage> createState() => _InstallAppPageState();
}

class _InstallAppPageState extends State<InstallAppPage> {
  _launchURL() async {
    const url =
        'https://uatddweb.virtualglobetechnology.com/build/app-release.apk'; // Replace with your URL
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(MediaQuery.sizeOf(context).height * 0.08),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Center(
                        child: Text("Install the App",
                            style: TextStyle(fontSize: 20))),
                    SizedBox(
                      height: 20,
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                "These page is a temporary page made by the developers. The idea behind creating this page was for users who are running the app on web can Install the App Via Below button or ",
                          ),
                          TextSpan(
                            children: [
                              TextSpan(
                                text: " Click here to go back",
                                style: TextStyle(
                                  color: Colors.blue.shade300,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.of(context)
                                        .pop(); // Perform navigation action
                                  },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                    onPressed: () => _launchURL(),
                    child: Text("Install the Latest Version of the App"))
              ],
            ),
          )
        ],
      )),
    );
  }
}
