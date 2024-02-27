import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/global/widgets/text_form_field_input_decoration.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> displayDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) {
      return Consumer<ThemeProvider>(builder: (context, themeValue, child) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          backgroundColor:
              themeValue.defaultTheme ? Colors.white : Colors.black,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back),
                  color: themeValue.defaultTheme ? Colors.black : Colors.white),
              Text("Review Ladder"),
            ],
          ),
          content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Current Price: 200",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(
                  height: 40,
                ),
                Row(
                  children: [
                    Text("Target Price:"),
                    TextFormField(
                        decoration: allocatedAmountFieldDecoration(
                            Icon(Icons.currency_rupee_sharp),
                            themeValue.defaultTheme),
                        initialValue: '200'),
                  ],
                ),
                Text("Minimum Price: 0"),
                SizedBox(
                  height: 30,
                ),
                Text("Cash Allocated:3230"),
                Text("Initial Buy Qty: 23459"),
                SizedBox(height: 30),
                Text("Step Size:10.2"),
                Text("Default Buy/Sell Qty: 2"),
              ]),
        );
      });
    },
  );
}
