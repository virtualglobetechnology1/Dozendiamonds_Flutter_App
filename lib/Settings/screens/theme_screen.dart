import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/widgets/custom_home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  bool defaultTheme = false;
  bool darkTheme = false;

  TextStyle checkerFont = TextStyle(fontSize: 20);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Consumer<ThemeProvider>(builder: (context, value, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // header(),
                    Container(
                      margin:
                          const EdgeInsets.only(left: 15, top: 20, bottom: 20),
                      child: const Text(
                        "Select your Theme",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Default", style: checkerFont),
                          Checkbox(
                              activeColor: Colors.white,
                              checkColor: Colors.amber,
                              shape: const CircleBorder(),
                              value: value.defaultTheme,
                              onChanged: (bool? newValue) {
                                value.defaultTheme = newValue!;
                              })
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Dark", style: TextStyle(fontSize: 20)),
                          Checkbox(
                              activeColor: Colors.white,
                              checkColor: Colors.amber,
                              shape: const CircleBorder(),
                              value: !defaultTheme,
                              onChanged: (bool? newValue) {
                                value.defaultTheme = newValue!;
                              })
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
            CustomHomePageAppBar(
              backButton: true,
              leadingAction: () {},
            )
          ],
        ),
      ),
    );
  }
}
