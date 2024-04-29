import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  _launchURL() async {
    const url = '/build/app_release.apk'; // Replace with your URL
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
                        child:
                            Text("About Page", style: TextStyle(fontSize: 20))),
                    SizedBox(
                      height: 20,
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                "About page is a temporary page made by the developers. The idea behind creating this page was for users who are running the app on web can ",
                          ),
                          TextSpan(
                            text: "Install the App Via Below link ",
                            style: TextStyle(
                              color: Colors
                                  .blue.shade300, // Color for the specific part
                              fontWeight: FontWeight
                                  .bold, // You can apply other styles as well
                            ),
                          ),
                          TextSpan(
                            text: "or",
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
