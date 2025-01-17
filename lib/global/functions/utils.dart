import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../create_ladder_easy/widgets/custom_container.dart';

class Utility {

  Future<void> openAppStore(String appUrl) async {
    // const appPackageName = 'com.example.walldivine'; // Replace with your app's package name
    const appPackageName = 'com.wallpaper.app.hd.4k'; // Replace with your app's package name
    // final appStoreUrl = 'https://apps.apple.com/us/app/walldivine-4k-wallpapers/id6739001814';
    final appStoreUrl = appUrl;

    print("launching");
    print(appStoreUrl);
    if (await canLaunchUrl(Uri.parse(appStoreUrl))) {
      await launchUrl(Uri.parse(appStoreUrl), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $appStoreUrl';
    }
  }

  Future<void> openPlayStore(String appUrl) async {
    // const appPackageName = 'com.example.walldivine'; // Replace with your app's package name
    const appPackageName = 'com.wallpaper.app.hd4k'; // Replace with your app's package name
    // final playStoreUrl = 'https://play.google.com/store/apps/details?id=$appPackageName';
    final playStoreUrl = appUrl;

    if (await canLaunchUrl(Uri.parse(playStoreUrl))) {
      await launchUrl(Uri.parse(playStoreUrl), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $playStoreUrl';
    }
  }

  Future<dynamic> showUpdate(BuildContext context, String isSkip, String updateUrl) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              side: BorderSide(
                color: Colors.white
              ),
                borderRadius: BorderRadius.circular(20.0)), //this right here
            child: Container(
              // height: 200,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "New update available",
                      // "A new update available",
                      style: TextStyle(
                          // fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.white),
                    ),

                    SizedBox(
                      height: 5,
                    ),

                    Text(
                      "Exciting update available, upgrade now to enjoy an even better experience",
                      // "Exciting update available! Upgrade now to enjoy an even better experience!",
                      style: TextStyle(
                          // fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.white),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // TextField(
                    //   decoration: InputDecoration(
                    //       border: InputBorder.none,
                    //       hintText: 'A new update Available'),
                    // ),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                              onPressed: () {
                                // InAppUpdate.performImmediateUpdate()
                                //     .catchError((e) => showSnack(e.toString()));
                                if(Platform.isIOS) {
                                  openAppStore(updateUrl);
                                } else {
                                  openPlayStore(updateUrl);
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.green,
                                // shape: RoundedRectangleBorder(
                                //   borderRadius: BorderRadius.circular(5),
                                // ),
                                // side: const BorderSide(
                                //   color: Color(0xFF0099CC),
                                // ),
                              ),
                              // style: ElevatedButton.styleFrom().copyWith(
                              //   backgroundColor: MaterialStateProperty<Color?>?.green,
                              // ),
                              child: Text('Update',
                                  style: TextStyle(color: Colors.white)
                                // style: TextStyle(fontSize: 17)
                              )),
                          // child: CustomContainer(
                          //   height: 50,
                          //   onTap: () {
                          //
                          //     // InAppUpdate.performImmediateUpdate()
                          //     //     .catchError((e) => showSnack(e.toString()));
                          //     if(Platform.isIOS) {
                          //       openAppStore(updateUrl);
                          //     } else {
                          //       openPlayStore(updateUrl);
                          //     }
                          //
                          //   },
                          //   child: Center(
                          //     child: Text(
                          //       "Update",
                          //       // "Update",
                          //       style: TextStyle(color: Colors.white),
                          //     ),
                          //   ),
                          //   backgroundColor: Colors.blue,
                          // ),
                        ),
                        (isSkip == "false")
                            ? Expanded(
                          child: CustomContainer(
                            height: 50,
                            onTap: () {
                              // InAppUpdate.performImmediateUpdate()
                              //     .catchError((e) => showSnack(e.toString()));
                              Navigator.pop(context);
                            },
                            child: Center(
                              child: Text(
                                "Skip",
                                // "Skip",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            backgroundColor: Colors.black,
                          ),
                        )
                            : Container(),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}